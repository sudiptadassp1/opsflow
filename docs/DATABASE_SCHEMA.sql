CREATE TABLE organizations (
id UUID PRIMARY KEY,
name VARCHAR(255),
slug VARCHAR(100) UNIQUE,
plan VARCHAR(50),
status VARCHAR(50),
created_at TIMESTAMP
);

CREATE TABLE users (
id UUID PRIMARY KEY,
org_id UUID REFERENCES organizations(id),
email VARCHAR(255),
password_hash TEXT,
full_name VARCHAR(255),
is_active BOOLEAN
);

CREATE TABLE roles (
id UUID PRIMARY KEY,
org_id UUID REFERENCES organizations(id),
name VARCHAR(100)
);

CREATE TABLE permissions (
id UUID PRIMARY KEY,
code VARCHAR(100)
);

CREATE TABLE role_permissions (
role_id UUID REFERENCES roles(id),
permission_id UUID REFERENCES permissions(id)
);

CREATE TABLE customers (
id UUID PRIMARY KEY,
org_id UUID REFERENCES organizations(id),
name VARCHAR(255),
email VARCHAR(255),
phone VARCHAR(50)
);

CREATE TABLE appointments (
id UUID PRIMARY KEY,
org_id UUID REFERENCES organizations(id),
customer_id UUID REFERENCES customers(id),
assigned_to UUID REFERENCES users(id),
start_time TIMESTAMP,
end_time TIMESTAMP,
status VARCHAR(50)
);

CREATE TABLE invoices (
id UUID PRIMARY KEY,
org_id UUID REFERENCES organizations(id),
customer_id UUID REFERENCES customers(id),
total NUMERIC(12,2),
status VARCHAR(50)
);

CREATE TABLE payments (
id UUID PRIMARY KEY,
invoice_id UUID REFERENCES invoices(id),
amount NUMERIC(12,2),
gateway VARCHAR(50),
status VARCHAR(50)
);

CREATE TABLE audit_logs (
id UUID PRIMARY KEY,
org_id UUID REFERENCES organizations(id),
actor_id UUID REFERENCES users(id),
action VARCHAR(255),
metadata JSONB
);
