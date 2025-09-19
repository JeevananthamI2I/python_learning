# 🏥 Hospital User Management System - REST API Documentation

## Overview
Comprehensive REST API for hospital user management system with JWT authentication, supporting multi-organization healthcare workflows with realistic Indian healthcare data.

## Base URL
```
https://api.hospitalmgmt.com/api/v1
```

## Authentication
All API endpoints require JWT token authentication:
```
Authorization: Bearer <jwt_token>
```

## Common Response Format
```json
{
  "success": true,
  "data": {},
  "message": "Operation successful",
  "timestamp": "2024-01-15T10:30:00Z"
}
```

## Error Response Format
```json
{
  "success": false,
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Validation failed",
    "details": [
      {
        "field": "email",
        "message": "Email is required"
      }
    ]
  },
  "timestamp": "2024-01-15T10:30:00Z"
}
```

---

## 🔐 Authentication Endpoints

### 1.1 User Login
**POST** `/auth/login`

**Request Body:**
```json
{
  "email": "dr.kumar@apollohospitals.com",
  "password": "securePassword123"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "accessToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "refreshToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "expiresIn": 3600,
    "user": {
      "id": "USER001",
      "name": "Dr. Rajesh Kumar",
      "email": "dr.kumar@apollohospitals.com",
      "role": "doctor",
      "organizationId": "ORG001"
    }
  }
}
```

### 1.2 Refresh Token
**POST** `/auth/refresh`

**Request Body:**
```json
{
  "refreshToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
}
```

### 1.3 Logout
**POST** `/auth/logout`

---

## 🏢 Organization Management

### 2.1 Create Organization
**POST** `/organizations`

**Request Body:**
```json
{
  "name": "Apollo Hospitals Chennai",
  "address": "154, Poonamallee High Road, Kilpauk, Chennai - 600010, Tamil Nadu",
  "status": "active"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": "ORG001",
    "name": "Apollo Hospitals Chennai",
    "address": "154, Poonamallee High Road, Kilpauk, Chennai - 600010, Tamil Nadu",
    "status": "active",
    "createdAt": "2024-01-15T10:30:00Z",
    "updatedAt": "2024-01-15T10:30:00Z"
  }
}
```

### 2.2 Get All Organizations
**GET** `/organizations`

**Query Parameters:**
- `status` (optional): Filter by status (active/inactive)
- `page` (optional): Page number (default: 1)
- `size` (optional): Page size (default: 20, max: 100)

**Response:**
```json
{
  "success": true,
  "data": {
    "organizations": [
      {
        "id": "ORG001",
        "name": "Apollo Hospitals Chennai",
        "address": "154, Poonamallee High Road, Kilpauk, Chennai - 600010",
        "status": "active",
        "createdAt": "2024-01-15T10:30:00Z"
      },
      {
        "id": "ORG002",
        "name": "Fortis Malar Hospital",
        "address": "52, 1st Main Road, Gandhi Nagar, Adyar, Chennai - 600020",
        "status": "active",
        "createdAt": "2024-01-15T10:30:00Z"
      }
    ],
    "pagination": {
      "page": 1,
      "size": 20,
      "totalElements": 2,
      "totalPages": 1
    }
  }
}
```

### 2.3 Get Organization by ID
**GET** `/organizations/{id}`

### 2.4 Update Organization
**PATCH** `/organizations/{id}`

**Request Body:**
```json
{
  "name": "Apollo Hospitals Chennai - Main Branch",
  "status": "inactive"
}
```

### 2.5 Delete Organization
**DELETE** `/organizations/{id}`

---

## 👥 Role Management

### 3.1 Create Role
**POST** `/roles`

**Request Body:**
```json
{
  "name": "senior_doctor",
  "description": "Senior medical doctor with additional privileges"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": "ROLE001",
    "name": "senior_doctor",
    "description": "Senior medical doctor with additional privileges",
    "createdAt": "2024-01-15T10:30:00Z",
    "updatedAt": "2024-01-15T10:30:00Z"
  }
}
```

### 3.2 Get All Roles
**GET** `/roles`

