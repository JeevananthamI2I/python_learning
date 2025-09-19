-- Hospital User Management System ERD - Database Creation Scripts
-- PostgreSQL compatible with UUID support

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- 1. Create Organizations table
CREATE TABLE organizations (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(255) NOT NULL,
    address TEXT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'inactive')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 2. Create Roles table
CREATE TABLE roles (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(50) NOT NULL UNIQUE CHECK (name IN ('doctor', 'tech', 'admin')),
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 3. Create CustomUsers table
CREATE TABLE custom_users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    role_id UUID NOT NULL REFERENCES roles(id) ON DELETE RESTRICT,
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE RESTRICT,
    status VARCHAR(20) NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'suspended')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 4. Create DoctorProfiles table
CREATE TABLE doctor_profiles (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL UNIQUE REFERENCES custom_users(id) ON DELETE CASCADE,
    availability VARCHAR(50) NOT NULL CHECK (availability IN ('full_time', 'part_time', 'on_call', 'unavailable')),
    license_verified BOOLEAN NOT NULL DEFAULT FALSE,
    specialization VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 5. Create Patients table
CREATE TABLE patients (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(255) NOT NULL,
    age INTEGER NOT NULL CHECK (age > 0 AND age < 150),
    gender VARCHAR(20) NOT NULL CHECK (gender IN ('male', 'female', 'other')),
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE RESTRICT,
    created_by UUID NOT NULL REFERENCES custom_users(id) ON DELETE RESTRICT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 6. Create PatientProfiles table
CREATE TABLE patient_profiles (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    patient_id UUID NOT NULL UNIQUE REFERENCES patients(id) ON DELETE CASCADE,
    verification_status VARCHAR(50) NOT NULL DEFAULT 'pending' CHECK (verification_status IN ('pending', 'verified', 'rejected')),
    insurance_verified BOOLEAN NOT NULL DEFAULT FALSE,
    registration_status VARCHAR(50) NOT NULL DEFAULT 'incomplete' CHECK (registration_status IN ('incomplete', 'complete', 'pending_review')),
    emergency_contact VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 7. Create Visits table
CREATE TABLE visits (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    patient_id UUID NOT NULL REFERENCES patients(id) ON DELETE RESTRICT,
    doctor_id UUID NOT NULL REFERENCES custom_users(id) ON DELETE RESTRICT,
    visit_date TIMESTAMP WITH TIME ZONE NOT NULL,
    notes TEXT,
    diagnosis VARCHAR(500),
    treatment_summary TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 8. Create VisitTechnicians table (Pivot table for M:N relationship)
CREATE TABLE visit_technicians (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    visit_id UUID NOT NULL REFERENCES visits(id) ON DELETE CASCADE,
    technician_id UUID NOT NULL REFERENCES custom_users(id) ON DELETE RESTRICT,
    role VARCHAR(100) NOT NULL CHECK (role IN ('ECG', 'Lab', 'Radiology', 'Pharmacy', 'Nursing')),
    assisted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(visit_id, technician_id, role)
);

-- 9. Create DoctorPatient table (Pivot table for M:N relationship)
CREATE TABLE doctor_patient (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    doctor_id UUID NOT NULL REFERENCES custom_users(id) ON DELETE CASCADE,
    patient_id UUID NOT NULL REFERENCES patients(id) ON DELETE CASCADE,
    assigned_on TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    relationship_type VARCHAR(50) NOT NULL DEFAULT 'primary_care' CHECK (relationship_type IN ('primary_care', 'specialist', 'consultant', 'emergency')),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(doctor_id, patient_id)
);

-- 10. Create UserOrganizations table (Pivot table for M:N relationship)
CREATE TABLE user_organizations (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES custom_users(id) ON DELETE CASCADE,
    organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE CASCADE,
    joined_on TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'inactive')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(user_id, organization_id)
);

-- 11. Create AuditLogs table
CREATE TABLE audit_logs (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    action_by_user_id UUID NOT NULL REFERENCES custom_users(id) ON DELETE RESTRICT,
    action VARCHAR(100) NOT NULL,
    target_entity VARCHAR(100) NOT NULL,
    target_id UUID NOT NULL,
    metadata JSONB,
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes for better performance
CREATE INDEX idx_custom_users_role_id ON custom_users(role_id);
CREATE INDEX idx_custom_users_organization_id ON custom_users(organization_id);
CREATE INDEX idx_custom_users_email ON custom_users(email);
CREATE INDEX idx_custom_users_status ON custom_users(status);

CREATE INDEX idx_patients_organization_id ON patients(organization_id);
CREATE INDEX idx_patients_created_by ON patients(created_by);
CREATE INDEX idx_patients_name ON patients(name);

CREATE INDEX idx_visits_patient_id ON visits(patient_id);
CREATE INDEX idx_visits_doctor_id ON visits(doctor_id);
CREATE INDEX idx_visits_visit_date ON visits(visit_date);

CREATE INDEX idx_visit_technicians_visit_id ON visit_technicians(visit_id);
CREATE INDEX idx_visit_technicians_technician_id ON visit_technicians(technician_id);

CREATE INDEX idx_doctor_patient_doctor_id ON doctor_patient(doctor_id);
CREATE INDEX idx_doctor_patient_patient_id ON doctor_patient(patient_id);
CREATE INDEX idx_doctor_patient_is_active ON doctor_patient(is_active);

CREATE INDEX idx_user_organizations_user_id ON user_organizations(user_id);
CREATE INDEX idx_user_organizations_organization_id ON user_organizations(organization_id);

CREATE INDEX idx_audit_logs_action_by_user_id ON audit_logs(action_by_user_id);
CREATE INDEX idx_audit_logs_target_entity ON audit_logs(target_entity);
CREATE INDEX idx_audit_logs_target_id ON audit_logs(target_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(timestamp);
CREATE INDEX idx_audit_logs_action ON audit_logs(action);

-- Create composite indexes for common query patterns
CREATE INDEX idx_visits_patient_doctor_date ON visits(patient_id, doctor_id, visit_date);
CREATE INDEX idx_custom_users_org_role ON custom_users(organization_id, role_id);

-- Create triggers for updated_at timestamps
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Apply triggers to tables with updated_at columns
CREATE TRIGGER update_organizations_updated_at BEFORE UPDATE ON organizations FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_roles_updated_at BEFORE UPDATE ON roles FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_custom_users_updated_at BEFORE UPDATE ON custom_users FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_doctor_profiles_updated_at BEFORE UPDATE ON doctor_profiles FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_patients_updated_at BEFORE UPDATE ON patients FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_patient_profiles_updated_at BEFORE UPDATE ON patient_profiles FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_visits_updated_at BEFORE UPDATE ON visits FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_doctor_patient_updated_at BEFORE UPDATE ON doctor_patient FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_user_organizations_updated_at BEFORE UPDATE ON user_organizations FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Insert default roles
INSERT INTO roles (name, description) VALUES
('admin', 'System administrator with full access'),
('doctor', 'Medical doctor with patient care responsibilities'),
('tech', 'Medical technician with specialized equipment access');

-- Create views for common queries
CREATE VIEW active_doctors AS
SELECT 
    cu.id,
    cu.name,
    cu.email,
    dp.availability,
    dp.specialization,
    dp.license_verified,
    o.name as organization_name
FROM custom_users cu
JOIN doctor_profiles dp ON cu.id = dp.user_id
JOIN organizations o ON cu.organization_id = o.id
WHERE cu.status = 'active' AND cu.role_id = (SELECT id FROM roles WHERE name = 'doctor');

CREATE VIEW patient_summary AS
SELECT 
    p.id,
    p.name,
    p.age,
    p.gender,
    pp.verification_status,
    pp.registration_status,
    o.name as organization_name,
    cu.name as created_by_name,
    p.created_at
FROM patients p
LEFT JOIN patient_profiles pp ON p.id = pp.patient_id
JOIN organizations o ON p.organization_id = o.id
JOIN custom_users cu ON p.created_by = cu.id;

CREATE VIEW visit_summary AS
SELECT 
    v.id,
    v.visit_date,
    p.name as patient_name,
    cu.name as doctor_name,
    v.diagnosis,
    v.treatment_summary,
    o.name as organization_name
FROM visits v
JOIN patients p ON v.patient_id = p.id
JOIN custom_users cu ON v.doctor_id = cu.id
JOIN organizations o ON p.organization_id = o.id;

-- Create functions for common operations
CREATE OR REPLACE FUNCTION get_patient_doctors(patient_uuid UUID)
RETURNS TABLE(
    doctor_id UUID,
    doctor_name VARCHAR(255),
    relationship_type VARCHAR(50),
    assigned_on TIMESTAMP WITH TIME ZONE
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        dp.doctor_id,
        cu.name as doctor_name,
        dp.relationship_type,
        dp.assigned_on
    FROM doctor_patient dp
    JOIN custom_users cu ON dp.doctor_id = cu.id
    WHERE dp.patient_id = patient_uuid AND dp.is_active = TRUE;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION get_doctor_patients(doctor_uuid UUID)
RETURNS TABLE(
    patient_id UUID,
    patient_name VARCHAR(255),
    age INTEGER,
    gender VARCHAR(20),
    relationship_type VARCHAR(50),
    assigned_on TIMESTAMP WITH TIME ZONE
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        dp.patient_id,
        p.name as patient_name,
        p.age,
        p.gender,
        dp.relationship_type,
        dp.assigned_on
    FROM doctor_patient dp
    JOIN patients p ON dp.patient_id = p.id
    WHERE dp.doctor_id = doctor_uuid AND dp.is_active = TRUE;
END;
$$ LANGUAGE plpgsql;

-- Create constraints for data integrity
ALTER TABLE visits ADD CONSTRAINT check_visit_date_future 
    CHECK (visit_date >= CURRENT_TIMESTAMP - INTERVAL '1 year');

ALTER TABLE patients ADD CONSTRAINT check_age_reasonable 
    CHECK (age >= 0 AND age <= 120);

-- Grant permissions (adjust as needed for your security model)
-- GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO hospital_app_user;
-- GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO hospital_app_user; 