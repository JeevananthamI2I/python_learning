# Hospital User Management System API Documentation

## Overview
This API provides comprehensive user management functionality for hospital/clinic systems, including organization management, user roles, patient management, and visit tracking.

## Base URL
```
https://api.hospital.com/v1
```

## Authentication
All API endpoints require authentication using Bearer token:
```
Authorization: Bearer <access_token>
```

## Common Response Format
```json
{
  "success": true,
  "data": {},
  "message": "Operation successful",
  "timestamp": "2024-01-01T00:00:00Z"
}
```

## Error Response Format
```json
{
  "success": false,
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Validation failed",
    "details": []
  },
  "timestamp": "2024-01-01T00:00:00Z"
}
```

---

## 1. Organization Management

### 1.1 Create Organization
**POST** `/organizations`

**Request Body:**
```json
{
  "name": "City General Hospital",
  "address": "123 Medical Center Dr, City, State 12345",
  "status": "active"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": "550e8400-e29b-41d4-a716-446655440000",
    "name": "City General Hospital",
    "address": "123 Medical Center Dr, City, State 12345",
    "status": "active",
    "createdAt": "2024-01-01T00:00:00Z"
  }
}
```

### 1.2 Get All Organizations
**GET** `/organizations`

**Query Parameters:**
- `status` (optional): Filter by status (active/inactive)
- `page` (optional): Page number (default: 1)
- `size` (optional): Page size (default: 20)