**Response:**
```json
{
  "success": true,
  "data": [
    {
      "id": "ROLE001",
      "name": "admin",
      "description": "System administrator with full access"
    },
    {
      "id": "ROLE002",
      "name": "doctor",
      "description": "Medical doctor with patient care responsibilities"
    },
    {
      "id": "ROLE003",
      "name": "tech",
      "description": "Medical technician with specialized equipment access"
    }
  ]
}
```

### 3.3 Get Role by ID
**GET** `/roles/{id}`

### 3.4 Update Role
**PATCH** `/roles/{id}`

### 3.5 Delete Role
**DELETE** `/roles/{id}`

---

## 👤 User Management

### 4.1 Create User
**POST** `/users`

**Request Body:**
```json
{
  "name": "Dr. Priya Sharma",
  "email": "dr.priya@apollohospitals.com",
  "password": "securePassword123",
  "roleId": "ROLE002",
  "organizationId": "ORG001",
  "status": "active"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": "USER002",
    "name": "Dr. Priya Sharma",
    "email": "dr.priya@apollohospitals.com",
    "roleId": "ROLE002",
    "organizationId": "ORG001",
    "status": "active",
    "createdAt": "2024-01-15T10:30:00Z",
    "updatedAt": "2024-01-15T10:30:00Z"
  }
}
```

### 4.2 Get All Users
**GET** `/users`

**Query Parameters:**
- `roleId` (optional): Filter by role ID
- `organizationId` (optional): Filter by organization ID
- `status` (optional): Filter by status (active/suspended)
- `page` (optional): Page number
- `size` (optional): Page size

**Response:**
```json
{
  "success": true,
  "data": {
    "users": [
      {
        "id": "USER001",
        "name": "Dr. Rajesh Kumar",
        "email": "dr.kumar@apollohospitals.com",
        "role": {
          "id": "ROLE002",
          "name": "doctor"
        },
        "organization": {
          "id": "ORG001",
          "name": "Apollo Hospitals Chennai"
        },
        "status": "active",
        "createdAt": "2024-01-15T10:30:00Z"
      }
    ],
    "pagination": {
      "page": 1,
      "size": 20,
      "totalElements": 1,
      "totalPages": 1
    }
  }
}
```

### 4.3 Get User by ID
**GET** `/users/{id}`

### 4.4 Update User
**PATCH** `/users/{id}`

**Request Body:**
```json
{
  "name": "Dr. Priya Sharma MD",
  "status": "suspended"
}
```

### 4.5 Delete User
**DELETE** `/users/{id}`

### 4.6 Change Password
**POST** `/users/{id}/change-password`

**Request Body:**
```json
{
  "currentPassword": "oldPassword123",
  "newPassword": "newSecurePassword456"
}
```

---

## 👨‍⚕️ Doctor Profile Management

### 5.1 Create Doctor Profile
**POST** `/doctor-profiles`

**Request Body:**
```json
{
  "userId": "USER002",
  "availability": "full_time",
  "licenseVerified": true,
  "specialization": "Cardiology"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": "DOC001",
    "userId": "USER002",
    "availability": "full_time",
    "licenseVerified": true,
    "specialization": "Cardiology",
    "createdAt": "2024-01-15T10:30:00Z",
    "updatedAt": "2024-01-15T10:30:00Z"
  }
}
```

### 5.2 Get Doctor Profile
**GET** `/doctor-profiles/{userId}`

**Response:**
```json
{
  "success": true,
  "data": {
    "id": "550e8400-e29b-41d4-a716-446655440007",
    "user": {
      "id": "USER002",
      "name": "Dr. Priya Sharma",
      "email": "dr.priya@apollohospitals.com"
    },
    "availability": "full_time",
    "licenseVerified": true,
    "specialization": "Cardiology",
    "createdAt": "2024-01-15T10:30:00Z"
  }
}
```

### 5.3 Update Doctor Profile
**PATCH** `/doctor-profiles/{userId}`

**Request Body:**
```json
{
  "availability": "part_time",
  "specialization": "Interventional Cardiology"
}
```

### 5.4 Get All Doctors
**GET** `/doctor-profiles`

**Query Parameters:**
- `specialization` (optional): Filter by specialization
- `availability` (optional): Filter by availability
- `licenseVerified` (optional): Filter by license verification
- `organizationId` (optional): Filter by organization

---

## 🧍 Patient Management

