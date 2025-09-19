# 🏥 Hospital Management System - REST API Documentation

## Overview
Comprehensive REST API for hospital management system with JWT authentication, supporting multi-organization healthcare workflows with Chennai-based examples.

## Base URL
```
https://api.hospitalmgmt.com/api/v1
```

## Authentication
All protected endpoints require JWT token authentication:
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
  "email": "info@apollohospitals.com",
  "addressId": "ADDR001",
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
    "email": "info@apollohospitals.com",
    "address": {
      "id": "ADDR001",
      "street": "154, Poonamallee High Road",
      "city": "Chennai",
      "state": "Tamil Nadu",
      "postalCode": "600010",
      "country": "India"
    },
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
        "email": "info@apollohospitals.com",
        "address": {
          "id": "ADDR001",
          "street": "154, Poonamallee High Road",
          "city": "Chennai",
          "state": "Tamil Nadu",
          "postalCode": "600010",
          "country": "India"
        },
        "status": "active",
        "createdAt": "2024-01-15T10:30:00Z"
      },
      {
        "id": "ORG002",
        "name": "Fortis Malar Hospital",
        "email": "contact@fortismalar.com",
        "address": {
          "id": "ADDR002",
          "street": "52, 1st Main Road, Gandhi Nagar",
          "city": "Chennai",
          "state": "Tamil Nadu",
          "postalCode": "600020",
          "country": "India"
        },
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
  "email": "main@apollohospitals.com",
  "status": "inactive"
}
```

### 2.5 Delete Organization
**DELETE** `/organizations/{id}`

---

## 📍 Address Management

### 3.1 Create Address
**POST** `/addresses`

**Request Body:**
```json
{
  "street": "154, Poonamallee High Road",
  "city": "Chennai",
  "state": "Tamil Nadu",
  "postalCode": "600010",
  "country": "India"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": "ADDR001",
    "street": "154, Poonamallee High Road",
    "city": "Chennai",
    "state": "Tamil Nadu",
    "postalCode": "600010",
    "country": "India",
    "createdAt": "2024-01-15T10:30:00Z",
    "updatedAt": "2024-01-15T10:30:00Z"
  }
}
```

### 3.2 Get All Addresses
**GET** `/addresses`

**Query Parameters:**
- `city` (optional): Filter by city
- `state` (optional): Filter by state
- `page` (optional): Page number
- `size` (optional): Page size

### 3.3 Get Address by ID
**GET** `/addresses/{id}`

### 3.4 Update Address
**PATCH** `/addresses/{id}`

**Request Body:**
```json
{
  "street": "154, Poonamallee High Road, Kilpauk",
  "postalCode": "600010"
}
```

### 3.5 Delete Address
**DELETE** `/addresses/{id}`

---

## 👥 Role Management

### 4.1 Create Role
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

### 4.2 Get All Roles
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
      "name": "technician",
      "description": "Medical technician with specialized equipment access"
    }
  ]
}
```

### 4.3 Get Role by ID
**GET** `/roles/{id}`

### 4.4 Update Role
**PATCH** `/roles/{id}`

### 4.5 Delete Role
**DELETE** `/roles/{id}`

---

## 👤 User Management

### 5.1 Create User
**POST** `/users`

**Request Body:**
```json
{
  "name": "Dr. Priya Sharma",
  "email": "dr.priya@apollohospitals.com",
  "password": "securePassword123",
  "roleId": "ROLE002",
  "organizationId": "ORG001",
  "addressId": "ADDR003",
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
    "addressId": "ADDR003",
    "status": "active",
    "createdAt": "2024-01-15T10:30:00Z",
    "updatedAt": "2024-01-15T10:30:00Z"
  }
}
```

### 5.2 Get All Users
**GET** `/users`

