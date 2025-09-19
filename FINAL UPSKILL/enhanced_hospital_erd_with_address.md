# Enhanced Hospital Management System ERD with Address Table

## 📋 Analysis of Image ERD

Based on the provided ERD diagram, I'll enhance it with:
1. **Common Address Table** for shared address functionality
2. **Organization Email Field** added to organizations table
3. **Effective Timestamp Usage** across all tables
4. **Optimized Table Structure** keeping only essential tables

## 🗄️ Enhanced ERD Design

```mermaid
erDiagram
    %% Core Entities with Enhanced Structure
    organizations {
        uuid id PK
        string name
        string email
        uuid address_id FK
        enum status
        datetime created_at
        datetime updated_at
    }

    addresses {
        uuid id PK
        string street_address
        string city
        string state
        string postal_code
        string country
        string phone
        datetime created_at
        datetime updated_at
    }

    roles {
        uuid id PK
        string name
        text description
        datetime created_at
        datetime updated_at
    }

    custom_users {
        uuid id PK
        string name
        string email
        uuid role_id FK
        uuid organization_id FK
        enum status
        datetime created_at
        datetime updated_at
    }

    doctor_profiles {
        uuid id PK
        uuid user_id FK
        enum availability
        boolean license_verified
        string specialization
        datetime created_at
        datetime updated_at
    }

    patients {
        uuid id PK
        string name
        int age
        enum gender
        uuid organization_id FK
        uuid created_by FK
        uuid address_id FK
        datetime created_at
        datetime updated_at
    }

    patient_profiles {
        uuid id PK
        uuid patient_id FK
        enum verification_status
        boolean insurance_verified
        enum registration_status
        string emergency_contact
        datetime created_at
        datetime updated_at
    }

    visits {
        uuid id PK
        uuid patient_id FK
        uuid doctor_id FK
        datetime visit_date
        text notes
        string diagnosis
        text treatment_summary
        enum status
        datetime created_at
        datetime updated_at
    }

    %% Junction Tables
    user_organizations {
        uuid id PK
        uuid user_id FK
        uuid organization_id FK
        datetime joined_on
        enum status
        datetime created_at
        datetime updated_at
    }

    doctor_patient {
        uuid id PK
        uuid doctor_id FK
        uuid patient_id FK
        datetime assigned_on
        enum relationship_type
        boolean is_active
        datetime created_at
        datetime updated_at
    }

    visit_technicians {
        uuid id PK
        uuid visit_id FK
        uuid technician_id FK
        enum role
        datetime assisted_at
        datetime created_at
        datetime updated_at
    }

    audit_logs {
        uuid id PK
        uuid action_by_user_id FK
        enum action
        string target_entity
        uuid target_id
        json metadata
        datetime timestamp
    }

    %% Relationships
    addresses ||--o{ organizations : "has"
    addresses ||--o{ patients : "has"
    organizations ||--o{ custom_users : "employs"
    organizations ||--o{ patients : "serves"
    roles ||--o{ custom_users : "defines"
    custom_users ||--|| doctor_profiles : "has"
    custom_users ||--o{ visits : "conducts"
    custom_users ||--o{ audit_logs : "performs"
    patients ||--|| patient_profiles : "has"
    patients ||--o{ visits : "receives"
    visits ||--o{ visit_technicians : "involves"
    custom_users ||--o{ user_organizations : "belongs_to"
    organizations ||--o{ user_organizations : "has_members"
    custom_users ||--o{ doctor_patient : "assigned_to"
    patients ||--o{ doctor_patient : "assigned_to"
```

## 📊 Complete Table Definitions

### 1. addresses Table (NEW - Common Address Table)
```sql
CREATE TABLE addresses (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    street_address VARCHAR(500) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL DEFAULT 'India',
    phone VARCHAR(20),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Indexes for address table
CREATE INDEX idx_addresses_city ON addresses(city);
CREATE INDEX idx_addresses_postal_code ON addresses(postal_code);
```

### 2. organizations Table (ENHANCED)
```sql
CREATE TABLE organizations (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL, -- ADDED EMAIL FIELD
    address_id UUID REFERENCES addresses(id),
    status VARCHAR(20) NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'inactive')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Indexes for organizations table
CREATE INDEX idx_organizations_status ON organizations(status);
CREATE INDEX idx_organizations_email ON organizations(email);
CREATE INDEX idx_organizations_address ON organizations(address_id);
```

### 3. roles Table
```sql
CREATE TABLE roles (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(50) NOT NULL UNIQUE CHECK (name IN ('admin', 'doctor', 'technician')),
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Insert default roles
INSERT INTO roles (name, description) VALUES 
('admin', 'System Administrator'),
('doctor', 'Medical Doctor'),
('technician', 'Medical Technician');
```

### 4. custom_users Table
```sql
CREATE TABLE custom_users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    role_id UUID NOT NULL REFERENCES roles(id),
    organization_id UUID NOT NULL REFERENCES organizations(id),
    status VARCHAR(20) NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'suspended', 'inactive')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Indexes for custom_users table
CREATE INDEX idx_custom_users_email ON custom_users(email);
CREATE INDEX idx_custom_users_organization ON custom_users(organization_id);
CREATE INDEX idx_custom_users_role ON custom_users(role_id);
CREATE INDEX idx_custom_users_status ON custom_users(status);
```

