-- seed_data.sql
-- Sample data for the Multi-tenant SaaS Management Database
-- Password hash values below are placeholders for database-design practice only.
USE saas_management;

INSERT INTO tenants (tenant_id, tenant_name, email) VALUES
(1, 'Tech Solutions', 'contact@techsolutions.com'),
(2, 'Smart Services', 'info@smartservices.com'),
(3, 'Digital World', 'admin@digitalworld.com');

INSERT INTO users (user_id, tenant_id, user_name, email, password_hash) VALUES
(1, 1, 'Arun', 'arun@techsolutions.com', 'dummy_hash_001'),
(2, 1, 'Priya', 'priya@techsolutions.com', 'dummy_hash_002'),
(3, 2, 'Karthik', 'karthik@smartservices.com', 'dummy_hash_003'),
(4, 2, 'Divya', 'divya@smartservices.com', 'dummy_hash_004'),
(5, 3, 'Rahul', 'rahul@digitalworld.com', 'dummy_hash_005'),
(6, 3, 'Sneha', 'sneha@digitalworld.com', 'dummy_hash_006');

-- Phone is NULL because it is optional; addresses and dates are sample values.
INSERT INTO user_profiles (profile_id, user_id, phone, address, date_of_birth) VALUES
(1, 1, NULL, 'Chennai', '2002-05-12'),
(2, 2, NULL, 'Coimbatore', '2003-08-20'),
(3, 3, NULL, 'Madurai', '2002-11-15'),
(4, 4, NULL, 'Salem', '2003-02-10'),
(5, 5, NULL, 'Trichy', '2002-07-25'),
(6, 6, NULL, 'Erode', '2003-04-18');

INSERT INTO roles (role_id, role_name, description) VALUES
(1, 'Admin', 'Manages tenant users and application settings'),
(2, 'Manager', 'Manages projects and assigns work'),
(3, 'Employee', 'Works on assigned tasks');

INSERT INTO user_roles (user_id, role_id) VALUES
(1, 1),
(1, 2),
(2, 3),
(3, 1),
(4, 2),
(5, 3),
(6, 3);

INSERT INTO projects (project_id, tenant_id, project_name, description, status) VALUES
(1, 1, 'Website Development', 'Develop the company website', 'active'),
(2, 1, 'Mobile Application', 'Build a mobile application', 'planned'),
(3, 2, 'Billing System', 'Develop a billing and payment system', 'active'),
(4, 3, 'Employee Portal', 'Create an employee self-service portal', 'completed');

INSERT INTO tasks (task_id, project_id, assigned_to, task_title, status, due_date) VALUES
(1, 1, 1, 'Design Homepage', 'done', '2026-12-10'),
(2, 1, 2, 'Develop Login Page', 'in_progress', '2026-12-12'),
(3, 1, 1, 'Connect Database', 'todo', '2026-12-15'),
(4, 2, 2, 'Design Mobile UI', 'in_progress', '2026-12-18'),
(5, 2, 1, 'Develop App Features', 'todo', '2026-12-20'),
(6, 3, 3, 'Create Billing Module', 'done', '2026-12-11'),
(7, 3, 4, 'Test Payment System', 'in_progress', '2026-12-16'),
(8, 4, 5, 'Develop Employee Dashboard', 'done', '2026-12-09');

INSERT INTO subscriptions
(subscription_id, tenant_id, plan_name, start_date, end_date, status, amount) VALUES
(1, 1, 'Premium', '2026-01-01', '2026-12-31', 'active', 9999.00),
(2, 2, 'Standard', '2026-02-01', '2027-01-31', 'active', 4999.00),
(3, 3, 'Basic', '2025-01-01', '2025-12-31', 'expired', 1999.00);
