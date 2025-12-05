
# Pharmacy App Blueprint

## Overview

This application is designed for pharmacists to manage the medication cycle efficiently. It includes features for prescription management, inventory tracking, and order monitoring. The application is built with Flutter and designed to connect to any backend system that adheres to the API contract defined in this document. This flexible architecture ensures that the application is entirely independent of any specific database technology.

## Core Architecture

The application follows a clean, decoupled architecture using the Repository Pattern. The UI layer communicates with abstract repository interfaces, and the concrete implementation of these repositories makes HTTP requests to a backend server. The base URL of this server is configurable by the user within the application settings, making it adaptable to any environment.

- **UI Layer**: Composed of Flutter widgets, responsible for displaying data and capturing user input.
- **Repository Layer**: Defines abstract interfaces (`AuthRepository`, `PrescriptionRepository`, etc.) for data operations.
- **API Implementation**: Concrete classes (`ApiAuthRepository`, etc.) that implement the repository interfaces by making calls to an external API.
- **Service Layer**: An `ApiService` that centralizes HTTP request logic, including header management and token injection.

## API Contract

This section defines the HTTP API that the Flutter application expects. Any backend implementation must expose these endpoints to be compatible.

### Authentication

- **Endpoint**: `/auth/login`
- **Method**: `POST`
- **Request Body**:
  ```json
  {
    "email": "user@example.com",
    "password": "your_password"
  }
  ```
- **Success Response (200 OK)**:
  ```json
  {
    "token": "your_jwt_auth_token"
  }
  ```
- **Notes**: The application stores this token and sends it in the `Authorization` header for all subsequent requests (`Authorization: Bearer <token>`).

---

- **Endpoint**: `/auth/register`
- **Method**: `POST`
- **Request Body**:
  ```json
  {
    "email": "user@example.com",
    "password": "your_password"
  }
  ```
- **Success Response**: `201 Created`

### Prescriptions

- **Endpoint**: `/prescriptions`
- **Method**: `GET`
- **Success Response (200 OK)**:
  ```json
  [
    {
      "id": "presc_123",
      "patientName": "John Doe",
      "medication": "Aspirin",
      "dosage": "500mg",
      "date": "2024-07-29T10:00:00Z"
    }
  ]
  ```

---

- **Endpoint**: `/prescriptions`
- **Method**: `POST`
- **Request Body**:
  ```json
  {
      "patientName": "Jane Smith",
      "medication": "Ibuprofen",
      "dosage": "200mg"
  }
  ```
- **Success Response**: `201 Created`

---

- **Endpoint**: `/prescriptions/{id}`
- **Method**: `DELETE`
- **Success Response**: `200 OK`

### Inventory

- **Endpoint**: `/inventory`
- **Method**: `GET`
- **Success Response (200 OK)**:
  ```json
  [
    {
      "id": "item_abc",
      "medication": "Paracetamol",
      "quantity": 150,
      "expiryDate": "2025-12-31T23:59:59Z"
    }
  ]
  ```

---

- **Endpoint**: `/inventory`
- **Method**: `POST`
- **Request Body**:
  ```json
  {
      "medication": "Lisinopril",
      "quantity": 300,
      "expiryDate": "2026-06-30T23:59:59Z"
  }
  ```
- **Success Response**: `201 Created`

---

- **Endpoint**: `/inventory/{id}`
- **Method**: `PUT`
- **Request Body**:
  ```json
  {
    "quantity": 125
  }
  ```
- **Success Response**: `200 OK`

---

- **Endpoint**: `/inventory/{id}`
- **Method**: `DELETE`
- **Success Response**: `200 OK`

### Orders

- **Endpoint**: `/orders`
- **Method**: `GET`
- **Success Response (200 OK)**:
  ```json
  [
    {
      "id": "order_xyz",
      "medication": "Amoxicillin",
      "supplier": "Pharma Inc.",
      "quantity": 500,
      "status": "Shipped"
    }
  ]
  ```
- **Note**: The `status` field can be one of: `Pending`, `Shipped`, `Delivered`, `Cancelled`.

---

- **Endpoint**: `/orders`
- **Method**: `POST`
- **Request Body**:
  ```json
  {
      "medication": "Metformin",
      "supplier": "Health Supplies Co.",
      "quantity": 1000
  }
  ```
- **Success Response**: `201 Created`

---

- **Endpoint**: `/orders/{id}`
- **Method**: `PUT`
- **Request Body**:
  ```json
  {
    "status": "Delivered"
  }
  ```
- **Success Response**: `200 OK`

## Implemented UI Features

- **Theming**: Light and Dark mode support with `provider`.
- **Navigation**: Bottom navigation bar and routing for all main screens.
- **Screens**:
    - **Settings Screen**: Allows user to configure the API Base URL.
    - **Auth Screens**: Login and Registration screens.
    - **Prescription Screen**: View, add, and delete prescriptions.
    - **Inventory Screen**: View, add, delete, and update item quantities. Low-stock alerts are displayed.
    - **Order Tracking Screen**: View, add, and update the status of orders.
