# API Specification

## Authentication

POST /api/v1/auth/register
POST /api/v1/auth/login
POST /api/v1/auth/refresh
POST /api/v1/auth/logout

---

## Users

GET /api/v1/users
POST /api/v1/users
PATCH /api/v1/users/{id}
DELETE /api/v1/users/{id}

---

## Customers

GET /api/v1/customers
POST /api/v1/customers
PATCH /api/v1/customers/{id}

---

## Appointments

GET /api/v1/appointments
POST /api/v1/appointments
PATCH /api/v1/appointments/{id}
DELETE /api/v1/appointments/{id}

---

## Billing

GET /api/v1/invoices
POST /api/v1/invoices

---

## Analytics

GET /api/v1/analytics/revenue
GET /api/v1/analytics/bookings