**Response:**
```json
{
  "success": true,
  "data": {
    "organizations": [
      {
        "id": "550e8400-e29b-41d4-a716-446655440000",
        "name": "City General Hospital",
        "address": "123 Medical Center Dr",
        "status": "active",
        "createdAt": "2024-01-01T00:00:00Z"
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

### 1.3 Get Organization by ID
**GET** `/organizations/{id}`

**Response:**
```json
{
  "success": true,
  "data": {
    "id": "550e8400-e29b-41d4-a716-446655440000",
    "name": "City General Hospital",
    "address": "123 Medical Center Dr",
    "status": "active",
    "createdAt": "2024-01-01T00:00:00Z"
  }
}
```

### 1.4 Update Organization
**PUT** `/organizations/{id}`

**Request Body:**
```json
{
  "name": "Updated Hospital Name",
  "address": "Updated Address",
  "status": "inactive"
}
```

### 1.5 Delete Organization
**DELETE** `/organizations/{id}`

---

## 2. Role Management

### 2.1 Create Role
**POST** `/roles`

**Request Body:**
```json
{
  "name": "doctor",
  "description": "Medical doctor with patient care responsibilities"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": "550e8400-e29b-41d4-a716-446655440001",
    "name": "doctor",
    "description": "Medical doctor with patient care responsibilities"
  }
}
```

### 2.2 Get All Roles
**GET** `/roles`

**Response:**
```json
{
  "success": true,
  "data": [
    {
      "id": "550e8400-e29b-41d4-a716-446655440001",
      "name": "doctor",
      "description": "Medical doctor"
    },
    {
      "id": "550e8400-e29b-41d4-a716-446655440002",
      "name": "tech",
      "description": "Medical technician"
    },
    {
      "id": "550e8400-e29b-41d4-a716-446655440003",
      "name": "admin",
      "description": "System administrator"
    }
  ]
}
```

---

## 3. User Management

### 3.1 Create User
**POST** `/users`

**Request Body:**
```json
{
  "name": "Dr. John Smith",
  "email": "john.smith@hospital.com",
  "roleId": "550e8400-e29b-41d4-a716-446655440001",
  "organizationId": "550e8400-e29b-41d4-a716-446655440000",
  "status": "active"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": "550e8400-e29b-41d4-a716-446655440004",
    "name": "Dr. John Smith",
    "email": "john.smith@hospital.com",
    "roleId": "550e8400-e29b-41d4-a716-446655440001",
    "organizationId": "550e8400-e29b-41d4-a716-446655440000",
    "status": "active",
    "createdAt": "2024-01-01T00:00:00Z"
  }
}
```

### 3.2 Get All Users
**GET** `/users`

**Query Parameters:**
- `roleId` (optional): Filter by role
- `organizationId` (optional): Filter by organization
- `status` (optional): Filter by status
- `page` (optional): Page number
- `size` (optional): Page size

### 3.3 Get User by ID
**GET** `/users/{id}`

### 3.4 Update User
**PUT** `/users/{id}`

### 3.5 Delete User
**DELETE** `/users/{id}`

---

## 4. Doctor Profile Management

### 4.1 Create Doctor Profile
**POST** `/doctor-profiles`

**Request Body:**
```json
{
  "userId": "550e8400-e29b-41d4-a716-446655440004",
  "availability": "full_time",
  "licenseVerified": true,
  "specialization": "Cardiology"
}
```

### 4.2 Get Doctor Profile
**GET** `/doctor-profiles/{userId}`

### 4.3 Update Doctor Profile
**PUT** `/doctor-profiles/{userId}`

---

## 5. Patient Management

### 5.1 Create Patient
**POST** `/patients`

**Request Body:**
```json
{
  "name": "Jane Doe",
  "age": 35,
  "gender": "female",
  "organizationId": "550e8400-e29b-41d4-a716-446655440000",
  "createdBy": "550e8400-e29b-41d4-a716-446655440004"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": "550e8400-e29b-41d4-a716-446655440005",
    "name": "Jane Doe",
    "age": 35,
    "gender": "female",
    "organizationId": "550e8400-e29b-41d4-a716-446655440000",
    "createdBy": "550e8400-e29b-41d4-a716-446655440004",
    "createdAt": "2024-01-01T00:00:00Z"
  }
}
```

### 5.2 Get All Patients
**GET** `/patients`

**Query Parameters:**
- `organizationId` (optional): Filter by organization
- `createdBy` (optional): Filter by creator
- `page` (optional): Page number
- `size` (optional): Page size

### 5.3 Get Patient by ID
**GET** `/patients/{id}`

### 5.4 Update Patient
**PUT** `/patients/{id}`

### 5.5 Delete Patient
**DELETE** `/patients/{id}`

---

## 6. Patient Profile Management

### 6.1 Create Patient Profile
**POST** `/patient-profiles`

**Request Body:**
```json
{
  "patientId": "550e8400-e29b-41d4-a716-446655440005",
  "verificationStatus": "verified",
  "insuranceVerified": true,
  "registrationStatus": "complete",
  "emergencyContact": "+1-555-0123"
}
```

### 6.2 Get Patient Profile
**GET** `/patient-profiles/{patientId}`

### 6.3 Update Patient Profile
**PUT** `/patient-profiles/{patientId}`

---

## 7. Visit Management

### 7.1 Create Visit
**POST** `/visits`

**Request Body:**
```json
{
  "patientId": "550e8400-e29b-41d4-a716-446655440005",
  "doctorId": "550e8400-e29b-41d4-a716-446655440004",
  "visitDate": "2024-01-15T10:00:00Z",
  "notes": "Regular checkup",
  "diagnosis": "Healthy",
  "treatmentSummary": "No treatment required"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": "550e8400-e29b-41d4-a716-446655440006",
    "patientId": "550e8400-e29b-41d4-a716-446655440005",
    "doctorId": "550e8400-e29b-41d4-a716-446655440004",
    "visitDate": "2024-01-15T10:00:00Z",
    "notes": "Regular checkup",
    "diagnosis": "Healthy",
    "treatmentSummary": "No treatment required"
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
- `page` (optional): Page number
- `size` (optional): Page size

### 7.3 Get Visit by ID
**GET** `/visits/{id}`

### 7.4 Update Visit
**PUT** `/visits/{id}`

### 7.5 Delete Visit
**DELETE** `/visits/{id}`

---

## 8. Visit Technician Management

### 8.1 Assign Technician to Visit
**POST** `/visits/{visitId}/technicians`

**Request Body:**
```json
{
  "technicianId": "550e8400-e29b-41d4-a716-446655440007",
  "role": "ECG"
}
```

### 8.2 Get Visit Technicians
**GET** `/visits/{visitId}/technicians`

### 8.3 Remove Technician from Visit
**DELETE** `/visits/{visitId}/technicians/{technicianId}`

---

## 9. Doctor-Patient Assignment

### 9.1 Assign Doctor to Patient
**POST** `/doctor-patient-assignments`

**Request Body:**
```json
{
  "doctorId": "550e8400-e29b-41d4-a716-446655440004",
  "patientId": "550e8400-e29b-41d4-a716-446655440005",
  "relationshipType": "primary_care",
  "isActive": true
}
```

### 9.2 Get Doctor-Patient Assignments
**GET** `/doctor-patient-assignments`

**Query Parameters:**
- `doctorId` (optional): Filter by doctor
- `patientId` (optional): Filter by patient
- `isActive` (optional): Filter by active status

### 9.3 Update Assignment
**PUT** `/doctor-patient-assignments/{id}`

### 9.4 Deactivate Assignment
**DELETE** `/doctor-patient-assignments/{id}`

---

## 10. User Organization Management

### 10.1 Assign User to Organization
**POST** `/user-organizations`

**Request Body:**
```json
{
  "userId": "550e8400-e29b-41d4-a716-446655440004",
  "organizationId": "550e8400-e29b-41d4-a716-446655440000",
  "status": "active"
}
```

### 10.2 Get User Organizations
**GET** `/user-organizations`

**Query Parameters:**
- `userId` (optional): Filter by user
- `organizationId` (optional): Filter by organization
- `status` (optional): Filter by status

---

## 11. Audit Log

### 11.1 Get Audit Logs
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
        "id": "550e8400-e29b-41d4-a716-446655440008",
        "actionByUserId": "550e8400-e29b-41d4-a716-446655440004",
        "action": "UPDATE_PATIENT",
        "targetEntity": "Patient",
        "targetId": "550e8400-e29b-41d4-a716-446655440005",
        "metadata": {
          "field": "name",
          "oldValue": "Jane Doe",
          "newValue": "Jane Smith"
        },
        "timestamp": "2024-01-01T00:00:00Z"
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

---

## 12. Search and Analytics

### 12.1 Search Patients
**GET** `/search/patients`

**Query Parameters:**
- `q` (required): Search query
- `organizationId` (optional): Filter by organization

### 12.2 Get Organization Statistics
**GET** `/organizations/{id}/statistics`

**Response:**
```json
{
  "success": true,
  "data": {
    "totalPatients": 150,
    "totalDoctors": 25,
    "totalVisits": 1200,
    "activeUsers": 45,
    "monthlyVisits": [
      {"month": "2024-01", "count": 100},
      {"month": "2024-02", "count": 120}
    ]
  }
}
```

---

## HTTP Status Codes

- `200` - Success
- `201` - Created
- `400` - Bad Request
- `401` - Unauthorized
- `403` - Forbidden
- `404` - Not Found
- `409` - Conflict
- `422` - Validation Error
- `500` - Internal Server Error

## Rate Limiting
- 1000 requests per hour per API key
- 100 requests per minute per user

## Versioning
API versioning is handled through the URL path: `/v1/`

## Pagination
All list endpoints support pagination with the following parameters:
- `page`: Page number (default: 1)
- `size`: Page size (default: 20, max: 100)

## Filtering and Sorting
Most endpoints support filtering and sorting through query parameters:
- `sort`: Field to sort by (e.g., `sort=createdAt`)
- `order`: Sort order (`asc` or `desc`)
- Various entity-specific filters as documented above 