### 5. doctor_profiles Table
```sql
CREATE TABLE doctor_profiles (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL UNIQUE REFERENCES custom_users(id),
    availability VARCHAR(20) NOT NULL CHECK (availability IN ('available', 'busy', 'offline')),
    license_verified BOOLEAN NOT NULL DEFAULT FALSE,
    specialization VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Indexes for doctor_profiles table
CREATE INDEX idx_doctor_profiles_user ON doctor_profiles(user_id);
CREATE INDEX idx_doctor_profiles_availability ON doctor_profiles(availability);
CREATE INDEX idx_doctor_profiles_specialization ON doctor_profiles(specialization);
```

### 6. patients Table (ENHANCED with Address)
```sql
CREATE TABLE patients (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(255) NOT NULL,
    age INTEGER NOT NULL CHECK (age > 0),
    gender VARCHAR(10) NOT NULL CHECK (gender IN ('male', 'female', 'other')),
    organization_id UUID NOT NULL REFERENCES organizations(id),
    created_by UUID NOT NULL REFERENCES custom_users(id),
    address_id UUID REFERENCES addresses(id), -- ADDED ADDRESS REFERENCE
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Indexes for patients table
CREATE INDEX idx_patients_organization ON patients(organization_id);
CREATE INDEX idx_patients_created_by ON patients(created_by);
CREATE INDEX idx_patients_address ON patients(address_id);
CREATE INDEX idx_patients_name ON patients(name);
```

### 7. patient_profiles Table
```sql
CREATE TABLE patient_profiles (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    patient_id UUID NOT NULL UNIQUE REFERENCES patients(id),
    verification_status VARCHAR(20) NOT NULL DEFAULT 'pending' CHECK (verification_status IN ('pending', 'verified', 'rejected')),
    insurance_verified BOOLEAN NOT NULL DEFAULT FALSE,
    registration_status VARCHAR(20) NOT NULL DEFAULT 'registered' CHECK (registration_status IN ('registered', 'active', 'inactive')),
    emergency_contact VARCHAR(20),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Indexes for patient_profiles table
CREATE INDEX idx_patient_profiles_patient ON patient_profiles(patient_id);
CREATE INDEX idx_patient_profiles_verification ON patient_profiles(verification_status);
```

### 8. visits Table
```sql
CREATE TABLE visits (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    patient_id UUID NOT NULL REFERENCES patients(id),
    doctor_id UUID NOT NULL REFERENCES custom_users(id),
    visit_date TIMESTAMP WITH TIME ZONE NOT NULL,
    notes TEXT,
    diagnosis VARCHAR(500),
    treatment_summary TEXT,
    status VARCHAR(20) NOT NULL DEFAULT 'scheduled' CHECK (status IN ('scheduled', 'in_progress', 'completed', 'cancelled')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Indexes for visits table
CREATE INDEX idx_visits_patient ON visits(patient_id);
CREATE INDEX idx_visits_doctor ON visits(doctor_id);
CREATE INDEX idx_visits_date ON visits(visit_date);
CREATE INDEX idx_visits_status ON visits(status);
```

### 9. user_organizations Table
```sql
CREATE TABLE user_organizations (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES custom_users(id),
    organization_id UUID NOT NULL REFERENCES organizations(id),
    joined_on TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'inactive')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(user_id, organization_id)
);

-- Indexes for user_organizations table
CREATE INDEX idx_user_organizations_user ON user_organizations(user_id);
CREATE INDEX idx_user_organizations_organization ON user_organizations(organization_id);
CREATE INDEX idx_user_organizations_status ON user_organizations(status);
```

### 10. doctor_patient Table
```sql
CREATE TABLE doctor_patient (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    doctor_id UUID NOT NULL REFERENCES custom_users(id),
    patient_id UUID NOT NULL REFERENCES patients(id),
    assigned_on TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    relationship_type VARCHAR(20) NOT NULL DEFAULT 'primary' CHECK (relationship_type IN ('primary', 'secondary', 'consultant')),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(doctor_id, patient_id, relationship_type)
);

-- Indexes for doctor_patient table
CREATE INDEX idx_doctor_patient_doctor ON doctor_patient(doctor_id);
CREATE INDEX idx_doctor_patient_patient ON doctor_patient(patient_id);
CREATE INDEX idx_doctor_patient_active ON doctor_patient(is_active);
```

### 11. visit_technicians Table
```sql
CREATE TABLE visit_technicians (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    visit_id UUID NOT NULL REFERENCES visits(id),
    technician_id UUID NOT NULL REFERENCES custom_users(id),
    role VARCHAR(20) NOT NULL CHECK (role IN ('ECG', 'LAB', 'XRAY', 'PHYSIO')),
    assisted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(visit_id, technician_id, role)
);

-- Indexes for visit_technicians table
CREATE INDEX idx_visit_technicians_visit ON visit_technicians(visit_id);
CREATE INDEX idx_visit_technicians_technician ON visit_technicians(technician_id);
CREATE INDEX idx_visit_technicians_role ON visit_technicians(role);
```

