# E-Commerce Backend (Learning Project)

## Overview
This project is a backend system for an e-commerce platform.  
It is designed as a **learning exercise** to practice:
- **Java 21 features** (records, pattern matching, virtual threads, sequenced collections, structured concurrency).
- **Spring Boot 3** (REST APIs, Spring Data JPA, Spring Security, validation, actuator).
- **Docker** (containerized dev environment).
- **Incremental cloud adoption** with AWS (RDS, S3, SNS/SQS, OpenSearch).
- **Security & DevOps** (JWT/OIDC, CI/CD pipelines, observability).

The goal is to **start small** (monolith with Docker Compose) and **grow iteratively** into a production-like distributed system.

---

## Objectives
- Provide CRUD APIs for products, carts, users, and orders.
- Implement secure checkout with inventory & payment flow.
- Explore Java 7 → 21 language features in real code.
- Containerize with Docker for consistent local development.
- Support incremental enhancements (search, notifications, integrations, AWS infra).

---

## Core Features (MVP)
1. **User Management**
    - Register/login users (local stub → later OAuth2/JWT).
    - Roles: `CUSTOMER`, `ADMIN`.
    - Profile: name, email, address.

2. **Product Catalog**
    - CRUD endpoints for products (admin).
    - Product fields: id, name, description, price, stock, category.
    - Search & filter by category, price range.

3. **Shopping Cart**
    - Each user has one active cart.
    - Add/remove products.
    - Update quantity.
    - View cart total.

4. **Order Management**
    - Checkout: convert cart → order.
    - Order states: `PENDING`, `PAID`, `SHIPPED`, `DELIVERED`, `CANCELLED`.
    - Use Java 21 **pattern matching switch** for state transitions.
    - Store order history.

5. **Payments (stub for MVP)**
    - Simulate payment provider response (success/fail).
    - Use **sealed interface** for `Payment` types (`CreditCard`, `PayPal`, `GiftCard`).
    - Ensure idempotency for checkout requests.

---

## Tech Stack
- **Java 21**
- **Spring Boot 3.3**
- **Spring Data JPA** (Postgres)
- **Spring Security** (JWT stub → later OIDC via Cognito)
- **Redis** (cart cache, later rate limiting)
- **Docker & Docker Compose**
- **Maven**

---

## Java Feature Targets
- Java 7: Try-with-resources, NIO file API for config/seeding.
- Java 8: Streams & Lambdas for filtering/sorting products.
- Java 11: `HttpClient` (payment simulation).
- Java 14: Switch expressions for order state machine.
- Java 16/17: Records for DTOs, sealed classes for `Payment`.
- Java 21: Virtual threads for checkout & concurrent order processing, structured concurrency for aggregating product recommendations.

---

## System Design (MVP)
**Architecture:** Modular monolith (expandable to microservices).

**Modules**
- `user-service` (users, auth)
- `catalog-service` (products)
- `cart-service` (cart state, Redis)
- `order-service` (checkout, payments, order history)

**Storage**
- Postgres: users, products, orders
- Redis: carts, session cache

**Observability**
- Spring Boot Actuator
- Micrometer → Prometheus → Grafana (via Docker Compose)

---

## API Endpoints (MVP)
**Auth**
- `POST /auth/register`
- `POST /auth/login`

**Products**
- `GET /products?category=&q=&minPrice=&maxPrice=`
- `GET /products/{id}`
- `POST /products` (admin)
- `PUT /products/{id}` (admin)
- `DELETE /products/{id}` (admin)

**Cart**
- `GET /cart`
- `POST /cart/items` (add item)
- `PATCH /cart/items/{id}` (update qty)
- `DELETE /cart/items/{id}`

**Orders**
- `POST /orders/checkout`
- `GET /orders`
- `GET /orders/{id}`
- `PATCH /orders/{id}/status` (admin)

---

## Milestones (Incremental Roadmap)

### **M0 – Bootstrap**
- Spring Boot 3 app (Maven, Java 21).
- Docker Compose with Postgres + Redis.
- Basic REST endpoints for `Product` CRUD.
- Records for DTOs.
- Unit tests (JUnit 5 + Testcontainers).

### **M1 – Core Commerce**
- User management (JWT auth, roles).
- Cart service (Redis).
- Order service with state machine.
- Payment simulation (sealed classes).
- Virtual threads for checkout flow.

### **M2 – Cloud Foundation**
- Migrate DB → AWS RDS Postgres.
- Store product images → S3 (pre-signed URLs).
- Deploy app → AWS ECS Fargate (via CDK).
- Cognito for auth.

### **M3 – Event Driven**
- Outbox pattern for order events.
- SNS + SQS for async notifications (order shipped, delivered).
- Lambda consumer for sending emails.

### **M4 – Search & Analytics**
- Product search → OpenSearch.
- Order data → Kinesis → S3 → Athena queries.
- Grafana dashboards for KPIs.

### **M5 – Hardening**
- WAF + rate limits per user.
- CI/CD with GitHub Actions (build, test, Docker, deploy).
- Tracing with OpenTelemetry.

---

## Optional Enhancements
- Coupon system (percentage/flat discounts).
- Wishlist per user.
- Multi-currency support.
- Recommendation engine (parallel product fetch via structured concurrency).
- Admin dashboard (metrics, orders).

---

## Getting Started (Dev)
1. Clone repo:
   ```bash
   git clone https://github.com/cmariscalaws/ecommerce-backend.git
   cd ecommerce-backend