**Query Parameters:**
- `roleId` (optional): Filter by role ID
- `organizationId` (optional): Filter by organization ID
- `status` (optional): Filter by status (active/inactive)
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
        "address": {
          "id": "ADDR003",
          "street": "25, Anna Salai",
          "city": "Chennai",
          "state": "Tamil Nadu",
          "postalCode": "600002",
          "country": "India"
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

### 5.3 Get User by ID
**GET** `/users/{id}`

### 5.4 Update User
**PATCH** `/users/{id}`

**Request Body:**
```json
{
  "name": "Dr. Priya Sharma MD",
  "status": "suspended"
}
```

### 5.5 Delete User
**DELETE** `/users/{id}`

### 5.6 Update User Status
**PATCH** `/users/{id}/status`

**Request Body:**
```json
{
  "status": "suspended"
}
```

### 5.7 Change Password
**POST** `/users/{id}/change-password`

**Request Body:**
```json
{
  "currentPassword": "oldPassword123",
  "newPassword": "newSecurePassword456"
}
```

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
  "addressId": "ADDR004",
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
    "addressId": "ADDR004",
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
- `gender` (optional): Filter by gender (male/female/other)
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
        "address": {
          "id": "ADDR004",
          "street": "78, T Nagar Main Road",
          "city": "Chennai",
          "state": "Tamil Nadu",
          "postalCode": "600017",
          "country": "India"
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

---

## 📆 Visit Management

### 7.1 Create Visit
**POST** `/visits`

**Request Body:**
```json
{
  "patientId": "PAT001",
  "doctorId": "USER002",
  "visitDate": "2024-01-20T14:00:00Z",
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
    "diagnosis": "Hypertension - controlled",
    "treatmentSummary": "Continue current medication, monitor BP weekly",
    "createdAt": "2024-01-15T10:30:00Z",
    "updatedAt": "2024-01-15T10:30:00Z"
  }
}
```

### 7.2 Get All Visits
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
        "treatmentSummary": "Continue current medication, monitor BP weekly",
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

### 7.3 Get Visit by ID
**GET** `/visits/{id}`

### 7.4 Update Visit
**PATCH** `/visits/{id}`

**Request Body:**
```json
{
  "diagnosis": "Hypertension - well controlled",
  "treatmentSummary": "Continue medication, next follow-up in 3 months"
}
```

### 7.5 Delete Visit
**DELETE** `/visits/{id}`

### 7.6 Get Doctor's Schedule
**GET** `/visits/doctor-schedule/{doctorId}`

**Query Parameters:**
- `date` (optional): Specific date (YYYY-MM-DD)
- `dateFrom` (optional): Date range start
- `dateTo` (optional): Date range end

---

## 🔍 Audit Log

### 8.1 Get Audit Logs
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

### 8.2 Get User Activity Log
**GET** `/audit-logs/user/{userId}`

### 8.3 Get Entity Change History
**GET** `/audit-logs/entity/{entityType}/{entityId}`

---

## 📊 Analytics and Reporting

### 9.1 Get Organization Statistics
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
    "topDiagnoses": [
      {"diagnosis": "Hypertension", "count": 150},
      {"diagnosis": "Diabetes", "count": 120}
    ]
  }
}
```

### 9.2 Get Doctor Performance
**GET** `/analytics/doctors/{doctorId}/performance`

**Query Parameters:**
- `dateFrom` (optional): Start date
- `dateTo` (optional): End date

### 9.3 Get Patient Demographics
**GET** `/analytics/organizations/{organizationId}/demographics`

---

## 🔍 Search and Advanced Queries

### 10.1 Global Search
**GET** `/search`

**Query Parameters:**
- `q` (required): Search query
- `entityTypes` (optional): Comma-separated entity types (patients,doctors,visits)
- `organizationId` (optional): Filter by organization

### 10.2 Advanced Patient Search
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

## Error Codes

| Code | Description |
|------|-------------|
| `VALIDATION_ERROR` | Request validation failed |
| `AUTHENTICATION_FAILED` | Invalid credentials |
| `TOKEN_EXPIRED` | JWT token expired |
| `INSUFFICIENT_PERMISSIONS` | User lacks required permissions |
| `RESOURCE_NOT_FOUND` | Requested resource not found |
| `DUPLICATE_ENTRY` | Resource already exists |
| `BUSINESS_RULE_VIOLATION` | Business rule violation |
| `RATE_LIMIT_EXCEEDED` | Rate limit exceeded |