### 6.1 Create Patient
**POST** `/patients`

**Request Body:**
```json
{
  "name": "Arun Kumar",
  "age": 45,
  "gender": "male",
  "organizationId": "ORG001",
  "createdBy": "USER001"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": "PAT001",
    "name": "Arun Kumar",
    "age": 45,
    "gender": "male",
    "organizationId": "ORG001",
    "createdBy": "USER001",
    "createdAt": "2024-01-15T10:30:00Z",
    "updatedAt": "2024-01-15T10:30:00Z"
  }
}
```

### 6.2 Get All Patients
**GET** `/patients`

**Query Parameters:**
- `organizationId` (optional): Filter by organization
- `createdBy` (optional): Filter by creator
- `gender` (optional): Filter by gender
- `ageFrom` (optional): Minimum age filter
- `ageTo` (optional): Maximum age filter
- `page` (optional): Page number
- `size` (optional): Page size

**Response:**
```json
{
  "success": true,
  "data": {
    "patients": [
      {
        "id": "PAT001",
        "name": "Arun Kumar",
        "age": 45,
        "gender": "male",
        "organization": {
          "id": "ORG001",
          "name": "Apollo Hospitals Chennai"
        },
        "createdBy": {
          "id": "USER001",
          "name": "Dr. Rajesh Kumar"
        },
        "createdAt": "2024-01-15T10:30:00Z"
      }
    ],
    "pagination": {
      "page": 1,
      "size": 20,
      "totalElements": 1,
      "totalPages": 1
    }
  }
}
```

### 6.3 Get Patient by ID
**GET** `/patients/{id}`

### 6.4 Update Patient
**PATCH** `/patients/{id}`

**Request Body:**
```json
{
  "name": "Arun Kumar Reddy",
  "age": 46
}
```

### 6.5 Delete Patient
**DELETE** `/patients/{id}`

### 6.6 Search Patients
**GET** `/patients/search`

**Query Parameters:**
- `q` (required): Search query
- `organizationId` (optional): Filter by organization

**Response:**
```json
{
  "success": true,
  "data": {
    "patients": [
      {
        "id": "PAT001",
        "name": "Arun Kumar",
        "age": 45,
        "gender": "male",
        "matchScore": 0.95
      }
    ]
  }
}
```

---

## 📄 Patient Profile Management

### 7.1 Create Patient Profile
**POST** `/patient-profiles`

**Request Body:**
```json
{
  "patientId": "PAT001",
  "verificationStatus": "verified",
  "insuranceVerified": true,
  "registrationStatus": "complete",
  "emergencyContact": "+91-98765-43210"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": "PPROF001",
    "patientId": "PAT001",
    "verificationStatus": "verified",
    "insuranceVerified": true,
    "registrationStatus": "complete",
    "emergencyContact": "+91-98765-43210",
    "createdAt": "2024-01-15T10:30:00Z",
    "updatedAt": "2024-01-15T10:30:00Z"
  }
}
```

### 7.2 Get Patient Profile
**GET** `/patient-profiles/{patientId}`

### 7.3 Update Patient Profile
**PATCH** `/patient-profiles/{patientId}`

**Request Body:**
```json
{
  "verificationStatus": "pending_review",
  "emergencyContact": "+91-98765-43211"
}
```

---

## 📆 Visit Management

### 8.1 Create Visit
**POST** `/visits`

**Request Body:**
```json
{
  "patientId": "PAT001",
  "doctorId": "USER002",
  "visitDate": "2024-01-20T14:00:00Z",
  "notes": "Regular cardiac checkup",
  "diagnosis": "Hypertension - controlled",
  "treatmentSummary": "Continue current medication, monitor BP weekly"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": "VISIT001",
    "patientId": "PAT001",
    "doctorId": "USER002",
    "visitDate": "2024-01-20T14:00:00Z",
    "notes": "Regular cardiac checkup",
    "diagnosis": "Hypertension - controlled",
    "treatmentSummary": "Continue current medication, monitor BP weekly",
    "createdAt": "2024-01-15T10:30:00Z",
    "updatedAt": "2024-01-15T10:30:00Z"
  }
}
```

### 8.2 Get All Visits
**GET** `/visits`