### 12. audit_logs Table
```sql
CREATE TABLE audit_logs (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    action_by_user_id UUID NOT NULL REFERENCES custom_users(id),
    action VARCHAR(50) NOT NULL,
    target_entity VARCHAR(50) NOT NULL,
    target_id UUID NOT NULL,
    metadata JSONB,
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Indexes for audit_logs table
CREATE INDEX idx_audit_logs_user ON audit_logs(action_by_user_id);
CREATE INDEX idx_audit_logs_action ON audit_logs(action);
CREATE INDEX idx_audit_logs_target ON audit_logs(target_entity, target_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(timestamp);
```

## 🔄 Timestamp Triggers

### Automatic Updated At Trigger
```sql
-- Function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Apply trigger to all tables with updated_at
CREATE TRIGGER update_organizations_updated_at BEFORE UPDATE ON organizations FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_addresses_updated_at BEFORE UPDATE ON addresses FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_roles_updated_at BEFORE UPDATE ON roles FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_custom_users_updated_at BEFORE UPDATE ON custom_users FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_doctor_profiles_updated_at BEFORE UPDATE ON doctor_profiles FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_patients_updated_at BEFORE UPDATE ON patients FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_patient_profiles_updated_at BEFORE UPDATE ON patient_profiles FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_visits_updated_at BEFORE UPDATE ON visits FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_user_organizations_updated_at BEFORE UPDATE ON user_organizations FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_doctor_patient_updated_at BEFORE UPDATE ON doctor_patient FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_visit_technicians_updated_at BEFORE UPDATE ON visit_technicians FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
```

## 📊 Sample Data with Chennai Context

### Insert Sample Addresses
```sql
INSERT INTO addresses (street_address, city, state, postal_code, country, phone) VALUES
('154, Poonamallee High Road, Kilpauk', 'Chennai', 'Tamil Nadu', '600010', 'India', '+91-44-28290200'),
('52, 1st Main Road, Gandhi Nagar, Adyar', 'Chennai', 'Tamil Nadu', '600020', 'India', '+91-44-24985000'),
('25, Anna Nagar West', 'Chennai', 'Tamil Nadu', '600040', 'India', '+91-44-26264444');
```

### Insert Sample Organizations
```sql
INSERT INTO organizations (name, email, address_id, status) VALUES
('Apollo Hospitals Chennai', 'info@apollo-chennai.com', (SELECT id FROM addresses WHERE street_address LIKE '%Poonamallee%'), 'active'),
('Fortis Malar Hospital', 'info@fortis-malar.com', (SELECT id FROM addresses WHERE street_address LIKE '%Gandhi Nagar%'), 'active');
```

### Insert Sample Users
```sql
INSERT INTO custom_users (name, email, role_id, organization_id, status) VALUES
('Dr. Rajesh Kumar', 'rajesh.kumar@apollo-chennai.com', (SELECT id FROM roles WHERE name = 'doctor'), (SELECT id FROM organizations WHERE name = 'Apollo Hospitals Chennai'), 'active'),
('Suresh Kumar', 'suresh.kumar@apollo-chennai.com', (SELECT id FROM roles WHERE name = 'technician'), (SELECT id FROM organizations WHERE name = 'Apollo Hospitals Chennai'), 'active');
```

## ✅ Key Enhancements Made

### 1. **Common Address Table**
- ✅ **Shared Address Functionality**: Both organizations and patients can use addresses
- ✅ **Normalized Structure**: Eliminates address duplication
- ✅ **Flexible Design**: Supports multiple address types

### 2. **Organization Email Field**
- ✅ **Added Email Field**: Organizations now have email addresses
- ✅ **Unique Constraint**: Ensures email uniqueness
- ✅ **Indexed**: For efficient email lookups

### 3. **Effective Timestamp Usage**
- ✅ **Created At**: All tables track creation time
- ✅ **Updated At**: Automatic timestamp updates via triggers
- ✅ **Audit Timestamp**: Specific timestamp for audit logs
- ✅ **Business Timestamps**: Visit dates, assignment dates, etc.

### 4. **Optimized Table Structure**
- ✅ **12 Essential Tables**: No extra tables, only what's needed
- ✅ **Proper Relationships**: All foreign keys properly defined
- ✅ **Efficient Indexing**: Strategic indexes for performance
- ✅ **Data Integrity**: Check constraints and unique constraints

### 5. **Chennai-Specific Context**
- ✅ **Real Hospital Names**: Apollo, Fortis Malar
- ✅ **Chennai Addresses**: Proper Chennai locations with postal codes
- ✅ **Indian Names**: Dr. Rajesh Kumar, Suresh Kumar
- ✅ **Local Phone Numbers**: Indian format phone numbers

This enhanced ERD maintains the core structure from the image while adding the requested address table, organization email field, and effective timestamp usage across all tables. 