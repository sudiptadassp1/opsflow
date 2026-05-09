# System Architecture

## High-Level Architecture

Client
↓
CDN
↓
Nginx Load Balancer
↓
API Gateway
↓
FastAPI Services
↓
Redis / Celery
↓
PostgreSQL

---

## Backend Components

### API Layer

FastAPI REST endpoints

### Service Layer

Business logic

### Repository Layer

Database access abstraction

### Worker Layer

Asynchronous background tasks

---

## Frontend

Next.js application

Modules:

* Dashboard
* Appointments
* Customers
* Billing
* Analytics

---

## Multi-Tenant Design

Phase 1:
Shared database with tenant_id

Phase 2:
Schema-per-tenant

Phase 3:
Database-per-tenant

---

## Caching

Redis for:

* Sessions
* Permissions
* Appointment availability