**Query Parameters:**
- `patientId` (optional): Filter by patient
- `doctorId` (optional): Filter by doctor
- `visitDateFrom` (optional): Filter by date range
- `visitDateTo` (optional): Filter by date range
- `diagnosis` (optional): Filter by diagnosis
- `page` (optional): Page number
- `size` (optional): Page size

**Response:**
```json
{
  "success": true,
  "data": {
    "visits": [
      {
        "id": "VISIT001",
        "patient": {
          "id": "PAT001",
          "name": "Arun Kumar"
        },
        "doctor": {
          "id": "USER002",
          "name": "Dr. Priya Sharma"
        },
        "visitDate": "2024-01-20T14:00:00Z",
        "diagnosis": "Hypertension - controlled",
        "createdAt": "2024-01-15T10:30:00Z"
      }
    ],
    "pagination": {
      "page": 1,
      "size": 20,
      "totalElements": 1,
      "totalPages": 1
    }
  }
}
```

### 8.3 Get Visit by ID
**GET** `/visits/{id}`

### 8.4 Update Visit
**PATCH** `/visits/{id}`

**Request Body:**
```json
{
  "diagnosis": "Hypertension - well controlled",
  "treatmentSummary": "Continue medication, next follow-up in 3 months"
}
```

### 8.5 Delete Visit
**DELETE** `/visits/{id}`

### 8.6 Get Doctor's Schedule
**GET** `/visits/doctor-schedule/{doctorId}`

**Query Parameters:**
- `date` (optional): Specific date (YYYY-MM-DD)
- `dateFrom` (optional): Date range start
- `dateTo` (optional): Date range end

---

## 🛠️ Visit Technician Management

### 9.1 Assign Technician to Visit
**POST** `/visits/{visitId}/technicians`

**Request Body:**
```json
{
  "technicianId": "USER003",
  "role": "ECG"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": "VTECH001",
    "visitId": "VISIT001",
    "technicianId": "USER003",
    "role": "ECG",
    "assistedAt": "2024-01-15T10:30:00Z",
    "createdAt": "2024-01-15T10:30:00Z"
  }
}
```

### 9.2 Get Visit Technicians
**GET** `/visits/{visitId}/technicians`

**Response:**
```json
{
  "success": true,
  "data": [
    {
      "id": "550e8400-e29b-41d4-a716-446655440012",
      "technician": {
        "id": "USER003",
        "name": "Suresh Kumar",
        "email": "suresh.tech@apollohospitals.com"
      },
      "role": "ECG",
      "assistedAt": "2024-01-15T10:30:00Z"
    }
  ]
}
```

### 9.3 Remove Technician from Visit
**DELETE** `/visits/{visitId}/technicians/{technicianId}`

---

## 🔁 Doctor-Patient Assignment

### 10.1 Assign Doctor to Patient
**POST** `/doctor-patient-assignments`

**Request Body:**
```json
{
  "doctorId": "USER002",
  "patientId": "PAT001",
  "relationshipType": "primary_care",
  "isActive": true
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": "DPASS001",
    "doctorId": "USER002",
    "patientId": "PAT001",
    "assignedOn": "2024-01-15T10:30:00Z",
    "relationshipType": "primary_care",
    "isActive": true,
    "createdAt": "2024-01-15T10:30:00Z",
    "updatedAt": "2024-01-15T10:30:00Z"
  }
}
```

### 10.2 Get Doctor-Patient Assignments
**GET** `/doctor-patient-assignments`

**Query Parameters:**
- `doctorId` (optional): Filter by doctor
- `patientId` (optional): Filter by patient
- `isActive` (optional): Filter by active status
- `relationshipType` (optional): Filter by relationship type

### 10.3 Update Assignment
**PATCH** `/doctor-patient-assignments/{id}`

**Request Body:**
```json
{
  "relationshipType": "specialist",
  "isActive": false
}
```

### 10.4 Deactivate Assignment
**DELETE** `/doctor-patient-assignments/{id}`

### 10.5 Get Doctor's Patients
**GET** `/doctors/{doctorId}/patients`

### 10.6 Get Patient's Doctors
**GET** `/patients/{patientId}/doctors`

---

## 🏥 User Organization Management

### 11.1 Assign User to Organization
**POST** `/user-organizations`

**Request Body:**
```json
{
  "userId": "USER002",
  "organizationId": "ORG001",
  "status": "active"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": "UORG001",
    "userId": "USER002",
    "organizationId": "ORG001",
    "joinedOn": "2024-01-15T10:30:00Z",
    "status": "active",
    "createdAt": "2024-01-15T10:30:00Z",
    "updatedAt": "2024-01-15T10:30:00Z"
  }
}
```

### 11.2 Get User Organizations
**GET** `/user-organizations`

**Query Parameters:**
- `userId` (optional): Filter by user
- `organizationId` (optional): Filter by organization
- `status` (optional): Filter by status

### 11.3 Update User Organization
**PATCH** `/user-organizations/{id}`

### 11.4 Remove User from Organization
**DELETE** `/user-organizations/{id}`

---

## 🔍 Audit Log

### 12.1 Get Audit Logs
**GET** `/audit-logs`

**Query Parameters:**
- `actionByUserId` (optional): Filter by user who performed action
- `action` (optional): Filter by action type
- `targetEntity` (optional): Filter by target entity
- `targetId` (optional): Filter by target ID
- `dateFrom` (optional): Filter by date range
- `dateTo` (optional): Filter by date range
- `page` (optional): Page number
- `size` (optional): Page size

**Response:**
```json
{
  "success": true,
  "data": {
    "auditLogs": [
      {
        "id": "AUDIT001",
        "actionByUser": {
          "id": "USER001",
          "name": "Dr. Rajesh Kumar"
        },
        "action": "UPDATE_PATIENT",
        "targetEntity": "Patient",
        "targetId": "PAT001",
        "metadata": {
          "field": "name",
          "oldValue": "Arun Kumar",
          "newValue": "Arun Kumar Reddy"
        },
        "timestamp": "2024-01-15T10:30:00Z"
      }
    ],
    "pagination": {
      "page": 1,
      "size": 20,
      "totalElements": 1,
      "totalPages": 1
    }
  }
}
```

### 12.2 Get User Activity Log
**GET** `/audit-logs/user/{userId}`

### 12.3 Get Entity Change History
**GET** `/audit-logs/entity/{entityType}/{entityId}`

---

## 📊 Analytics and Reporting

### 13.1 Get Organization Statistics
**GET** `/analytics/organizations/{organizationId}/statistics`

**Response:**
```json
{
  "success": true,
  "data": {
    "totalPatients": 1250,
    "totalDoctors": 45,
    "totalTechnicians": 28,
    "totalVisits": 8500,
    "activeUsers": 73,
    "monthlyVisits": [
      {"month": "2024-01", "count": 720},
      {"month": "2024-02", "count": 680}
    ],
    "topSpecializations": [
      {"specialization": "Cardiology", "count": 15},
      {"specialization": "Orthopedics", "count": 12}
    ]
  }
}
```

### 13.2 Get Doctor Performance
**GET** `/analytics/doctors/{doctorId}/performance`

**Query Parameters:**
- `dateFrom` (optional): Start date
- `dateTo` (optional): End date

### 13.3 Get Patient Demographics
**GET** `/analytics/organizations/{organizationId}/demographics`

---

## 🔍 Search and Advanced Queries

### 14.1 Global Search
**GET** `/search`

**Query Parameters:**
- `q` (required): Search query
- `entityTypes` (optional): Comma-separated entity types (patients,doctors,visits)
- `organizationId` (optional): Filter by organization

### 14.2 Advanced Patient Search
**GET** `/patients/advanced-search`

**Query Parameters:**
- `name` (optional): Patient name
- `ageFrom` (optional): Minimum age
- `ageTo` (optional): Maximum age
- `gender` (optional): Gender
- `diagnosis` (optional): Diagnosis keywords
- `doctorId` (optional): Assigned doctor
- `visitDateFrom` (optional): Visit date range
- `visitDateTo` (optional): Visit date range

---

## HTTP Status Codes

| Code | Description |
|------|-------------|
| 200 | Success |
| 201 | Created |
| 400 | Bad Request |
| 401 | Unauthorized |
| 403 | Forbidden |
| 404 | Not Found |
| 409 | Conflict |
| 422 | Validation Error |
| 429 | Too Many Requests |
| 500 | Internal Server Error |

