# RAHLET UMRAH - COMPREHENSIVE TECHNICAL PLAN

**Document Version:** 1.0  
**Last Updated:** February 8, 2026  
**Project Name:** Rahlet Umrah - Digital Marketplace for Hajj & Umrah Services

---

## Table of Contents

1. [Architecture Overview](#architecture-overview)
2. [Tech Stack Justification](#tech-stack-justification)
3. [Database Schema](#database-schema)
4. [API Endpoints Structure](#api-endpoints-structure)
5. [Authentication System](#authentication-system)
6. [Booking Workflow](#booking-workflow)
7. [Vendor Booking Roles Feature](#vendor-booking-roles-feature)
8. [File/Folder Structure](#filefolder-structure)
9. [Third-Party Integrations](#third-party-integrations)
10. [Deployment Architecture](#deployment-architecture)
11. [Security Measures](#security-measures)
12. [Performance Optimization](#performance-optimization)

---

## Architecture Overview

### Architecture Decision: Hybrid Approach (Monolithic Backend with Modular Frontend)

#### Rationale:

- **Backend (Express.js + PostgreSQL):** Monolithic architecture for MVP phase to ensure rapid development and simplified deployment
- **Frontend (Flutter + Next.js):** Modular, component-based architecture to maximize code reuse and maintainability
- **Scalability Path:** The monolithic backend can be decomposed into microservices (Auth Service, Booking Service, Payment Service, Vendor Service) during Phase 3 if needed

### System Overview Diagram

```
┌─────────────────────────────────────────────────────────────────┐
│                        CLIENT LAYER                              │
├──────────────────────────┬──────────────────────┬────────────────┤
│   Flutter Mobile App     │   Next.js Website    │  Admin/Vendor   │
│  (Android & iOS)         │   (Browser-based)    │   Dashboards    │
└──────────────────────────┴──────────────────────┴────────────────┘
                                    │
                                    ▼
┌─────────────────────────────────────────────────────────────────┐
│                      API GATEWAY LAYER                           │
│  (Express.js Request Validation & Routing)                      │
└─────────────────────────────────────────────────────────────────┘
                                    │
        ┌───────────────────────────┼───────────────────────────┐
        ▼                           ▼                           ▼
┌──────────────────┐    ┌──────────────────┐    ┌──────────────────┐
│ Auth Service     │    │ Booking Service  │    │ Payment Service  │
│ - JWT tokens     │    │ - Reservations   │    │ - Transactions   │
│ - OTP/Email      │    │ - Booking roles  │    │ - Refunds        │
└──────────────────┘    └──────────────────┘    └──────────────────┘
        │                       │                       │
        └───────────────────────┼───────────────────────┘
                                ▼
                    ┌──────────────────────────┐
                    │   PostgreSQL Database    │
                    │  (Centralized Data)      │
                    └──────────────────────────┘
                                │
        ┌───────────────────────┼───────────────────────┐
        ▼                       ▼                       ▼
   ┌─────────┐          ┌─────────┐           ┌──────────────┐
   │  Cache  │          │ Search  │           │ File Storage │
   │ (Redis) │          │ (ES)    │           │ (S3/Cloud)   │
   └─────────┘          └─────────┘           └──────────────┘
```

---

## Tech Stack Justification

### Frontend Stack

#### **Flutter (Mobile App)**

| Aspect              | Justification                                                       |
| ------------------- | ------------------------------------------------------------------- |
| **Cross-platform**  | Single codebase for Android & iOS reduces development time and cost |
| **Performance**     | Native-like performance with Dart compilation                       |
| **User Experience** | Rich UI components for seamless booking experience                  |
| **Offline Support** | LocalStorage/SQLite for offline functionality during registration   |
| **Hot Reload**      | Accelerates development cycles                                      |

#### **Next.js (Website)**

| Aspect                 | Justification                                      |
| ---------------------- | -------------------------------------------------- |
| **SEO Optimization**   | Server-side rendering for search engine visibility |
| **Performance**        | Automatic code splitting and optimization          |
| **API Routes**         | Built-in backend capabilities for middleware       |
| **TypeScript Support** | Type safety and better developer experience        |
| **Deployment**         | Seamless Vercel integration with auto-scaling      |
| **PWA Ready**          | Progressive web app capabilities for web users     |

### Backend Stack

#### **Express.js (REST API Server)**

| Aspect              | Justification                                           |
| ------------------- | ------------------------------------------------------- |
| **Lightweight**     | Minimal overhead, perfect for MVP with rapid scaling    |
| **Ecosystem**       | Extensive middleware libraries (auth, validation, etc.) |
| **Node.js Runtime** | JavaScript everywhere - full-stack development          |
| **Performance**     | Handles thousands of concurrent connections             |
| **Learning Curve**  | Familiar to JavaScript developers                       |

#### **PostgreSQL (Database)**

| Aspect               | Justification                                 |
| -------------------- | --------------------------------------------- |
| **ACID Compliance**  | Critical for payment & booking transactions   |
| **Relational Model** | Perfect for complex booking relationships     |
| **JSON Support**     | jsonb columns for flexible booking role data  |
| **Scalability**      | Proven at enterprise scale                    |
| **Security**         | Role-based access control, encryption options |
| **Cost-Effective**   | Open-source with no licensing fees            |

### Supporting Technologies

| Technology                      | Purpose                                            |
| ------------------------------- | -------------------------------------------------- |
| **JWT (JSON Web Tokens)**       | Stateless authentication for scalability           |
| **Redis**                       | Session caching, rate limiting, real-time features |
| **Docker**                      | Containerization for consistent deployment         |
| **GitHub Actions**              | CI/CD pipelines for automated testing & deployment |
| **AWS S3/Google Cloud Storage** | File uploads for package images & documents        |

---

## Database Schema

### Core Tables

#### **1. Users Table**

```sql
CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  phone VARCHAR(20) UNIQUE NOT NULL,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(255) UNIQUE,
  password_hash VARCHAR(255),
  profile_picture_url TEXT,
  national_id VARCHAR(50),
  date_of_birth DATE,
  user_type ENUM('customer', 'vendor', 'admin') NOT NULL DEFAULT 'customer',
  status ENUM('active', 'inactive', 'suspended', 'pending_verification') DEFAULT 'pending_verification',
  is_email_verified BOOLEAN DEFAULT false,
  is_phone_verified BOOLEAN DEFAULT false,
  last_login TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  deleted_at TIMESTAMP
);

CREATE INDEX idx_users_phone ON users(phone);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_user_type ON users(user_type);
```

#### **2. Vendors Table**

```sql
CREATE TABLE vendors (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  business_name VARCHAR(255) NOT NULL,
  business_license_number VARCHAR(100) UNIQUE NOT NULL,
  license_expiry_date DATE NOT NULL,
  business_address TEXT NOT NULL,
  business_phone VARCHAR(20) NOT NULL,
  bank_account_name VARCHAR(255),
  bank_account_number VARCHAR(50),
  bank_name VARCHAR(100),
  iban VARCHAR(50),
  commission_percentage DECIMAL(5, 2) DEFAULT 5.0,
  is_verified BOOLEAN DEFAULT false,
  verification_date TIMESTAMP,
  rating DECIMAL(3, 2) DEFAULT 0,
  total_bookings INTEGER DEFAULT 0,
  status ENUM('pending', 'approved', 'rejected', 'suspended') DEFAULT 'pending',
  stripe_account_id VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  deleted_at TIMESTAMP
);

CREATE INDEX idx_vendors_user_id ON vendors(user_id);
CREATE INDEX idx_vendors_status ON vendors(status);
```

#### **3. Packages Table**

```sql
CREATE TABLE packages (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  vendor_id UUID NOT NULL REFERENCES vendors(id) ON DELETE CASCADE,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  package_type ENUM('umrah', 'hajj', 'extended_umrah') NOT NULL,
  duration_days INTEGER NOT NULL,
  price_per_person DECIMAL(10, 2) NOT NULL,
  currency VARCHAR(3) DEFAULT 'SAR',
  accommodation_level ENUM('basic', 'standard', 'premium', 'luxury') NOT NULL,
  max_participants INTEGER,
  departure_date DATE NOT NULL,
  return_date DATE NOT NULL,
  included_services TEXT,
  itinerary JSONB,
  images JSONB DEFAULT '[]',
  availability_status ENUM('available', 'limited', 'sold_out', 'cancelled') DEFAULT 'available',
  available_seats INTEGER,
  rating DECIMAL(3, 2) DEFAULT 0,
  reviews_count INTEGER DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  deleted_at TIMESTAMP
);

CREATE INDEX idx_packages_vendor_id ON packages(vendor_id);
CREATE INDEX idx_packages_departure_date ON packages(departure_date);
CREATE INDEX idx_packages_availability ON packages(availability_status);
```

#### **4. Bookings Table**

```sql
CREATE TABLE bookings (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  booking_number VARCHAR(20) UNIQUE NOT NULL,
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
  package_id UUID NOT NULL REFERENCES packages(id) ON DELETE RESTRICT,
  vendor_id UUID NOT NULL REFERENCES vendors(id) ON DELETE RESTRICT,
  number_of_participants INTEGER NOT NULL,
  total_price DECIMAL(10, 2) NOT NULL,
  currency VARCHAR(3) DEFAULT 'SAR',
  booking_status ENUM('pending', 'confirmed', 'cancelled', 'completed') DEFAULT 'pending',
  payment_status ENUM('unpaid', 'partially_paid', 'paid', 'refunded') DEFAULT 'unpaid',

  -- Contact information shared with vendor
  shared_phone VARCHAR(20) NOT NULL,
  shared_email VARCHAR(255) NOT NULL,
  shared_additional_notes TEXT,

  -- Booking timeline
  booked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  confirmed_at TIMESTAMP,
  completed_at TIMESTAMP,
  cancelled_at TIMESTAMP,
  cancellation_reason TEXT,

  -- Tracking
  booking_reference_sent_at TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  deleted_at TIMESTAMP
);

CREATE INDEX idx_bookings_user_id ON bookings(user_id);
CREATE INDEX idx_bookings_vendor_id ON bookings(vendor_id);
CREATE INDEX idx_bookings_package_id ON bookings(package_id);
CREATE INDEX idx_bookings_status ON bookings(booking_status);
CREATE INDEX idx_bookings_booking_number ON bookings(booking_number);
```

#### **5. Booking Roles Table**

```sql
CREATE TABLE booking_roles (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  booking_id UUID NOT NULL REFERENCES bookings(id) ON DELETE CASCADE,
  vendor_id UUID NOT NULL REFERENCES vendors(id) ON DELETE CASCADE,
  role_name VARCHAR(100) NOT NULL,
  role_description TEXT,
  assigned_to_user_id UUID REFERENCES users(id),
  assigned_to_name VARCHAR(255),
  assigned_to_phone VARCHAR(20),
  assigned_to_email VARCHAR(255),
  status ENUM('pending', 'assigned', 'in_progress', 'completed') DEFAULT 'pending',
  internal_notes TEXT,
  completion_date TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_booking_roles_booking_id ON booking_roles(booking_id);
CREATE INDEX idx_booking_roles_vendor_id ON booking_roles(vendor_id);
CREATE INDEX idx_booking_roles_status ON booking_roles(status);
```

#### **6. Payments Table**

```sql
CREATE TABLE payments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  booking_id UUID NOT NULL REFERENCES bookings(id) ON DELETE RESTRICT,
  vendor_id UUID NOT NULL REFERENCES vendors(id) ON DELETE RESTRICT,
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
  amount DECIMAL(10, 2) NOT NULL,
  currency VARCHAR(3) DEFAULT 'SAR',
  payment_method ENUM('credit_card', 'debit_card', 'bank_transfer', 'wallet', 'apple_pay', 'google_pay') NOT NULL,
  payment_status ENUM('pending', 'completed', 'failed', 'refunded', 'cancelled') DEFAULT 'pending',

  -- Payment gateway details
  payment_gateway VARCHAR(50) NOT NULL,
  transaction_id VARCHAR(255) UNIQUE,
  payment_gateway_response JSONB,

  -- Commission tracking
  platform_commission DECIMAL(10, 2),
  vendor_amount DECIMAL(10, 2),

  paid_at TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_payments_booking_id ON payments(booking_id);
CREATE INDEX idx_payments_vendor_id ON payments(vendor_id);
CREATE INDEX idx_payments_user_id ON payments(user_id);
CREATE INDEX idx_payments_status ON payments(payment_status);
```

#### **7. Refunds Table**

```sql
CREATE TABLE refunds (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  payment_id UUID NOT NULL REFERENCES payments(id) ON DELETE RESTRICT,
  booking_id UUID NOT NULL REFERENCES bookings(id) ON DELETE RESTRICT,
  refund_amount DECIMAL(10, 2) NOT NULL,
  refund_reason VARCHAR(255),
  refund_status ENUM('pending', 'processed', 'failed', 'cancelled') DEFAULT 'pending',
  initiated_by_user_id UUID NOT NULL REFERENCES users(id),
  initiated_by_role ENUM('user', 'vendor', 'admin') NOT NULL,
  processed_at TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_refunds_payment_id ON refunds(payment_id);
CREATE INDEX idx_refunds_booking_id ON refunds(booking_id);
```

#### **8. OTP Verifications Table**

```sql
CREATE TABLE otp_verifications (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  phone_number VARCHAR(20),
  email VARCHAR(255),
  otp_code VARCHAR(6) NOT NULL,
  verification_type ENUM('phone', 'email') NOT NULL,
  is_verified BOOLEAN DEFAULT false,
  verified_at TIMESTAMP,
  attempts INTEGER DEFAULT 0,
  max_attempts INTEGER DEFAULT 3,
  expires_at TIMESTAMP NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_otp_user_id ON otp_verifications(user_id);
CREATE INDEX idx_otp_phone ON otp_verifications(phone_number);
```

#### **9. Reviews Table**

```sql
CREATE TABLE reviews (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  booking_id UUID NOT NULL REFERENCES bookings(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  vendor_id UUID NOT NULL REFERENCES vendors(id) ON DELETE CASCADE,
  package_id UUID NOT NULL REFERENCES packages(id) ON DELETE CASCADE,
  rating INTEGER NOT NULL CHECK (rating >= 1 AND rating <= 5),
  review_text TEXT,
  is_verified_purchase BOOLEAN DEFAULT true,
  helpful_count INTEGER DEFAULT 0,
  unhelpful_count INTEGER DEFAULT 0,
  status ENUM('pending', 'approved', 'rejected') DEFAULT 'pending',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_reviews_vendor_id ON reviews(vendor_id);
CREATE INDEX idx_reviews_user_id ON reviews(user_id);
```

#### **10. Admin Audit Log Table**

```sql
CREATE TABLE audit_logs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  admin_user_id UUID NOT NULL REFERENCES users(id),
  action_type VARCHAR(100) NOT NULL,
  entity_type VARCHAR(100) NOT NULL,
  entity_id UUID,
  old_values JSONB,
  new_values JSONB,
  status ENUM('success', 'failed') DEFAULT 'success',
  ip_address VARCHAR(45),
  user_agent TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_audit_logs_admin_id ON audit_logs(admin_user_id);
CREATE INDEX idx_audit_logs_created_at ON audit_logs(created_at);
```

#### **11. Notifications Table**

```sql
CREATE TABLE notifications (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  notification_type VARCHAR(50) NOT NULL,
  title VARCHAR(255) NOT NULL,
  message TEXT NOT NULL,
  related_entity_type VARCHAR(100),
  related_entity_id UUID,
  is_read BOOLEAN DEFAULT false,
  read_at TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_notifications_user_id ON notifications(user_id);
CREATE INDEX idx_notifications_is_read ON notifications(is_read);
```

---

## API Endpoints Structure

### Base URL

```
https://api.rahletumrah.com/v1
```

### Authentication Endpoints

| Method | Endpoint                | Purpose                                   |
| ------ | ----------------------- | ----------------------------------------- |
| POST   | `/auth/register`        | User registration with phone & name (OTP) |
| POST   | `/auth/send-otp`        | Send OTP to phone                         |
| POST   | `/auth/verify-otp`      | Verify OTP                                |
| POST   | `/auth/login`           | Login with phone + OTP                    |
| POST   | `/auth/refresh-token`   | Refresh JWT token                         |
| POST   | `/auth/logout`          | Logout user                               |
| POST   | `/auth/forgot-password` | Send password reset email                 |
| POST   | `/auth/reset-password`  | Reset password with token                 |
| POST   | `/auth/verify-email`    | Verify email address                      |

#### Registration/Login Flow (Updated)

- User provides name and phone number
- System sends OTP to phone
- User enters OTP to verify phone
- Account is created upon successful OTP verification
- Login: User enters phone, receives OTP, enters OTP to log in

**API Example:**
POST /auth/register
{
"name": "Ahmed Al-Rashid",
"phone": "+966501234567"
}
POST /auth/send-otp
{
"phone": "+966501234567"
}
POST /auth/verify-otp
{
"phone": "+966501234567",
"otp": "123456"
}
POST /auth/login
{
"phone": "+966501234567"
}
POST /auth/verify-otp (for login)
{
"phone": "+966501234567",
"otp": "654321"
}

### User Profile Endpoints

| Method | Endpoint                    | Purpose                  |
| ------ | --------------------------- | ------------------------ |
| GET    | `/users/me`                 | Get current user profile |
| PUT    | `/users/me`                 | Update user profile      |
| GET    | `/users/me/bookings`        | Get user's bookings      |
| GET    | `/users/me/booking-history` | Get booking history      |
| PUT    | `/users/me/preferences`     | Update preferences       |
| DELETE | `/users/me`                 | Delete user account      |

### Vendor Endpoints

| Method | Endpoint                            | Purpose                   |
| ------ | ----------------------------------- | ------------------------- |
| POST   | `/vendors/register`                 | Vendor registration       |
| GET    | `/vendors/:id`                      | Get vendor profile        |
| PUT    | `/vendors/:id`                      | Update vendor profile     |
| GET    | `/vendors/:id/packages`             | Get vendor's packages     |
| POST   | `/vendors/:id/packages`             | Create new package        |
| PUT    | `/vendors/:id/packages/:pkg_id`     | Update package            |
| DELETE | `/vendors/:id/packages/:pkg_id`     | Delete package            |
| GET    | `/vendors/:id/bookings`             | Get vendor's bookings     |
| PUT    | `/vendors/:id/bookings/:booking_id` | Update booking status     |
| GET    | `/vendors/:id/analytics`            | Get vendor analytics      |
| POST   | `/vendors/:id/documents`            | Upload business documents |

### Package Endpoints

| Method | Endpoint                     | Purpose                          |
| ------ | ---------------------------- | -------------------------------- |
| GET    | `/packages`                  | List all packages (with filters) |
| GET    | `/packages/:id`              | Get package details              |
| GET    | `/packages/:id/reviews`      | Get package reviews              |
| GET    | `/packages/:id/availability` | Check availability               |
| POST   | `/packages/:id/favorites`    | Add to favorites                 |
| DELETE | `/packages/:id/favorites`    | Remove from favorites            |

**Query Parameters for `/packages`:**

```
- search: string (package name/description)
- vendor_id: UUID
- type: umrah|hajj|extended_umrah
- accommodation: basic|standard|premium|luxury
- min_price: number
- max_price: number
- departure_date_from: ISO date
- departure_date_to: ISO date
- duration_min: number
- duration_max: number
- rating_min: number
- sort_by: price|rating|departure_date
- page: number
- limit: number
```

### Booking Endpoints

| Method | Endpoint                       | Purpose                           |
| ------ | ------------------------------ | --------------------------------- |
| POST   | `/bookings`                    | Create booking (requires auth)    |
| GET    | `/bookings/:id`                | Get booking details               |
| GET    | `/bookings`                    | Get user's bookings               |
| PUT    | `/bookings/:id/contact-info`   | Update shared contact info        |
| PUT    | `/bookings/:id/cancel`         | Cancel booking                    |
| GET    | `/bookings/:id/roles`          | Get booking roles                 |
| POST   | `/bookings/:id/roles`          | Add booking role (vendor only)    |
| PUT    | `/bookings/:id/roles/:role_id` | Update booking role (vendor only) |
| DELETE | `/bookings/:id/roles/:role_id` | Delete booking role (vendor only) |

### Payment Endpoints

| Method | Endpoint                 | Purpose                 |
| ------ | ------------------------ | ----------------------- |
| POST   | `/payments/initiate`     | Initiate payment        |
| GET    | `/payments/:id`          | Get payment details     |
| POST   | `/payments/:id/callback` | Payment gateway webhook |
| POST   | `/payments/:id/retry`    | Retry failed payment    |
| GET    | `/payments`              | Get user's payments     |
| POST   | `/refunds`               | Initiate refund         |
| GET    | `/refunds/:id`           | Get refund status       |

### Admin Endpoints

| Method | Endpoint                    | Purpose                     |
| ------ | --------------------------- | --------------------------- |
| GET    | `/admin/users`              | List all users              |
| GET    | `/admin/users/:id`          | Get user details            |
| PUT    | `/admin/users/:id/status`   | Update user status          |
| DELETE | `/admin/users/:id`          | Delete user                 |
| GET    | `/admin/vendors`            | List vendors                |
| PUT    | `/admin/vendors/:id/status` | Approve/reject vendor       |
| GET    | `/admin/bookings`           | List all bookings           |
| GET    | `/admin/payments`           | List all payments           |
| GET    | `/admin/analytics`          | Platform analytics          |
| GET    | `/admin/audit-logs`         | View audit logs             |
| POST   | `/admin/system-config`      | Update system configuration |

### Search & Discovery Endpoints

| Method | Endpoint           | Purpose                      |
| ------ | ------------------ | ---------------------------- |
| GET    | `/search/packages` | Advanced package search      |
| GET    | `/search/vendors`  | Search vendors               |
| GET    | `/trending`        | Trending packages            |
| GET    | `/recommendations` | Personalized recommendations |

### Notification Endpoints

| Method | Endpoint                  | Purpose                   |
| ------ | ------------------------- | ------------------------- |
| GET    | `/notifications`          | Get user notifications    |
| PUT    | `/notifications/:id/read` | Mark notification as read |
| DELETE | `/notifications/:id`      | Delete notification       |

---

## Authentication System

### Architecture

```
┌──────────────────────────┐
│  Client Application      │
│  (Mobile/Web)            │
└──────────────────────────┘
            │
            ▼
┌──────────────────────────────────────────┐
│  Request with JWT Token in Header        │
│  Authorization: Bearer <jwt_token>       │
└──────────────────────────────────────────┘
            │
            ▼
┌──────────────────────────────────────────┐
│  Express Middleware                      │
│  - Verify JWT signature                  │
│  - Check token expiration                │
│  - Validate user status                  │
└──────────────────────────────────────────┘
            │
    ┌───────┴─────────┐
    │                 │
    ▼                 ▼
┌──────────┐     ┌──────────┐
│ Valid    │     │ Invalid  │
│ Request  │     │ Request  │
└──────────┘     └──────────┘
```

### Mobile Authentication Flow (OTP-based)

```
1. User enters phone number
   ↓
2. Backend sends OTP to phone (SMS)
   ↓
3. User enters OTP in app
   ↓
4. Backend verifies OTP
   ↓
5. Create JWT token + Refresh token
   ↓
6. Return tokens to mobile app
   ↓
7. Store tokens in secure storage (Keychain/Keystore)
```

#### Updated Registration/Login Flow

1. User enters name and phone number
2. Backend sends OTP to phone
3. User enters OTP
4. Backend verifies OTP
5. Account is created (registration) or user is logged in (login)
6. JWT token is issued
7. Token stored securely

### JWT Token Structure

```json
{
  "header": {
    "alg": "HS256",
    "typ": "JWT"
  },
  "payload": {
    "sub": "user_uuid",
    "email": "user@example.com",
    "phone": "+966123456789",
    "user_type": "customer|vendor|admin",
    "iat": 1707420000,
    "exp": 1707506400,
    "roles": ["user", "vendor"]
  },
  "signature": "HMACSHA256(base64UrlEncode(header) + '.' + base64UrlEncode(payload), secret)"
}
```

### Implementation Details

```javascript
// Express middleware for JWT verification
const authenticateToken = (req, res, next) => {
  const authHeader = req.headers["authorization"];
  const token = authHeader && authHeader.split(" ")[1];

  if (!token) {
    return res.status(401).json({ error: "Access token required" });
  }

  jwt.verify(token, process.env.JWT_SECRET, (err, decoded) => {
    if (err) {
      return res.status(403).json({ error: "Invalid or expired token" });
    }
    req.user = decoded;
    next();
  });
};

// OTP generation and verification
const generateOTP = (length = 6) => {
  return Math.floor(Math.random() * Math.pow(10, length))
    .toString()
    .padStart(length, "0");
};

const sendOTP = async (phoneNumber, otp) => {
  // Send via SMS service (Twilio, SNS, etc.)
};

const verifyOTP = async (userId, otpCode) => {
  const record = await OTPVerification.findOne({
    user_id: userId,
    otp_code: otpCode,
    expires_at: { $gt: new Date() },
  });
  return !!record;
};
```

### Token Refresh Mechanism

```javascript
POST /auth/refresh-token
Body: {
  "refresh_token": "refresh_token_value"
}

Response: {
  "access_token": "new_jwt_token",
  "refresh_token": "new_refresh_token",
  "expires_in": 3600
}
```

### Role-Based Access Control (RBAC)

```javascript
const authorize = (roles) => {
  return (req, res, next) => {
    if (!req.user) {
      return res.status(401).json({ error: "Unauthorized" });
    }
    if (!roles.includes(req.user.user_type)) {
      return res.status(403).json({ error: "Forbidden" });
    }
    next();
  };
};

// Usage:
router.get("/admin/users", authenticateToken, authorize(["admin"]), getUsers);
```

---

## Booking Workflow

### Complete Booking Journey

```
┌────────────────────────────────────────────────────────────────┐
│                   BOOKING WORKFLOW                             │
└────────────────────────────────────────────────────────────────┘

PHASE 1: USER REGISTRATION (Pre-Booking)
───────────────────────────────────────
  1. User launches app/website
  2. Registers with:
     - Phone number (OTP verification)
     - Email (verification link)
     - Full name
     - Password (web only)
  3. Account activated
  4. User profile created

PHASE 2: PACKAGE DISCOVERY & SELECTION
──────────────────────────────────────
  1. User browses/searches packages
     - Filter by: type, price, date, accommodation level
     - View vendor details
     - Read reviews & ratings
  2. User selects a package
  3. Views detailed package itinerary
  4. Checks availability

PHASE 3: BOOKING INITIATION
───────────────────────────
  1. User clicks "Book Now"
  2. Selects number of participants
  3. Review booking summary with total price
  4. Proceed to booking details

PHASE 4: CONTACT INFO SHARING (KEY REQUIREMENT)
───────────────────────────────────────────────
  1. System displays contact info form
  2. User enters:
     - Primary phone number (to share with vendor)
     - Email address (to share with vendor)
     - Optional notes/special requests
  3. User confirms data to share with vendor
  4. Continue to payment

PHASE 5: PAYMENT
───────────────
  1. Select payment method:
     - Credit/Debit card
     - Bank transfer
     - Digital wallet
  2. Process payment via payment gateway
  3. Payment confirmation received
  4. Update booking_status & payment_status

PHASE 6: BOOKING CONFIRMATION
─────────────────────────────
  1. Send confirmation email to user
  2. Send booking details + shared contact info to vendor
  3. Vendor can view booking in dashboard
  4. User receives booking reference number
  5. Display receipt & download option

PHASE 7: VENDOR MANAGEMENT (BOOKING ROLES)
───────────────────────────────────────────
  1. Vendor logs into dashboard
  2. Views new booking with:
     - User's shared phone & email
     - Booking details
     - Participant information
  3. Can add booking roles:
     - "Guide Assignment"
     - "Accommodation Coordinator"
     - "Transport Coordinator"
     - "Documentation Handler"
     - Custom roles
  4. Each role can have:
     - Assigned staff member
     - Status tracking
     - Internal notes
     - Completion date

PHASE 8: POST-BOOKING MANAGEMENT
────────────────────────────────
  1. User can:
     - View booking status in "My Bookings"
     - Modify contact info if needed
     - Cancel booking (with refund policy)
     - Chat with vendor (future enhancement)
     - Add to favorites/share
  2. Vendor can:
     - Update booking status
     - Add/update booking roles
     - Send notifications to user
     - Mark as completed
  3. Admin can:
     - Monitor all bookings
     - Handle disputes
     - Process refunds
     - View analytics

PHASE 9: COMPLETION & REVIEW
───────────────────────────
  1. After trip completion, user can leave review
  2. Review is moderated
  3. Vendor receives feedback
  4. Review appears on package listing
```

### Booking State Machine

```
┌─────────┐
│ PENDING │  (User creates booking, payment not yet made)
└────┬────┘
     │
     ▼
┌──────────────┐
│ UNPAID (PS)  │  (Booking created, waiting for payment)
└────┬────────┘
     │
     ├─ Payment fails ─────────────────────┐
     │                                     │
     ▼                                     ▼
┌──────────────┐                    ┌──────────────┐
│ PAID (PS)    │                    │ FAILED (PS)  │
└────┬────────┘                    └──────────────┘
     │
     ├─ Vendor accepts ────┐
     │                     │
     ▼                     │
┌──────────────┐          │
│ CONFIRMED    │←─────────┘
└────┬────────┘
     │
     ├─ Vendor rejects ────┐
     │                     │
     ▼                     │
┌──────────────┐          │
│ CANCELLED    │←─────────┘
└─────────────┘
     │
     ├─ User cancels (within policy) ─┐
     │                                 │
     ▼                                 ▼
┌──────────────┐            ┌──────────────────┐
│ COMPLETED    │            │ REFUNDED (PS)    │
└──────────────┘            └──────────────────┘

PS = Payment Status (unpaid, partially_paid, paid, refunded)
```

### API Request/Response Examples

#### Create Booking

```json
POST /bookings
Authorization: Bearer <jwt_token>

Request Body:
{
  "package_id": "uuid",
  "number_of_participants": 2,
  "shared_phone": "+966123456789",
  "shared_email": "customer@example.com",
  "shared_additional_notes": "Prefer early morning flights"
}

Response (201):
{
  "id": "booking_uuid",
  "booking_number": "RAHLET-2026-00001",
  "package_id": "uuid",
  "user_id": "uuid",
  "number_of_participants": 2,
  "total_price": 5000.00,
  "currency": "SAR",
  "booking_status": "pending",
  "payment_status": "unpaid",
  "shared_phone": "+966123456789",
  "shared_email": "customer@example.com",
  "booked_at": "2026-02-08T10:30:00Z",
  "next_step": "Payment"
}
```

#### Update Shared Contact Info

```json
PUT /bookings/:id/contact-info
Authorization: Bearer <jwt_token>

Request Body:
{
  "shared_phone": "+966987654321",
  "shared_email": "newemail@example.com",
  "shared_additional_notes": "Updated notes"
}

Response (200):
{
  "success": true,
  "message": "Contact information updated",
  "shared_phone": "+966987654321",
  "shared_email": "newemail@example.com"
}
```

---

## Vendor Booking Roles Feature

### Overview

The Vendor Booking Roles feature allows vendors to assign tasks/responsibilities related to a booking to their team members or assign status tracking for different aspects of the booking (e.g., guide assignment, accommodation coordination, etc.).

### Data Model

```javascript
// Booking Role structure
{
  id: UUID,
  booking_id: UUID,                    // Reference to booking
  vendor_id: UUID,                     // The vendor managing this role
  role_name: String,                   // "Guide", "Coordinator", etc.
  role_description: String,            // Details of the role
  assigned_to_user_id: UUID          // Staff member assigned (nullable)
  assigned_to_name: String,           // Name if external assignment
  assigned_to_phone: String,          // Contact if external
  assigned_to_email: String,          // Contact email
  status: ENUM['pending', 'assigned', 'in_progress', 'completed'],
  internal_notes: String,              // Private notes for vendor
  completion_date: Timestamp,
  created_at: Timestamp,
  updated_at: Timestamp
}
```

### Feature Workflow

```
1. Booking Confirmed
   ↓
2. Vendor views booking in dashboard
   ↓
3. Vendor creates booking roles:
   - Click "Add Role" button
   - Select predefined role OR create custom role
   - Enter role details and description
   ↓
4. Assign role to staff member:
   - Select from vendor's staff list (if available)
   - OR manually enter name/phone/email
   ↓
5. Track role status:
   - Pending (created, not yet started)
   - Assigned (assigned to staff member)
   - In Progress (being executed)
   - Completed (done)
   ↓
6. Add internal notes for coordination
   ↓
7. Mark as completed when task is done
   ↓
8. User can see booking progress (optional - Phase 2)
```

### API Endpoints for Booking Roles

```javascript
// Get all roles for a booking (vendor view)
GET /bookings/:booking_id/roles
Authorization: Bearer <vendor_token>

Response:
[
  {
    id: "role_uuid",
    booking_id: "booking_uuid",
    role_name: "Flight Coordinator",
    role_description: "Handles flight bookings and confirmations",
    assigned_to_name: "Ahmed Al-Rashid",
    assigned_to_phone: "+966501234567",
    status: "in_progress",
    internal_notes: "Following up with airlines for seat selection",
    created_at: "2026-02-08T10:30:00Z"
  }
]

// Create new booking role
POST /bookings/:booking_id/roles
Authorization: Bearer <vendor_token>

Request Body:
{
  "role_name": "Hotel Coordinator",
  "role_description": "Manages accommodation and check-in",
  "assigned_to_user_id": "staff_uuid",  // Optional
  "assigned_to_name": "Fatima Al-Zahrani",
  "assigned_to_phone": "+966501234568",
  "assigned_to_email": "fatima@vendor.com",
  "internal_notes": "First-time coordinator, needs supervision"
}

Response (201):
{
  "id": "role_uuid",
  "booking_id": "booking_uuid",
  "role_name": "Hotel Coordinator",
  "status": "pending",
  "created_at": "2026-02-08T10:45:00Z"
}

// Update booking role status
PUT /bookings/:booking_id/roles/:role_id
Authorization: Bearer <vendor_token>

Request Body:
{
  "status": "in_progress",  // or "completed"
  "internal_notes": "Hotels confirmed, waiting for final room assignments"
}

Response (200):
{
  "success": true,
  "role_id": "role_uuid",
  "status": "in_progress",
  "updated_at": "2026-02-08T11:00:00Z"
}

// Delete booking role (if not completed)
DELETE /bookings/:booking_id/roles/:role_id
Authorization: Bearer <vendor_token>

Response (204): No content
```

### Predefined Role Templates

| Role Template                  | Default Description                              |
| ------------------------------ | ------------------------------------------------ |
| **Guide Assignment**           | Assign a qualified Umrah guide for the booking   |
| **Accommodation Coordinator**  | Manage hotel bookings and room assignments       |
| **Transportation Coordinator** | Arrange flights and ground transportation        |
| **Documentation Handler**      | Process visas and travel documents               |
| **Customer Service**           | Primary point of contact for customer            |
| **Payment Processor**          | Handle financial transactions and reconciliation |
| **Health & Safety Officer**    | Ensure all COVID/health protocols                |

### Implementation Example (Express.js)

```javascript
// Create booking role
router.post(
  "/bookings/:bookingId/roles",
  authenticateToken,
  authorize(["vendor"]),
  async (req, res) => {
    try {
      const { bookingId } = req.params;
      const vendorId = req.user.id;

      // Verify vendor owns this booking
      const booking = await Booking.findById(bookingId);
      if (booking.vendor_id !== vendorId) {
        return res.status(403).json({ error: "Unauthorized" });
      }

      // Create new role
      const newRole = new BookingRole({
        booking_id: bookingId,
        vendor_id: vendorId,
        role_name: req.body.role_name,
        role_description: req.body.role_description,
        assigned_to_user_id: req.body.assigned_to_user_id,
        assigned_to_name: req.body.assigned_to_name,
        assigned_to_phone: req.body.assigned_to_phone,
        assigned_to_email: req.body.assigned_to_email,
        internal_notes: req.body.internal_notes,
        status: "pending",
      });

      await newRole.save();

      // Audit log
      await AuditLog.create({
        admin_user_id: vendorId,
        action_type: "CREATE_BOOKING_ROLE",
        entity_type: "booking_role",
        entity_id: newRole.id,
        new_values: newRole,
      });

      res.status(201).json(newRole);
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  },
);

// Update booking role
router.put(
  "/bookings/:bookingId/roles/:roleId",
  authenticateToken,
  authorize(["vendor"]),
  async (req, res) => {
    try {
      const { bookingId, roleId } = req.params;
      const vendorId = req.user.id;

      const role = await BookingRole.findById(roleId);
      if (role.vendor_id !== vendorId) {
        return res.status(403).json({ error: "Unauthorized" });
      }

      const oldValues = { ...role };

      // Update fields
      if (req.body.status) role.status = req.body.status;
      if (req.body.internal_notes)
        role.internal_notes = req.body.internal_notes;
      if (req.body.assigned_to_user_id)
        role.assigned_to_user_id = req.body.assigned_to_user_id;

      if (role.status === "completed") {
        role.completion_date = new Date();
      }

      await role.save();

      // Send notification to assigned staff member
      if (role.assigned_to_email) {
        await sendNotification({
          email: role.assigned_to_email,
          subject: `Booking Role Updated: ${role.role_name}`,
          message: `Your role status has been updated to: ${role.status}`,
        });
      }

      res.json(role);
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  },
);
```

---

## File/Folder Structure

### Backend (Express.js)

```
backend/
├── src/
│   ├── config/
│   │   ├── database.js              # PostgreSQL connection & pool
│   │   ├── environment.js           # Env variables
│   │   ├── payment-gateway.js       # Payment integrations (Stripe, etc.)
│   │   └── email-service.js         # Email configuration
│   │
│   ├── models/
│   │   ├── User.js
│   │   ├── Vendor.js
│   │   ├── Package.js
│   │   ├── Booking.js
│   │   ├── BookingRole.js
│   │   ├── Payment.js
│   │   ├── Refund.js
│   │   ├── OTPVerification.js
│   │   ├── Review.js
│   │   ├── Notification.js
│   │   └── AuditLog.js
│   │
│   ├── routes/
│   │   ├── auth.routes.js           # /auth endpoints
│   │   ├── users.routes.js          # /users endpoints
│   │   ├── vendors.routes.js        # /vendors endpoints
│   │   ├── packages.routes.js       # /packages endpoints
│   │   ├── bookings.routes.js       # /bookings endpoints
│   │   ├── payments.routes.js       # /payments endpoints
│   │   ├── admin.routes.js          # /admin endpoints
│   │   ├── search.routes.js         # /search endpoints
│   │   └── notifications.routes.js  # /notifications endpoints
│   │
│   ├── controllers/
│   │   ├── auth.controller.js
│   │   ├── user.controller.js
│   │   ├── vendor.controller.js
│   │   ├── package.controller.js
│   │   ├── booking.controller.js
│   │   ├── booking-role.controller.js
│   │   ├── payment.controller.js
│   │   ├── admin.controller.js
│   │   ├── search.controller.js
│   │   └── notification.controller.js
│   │
│   ├── middleware/
│   │   ├── authenticate.js          # JWT verification
│   │   ├── authorize.js             # Role-based access
│   │   ├── validate-request.js      # Input validation
│   │   ├── error-handler.js         # Global error handling
│   │   ├── rate-limiter.js          # Rate limiting
│   │   └── audit-logger.js          # Audit logging
│   │
│   ├── services/
│   │   ├── auth.service.js          # Auth business logic
│   │   ├── user.service.js
│   │   ├── vendor.service.js
│   │   ├── package.service.js
│   │   ├── booking.service.js
│   │   ├── booking-role.service.js
│   │   ├── payment.service.js
│   │   ├── email.service.js         # Email sending
│   │   ├── sms.service.js           # SMS/OTP sending
│   │   ├── file-upload.service.js   # S3/Cloud storage
│   │   ├── notification.service.js
│   │   └── analytics.service.js
│   │
│   ├── utils/
│   │   ├── jwt.util.js              # JWT token generation
│   │   ├── password.util.js         # Hashing & verification
│   │   ├── validators.js            # Input validators
│   │   ├── formatters.js            # Data formatting
│   │   ├── constants.js             # App constants
│   │   └── logger.js                # Logging utility
│   │
│   ├── migrations/
│   │   ├── 001_create_users_table.js
│   │   ├── 002_create_vendors_table.js
│   │   ├── 003_create_packages_table.js
│   │   ├── 004_create_bookings_table.js
│   │   ├── 005_create_booking_roles_table.js
│   │   ├── 006_create_payments_table.js
│   │   └── ... (more migrations)
│   │
│   ├── seeders/
│   │   └── seed.js                  # Database seeding for dev
│   │
│   └── index.js                     # Main app entry point
│
├── tests/
│   ├── unit/
│   │   ├── auth.test.js
│   │   ├── booking.test.js
│   │   └── payment.test.js
│   ├── integration/
│   │   ├── booking.integration.test.js
│   │   └── payment.integration.test.js
│   └── e2e/
│       └── booking-flow.e2e.test.js
│
├── docker/
│   ├── Dockerfile
│   ├── docker-compose.yml
│   └── .dockerignore
│
├── .env.example              # Environment variables template
├── .eslintrc.json           # ESLint config
├── .gitignore
├── package.json
├── package-lock.json
└── README.md
```

### Frontend - Next.js (Website)

```
web/
├── app/                             # App Router (Next.js 13+)
│   ├── layout.tsx                   # Root layout
│   ├── page.tsx                     # Home page
│   ├── globals.css                  # Global styles
│   │
│   ├── auth/
│   │   ├── layout.tsx
│   │   ├── register/page.tsx
│   │   ├── login/page.tsx
│   │   ├── forgot-password/page.tsx
│   │   └── verify-email/page.tsx
│   │
│   ├── dashboard/
│   │   ├── layout.tsx
│   │   ├── page.tsx                 # Dashboard home
│   │   ├── bookings/
│   │   │   ├── page.tsx
│   │   │   ├── [id]/page.tsx
│   │   │   └── [id]/details.tsx
│   │   ├── profile/
│   │   │   ├── page.tsx
│   │   │   └── edit.tsx
│   │   ├── favorites/page.tsx
│   │   └── settings/page.tsx
│   │
│   ├── packages/
│   │   ├── page.tsx                 # Package listing/search
│   │   ├── [id]/page.tsx            # Package details
│   │   └── [id]/booking.tsx         # Booking flow
│   │
│   ├── vendors/
│   │   ├── page.tsx
│   │   └── [id]/page.tsx
│   │
│   ├── admin/
│   │   ├── layout.tsx
│   │   ├── page.tsx
│   │   ├── users/page.tsx
│   │   ├── vendors/page.tsx
│   │   ├── bookings/page.tsx
│   │   ├── payments/page.tsx
│   │   ├── analytics/page.tsx
│   │   └── audit-logs/page.tsx
│   │
│   └── vendor-dashboard/
│       ├── layout.tsx
│       ├── page.tsx
│       ├── packages/page.tsx
│       ├── bookings/
│       │   ├── page.tsx
│       │   ├── [id]/page.tsx
│       │   └── [id]/roles.tsx
│       ├── payments/page.tsx
│       ├── analytics/page.tsx
│       └── settings/page.tsx
│
├── components/
│   ├── common/
│   │   ├── Header.tsx
│   │   ├── Navigation.tsx
│   │   ├── Footer.tsx
│   │   ├── Sidebar.tsx
│   │   ├── Button.tsx
│   │   ├── Card.tsx
│   │   └── Modal.tsx
│   │
│   ├── auth/
│   │   ├── RegisterForm.tsx
│   │   ├── LoginForm.tsx
│   │   ├── OTPVerification.tsx
│   │   └── SocialLogin.tsx
│   │
│   ├── packages/
│   │   ├── PackageCard.tsx
│   │   ├── PackageFilter.tsx
│   │   ├── PackageGrid.tsx
│   │   ├── PackageDetails.tsx
│   │   └── PackageReviews.tsx
│   │
│   ├── booking/
│   │   ├── BookingForm.tsx
│   │   ├── ContactInfoForm.tsx
│   │   ├── BookingSummary.tsx
│   │   ├── PaymentForm.tsx
│   │   └── BookingConfirmation.tsx
│   │
│   ├── vendor/
│   │   ├── VendorCard.tsx
│   │   ├── VendorProfile.tsx
│   │   └── BookingRoleManager.tsx
│   │
│   ├── admin/
│   │   ├── UserManagement.tsx
│   │   ├── VendorApproval.tsx
│   │   ├── BookingMonitor.tsx
│   │   └── AnalyticsDashboard.tsx
│   │
│   └── shared/
│       ├── Pagination.tsx
│       ├── LoadingSpinner.tsx
│       ├── NotificationBell.tsx
│       ├── SearchBar.tsx
│       └── DatePicker.tsx
│
├── hooks/
│   ├── useAuth.ts                   # Authentication state
│   ├── useUser.ts                   # User data
│   ├── useBooking.ts                # Booking operations
│   ├── usePackages.ts               # Package data
│   ├── useFetch.ts                  # Data fetching
│   └── useLocalStorage.ts           # Local storage
│
├── services/
│   ├── api.ts                       # API client
│   ├── auth.service.ts
│   ├── booking.service.ts
│   ├── package.service.ts
│   ├── payment.service.ts
│   ├── vendor.service.ts
│   └── admin.service.ts
│
├── context/
│   ├── AuthContext.tsx
│   ├── UserContext.tsx
│   └── NotificationContext.tsx
│
├── types/
│   ├── user.ts
│   ├── booking.ts
│   ├── package.ts
│   ├── vendor.ts
│   ├── payment.ts
│   └── common.ts
│
├── utils/
│   ├── constants.ts
│   ├── validators.ts
│   ├── formatters.ts
│   ├── date.ts
│   └── local-storage.ts
│
├── styles/
│   ├── globals.css
│   ├── variables.css
│   └── components/
│
├── public/
│   ├── images/
│   ├── icons/
│   └── videos/
│
├── tests/
│   ├── unit/
│   ├── integration/
│   └── e2e/
│
├── .env.local.example
├── tsconfig.json
├── next.config.js
├── tailwind.config.js
├── .eslintrc.json
├── .gitignore
├── package.json
└── README.md
```

### Frontend - Flutter (Mobile App)

```
mobile/
├── lib/
│   ├── main.dart                    # App entry point
│   │
│   ├── config/
│   │   ├── constants.dart           # App constants
│   │   ├── app_config.dart
│   │   ├── routes.dart              # Route definitions
│   │   ├── theme.dart               # Theme & colors
│   │   └── storage.dart             # Local storage config
│   │
│   ├── models/
│   │   ├── user.dart
│   │   ├── vendor.dart
│   │   ├── package.dart
│   │   ├── booking.dart
│   │   ├── booking_role.dart
│   │   ├── payment.dart
│   │   └── notification.dart
│   │
│   ├── services/
│   │   ├── api_service.dart         # HTTP client
│   │   ├── auth_service.dart
│   │   ├── booking_service.dart
│   │   ├── package_service.dart
│   │   ├── payment_service.dart
│   │   ├── storage_service.dart
│   │   ├── notification_service.dart
│   │   ├── location_service.dart
│   │   └── analytics_service.dart
│   │
│   ├── providers/
│   │   ├── auth_provider.dart       # State management
│   │   ├── user_provider.dart
│   │   ├── booking_provider.dart
│   │   ├── package_provider.dart
│   │   └── notification_provider.dart
│   │
│   ├── screens/
│   │   ├── auth/
│   │   │   ├── splash_screen.dart
│   │   │   ├── register_screen.dart
│   │   │   ├── phone_verification_screen.dart
│   │   │   ├── otp_verification_screen.dart
│   │   │   ├── login_screen.dart
│   │   │   └── forgot_password_screen.dart
│   │   │
│   │   ├── home/
│   │   │   ├── home_screen.dart
│   │   │   ├── package_list_screen.dart
│   │   │   ├── search_screen.dart
│   │   │   ├── filter_screen.dart
│   │   │   └── package_detail_screen.dart
│   │   │
│   │   ├── booking/
│   │   │   ├── booking_screen.dart
│   │   │   ├── contact_info_screen.dart
│   │   │   ├── booking_summary_screen.dart
│   │   │   ├── payment_screen.dart
│   │   │   └── booking_confirmation_screen.dart
│   │   │
│   │   ├── dashboard/
│   │   │   ├── dashboard_screen.dart
│   │   │   ├── my_bookings_screen.dart
│   │   │   ├── booking_detail_screen.dart
│   │   │   ├── profile_screen.dart
│   │   │   ├── notifications_screen.dart
│   │   │   └── settings_screen.dart
│   │   │
│   │   └── vendor/
│   │       ├── vendor_dashboard_screen.dart
│   │       ├── vendor_bookings_screen.dart
│   │       ├── booking_roles_screen.dart
│   │       ├── vendor_packages_screen.dart
│   │       └── vendor_analytics_screen.dart
│   │
│   ├── widgets/
│   │   ├── common/
│   │   │   ├── app_bar.dart
│   │   │   ├── bottom_nav_bar.dart
│   │   │   ├── drawer.dart
│   │   │   ├── custom_button.dart
│   │   │   ├── custom_text_field.dart
│   │   │   ├── loading_widget.dart
│   │   │   ├── error_widget.dart
│   │   │   └── snackbar.dart
│   │   │
│   │   ├── package/
│   │   │   ├── package_card.dart
│   │   │   ├── package_filter_widget.dart
│   │   │   ├── review_widget.dart
│   │   │   └── rating_widget.dart
│   │   │
│   │   ├── booking/
│   │   │   ├── booking_card.dart
│   │   │   ├── contact_info_widget.dart
│   │   │   ├── booking_status_widget.dart
│   │   │   └── price_summary_widget.dart
│   │   │
│   │   └── vendor/
│   │       ├── booking_role_card.dart
│   │       ├── role_form_widget.dart
│   │       └── vendor_stats_widget.dart
│   │
│   └── utils/
│       ├── constants.dart
│       ├── validators.dart
│       ├── formatters.dart
│       ├── date_utils.dart
│       ├── secure_storage.dart     # Keychain/Keystore
│       └── logger.dart
│
├── test/
│   ├── unit/
│   ├── widget/
│   └── integration/
│
├── android/
│   └── app/
│       ├── src/
│       │   ├── debug/
│       │   ├── main/
│       │   │   ├── AndroidManifest.xml
│       │   │   └── kotlin/
│       │   └── profile/
│       └── build.gradle
│
├── ios/
│   └── Runner/
│       ├── Info.plist
│       ├── AppDelegate.swift
│       └── Runner.xcodeproj
│
├── assets/
│   ├── images/
│   ├── icons/
│   ├── fonts/
│   └── videos/
│
├── pubspec.yaml                    # Dependencies
├── pubspec.lock
├── analysis_options.yaml
├── .gitignore
└── README.md
```

---

## Third-Party Integrations

### Payment Gateway Integration

#### **Stripe Setup**

```javascript
// backend/src/config/payment-gateway.js
const stripe = require("stripe")(process.env.STRIPE_SECRET_KEY);

// Initiate payment
const createPaymentIntent = async (amount, currency, metadata) => {
  try {
    const paymentIntent = await stripe.paymentIntents.create({
      amount: Math.round(amount * 100), // Convert to cents
      currency: currency.toLowerCase(),
      metadata: metadata,
      automatic_payment_methods: { enabled: true },
    });
    return paymentIntent;
  } catch (error) {
    console.error("Payment intent error:", error);
    throw error;
  }
};

// Webhook handler for payment confirmation
app.post(
  "/api/payments/stripe-webhook",
  express.raw({ type: "application/json" }),
  async (req, res) => {
    const sig = req.headers["stripe-signature"];
    try {
      const event = stripe.webhooks.constructEvent(
        req.body,
        sig,
        process.env.STRIPE_WEBHOOK_SECRET,
      );

      switch (event.type) {
        case "payment_intent.succeeded":
          const paymentIntent = event.data.object;
          // Update booking payment status
          await Payment.update(
            { transaction_id: paymentIntent.id },
            { payment_status: "completed", paid_at: new Date() },
          );
          // Send confirmation to user
          break;

        case "payment_intent.payment_failed":
          // Handle failed payment
          break;
      }
      res.json({ received: true });
    } catch (error) {
      res.status(400).send(`Webhook Error: ${error.message}`);
    }
  },
);
```

### SMS/OTP Service

#### **Twilio Integration**

```javascript
// backend/src/services/sms.service.js
const twilio = require("twilio");

const client = twilio(
  process.env.TWILIO_ACCOUNT_SID,
  process.env.TWILIO_AUTH_TOKEN,
);

const sendOTP = async (phoneNumber, otp) => {
  try {
    const message = await client.messages.create({
      body: `Your Rahlet Umrah verification code is: ${otp}. Valid for 10 minutes.`,
      from: process.env.TWILIO_PHONE_NUMBER,
      to: phoneNumber,
    });
    console.log(`OTP sent to ${phoneNumber}. SID: ${message.sid}`);
    return message.sid;
  } catch (error) {
    console.error("SMS sending error:", error);
    throw error;
  }
};

const sendBookingNotification = async (phoneNumber, bookingNumber) => {
  try {
    const message = await client.messages.create({
      body: `Your Umrah booking ${bookingNumber} has been confirmed!`,
      from: process.env.TWILIO_PHONE_NUMBER,
      to: phoneNumber,
    });
    return message.sid;
  } catch (error) {
    console.error("SMS notification error:", error);
    throw error;
  }
};

module.exports = { sendOTP, sendBookingNotification };
```

### Email Service

#### **SendGrid Integration**

```javascript
// backend/src/services/email.service.js
const sgMail = require("@sendgrid/mail");
sgMail.setApiKey(process.env.SENDGRID_API_KEY);

const sendVerificationEmail = async (email, verificationLink) => {
  try {
    await sgMail.send({
      to: email,
      from: process.env.SENDGRID_FROM_EMAIL,
      subject: "Verify Your Rahlet Umrah Account",
      html: `
        <h2>Welcome to Rahlet Umrah!</h2>
        <p>Please verify your email address to complete registration:</p>
        <a href="${verificationLink}" style="background-color: #4CAF50; padding: 10px 20px; color: white; text-decoration: none; border-radius: 5px;">
          Verify Email
        </a>
        <p>Link expires in 24 hours</p>
      `,
    });
  } catch (error) {
    console.error("Email sending error:", error);
    throw error;
  }
};

const sendBookingConfirmation = async (email, booking, vendor) => {
  try {
    await sgMail.send({
      to: email,
      from: process.env.SENDGRID_FROM_EMAIL,
      subject: `Booking Confirmed - ${booking.booking_number}`,
      html: `
        <h2>Your Umrah Booking is Confirmed!</h2>
        <p><strong>Booking Reference:</strong> ${booking.booking_number}</p>
        <p><strong>Vendor:</strong> ${vendor.business_name}</p>
        <p><strong>Total Price:</strong> ${booking.total_price} ${booking.currency}</p>
        <p>The vendor will contact you at: ${booking.shared_phone}</p>
        <p>Track your booking status in your dashboard.</p>
      `,
    });
  } catch (error) {
    console.error("Email sending error:", error);
    throw error;
  }
};

module.exports = { sendVerificationEmail, sendBookingConfirmation };
```

### Push Notifications

#### **Firebase Cloud Messaging (FCM)**

```javascript
// backend/src/services/notification.service.js
const admin = require("firebase-admin");

admin.initializeApp({
  credential: admin.credential.cert(
    JSON.parse(process.env.FIREBASE_CREDENTIALS),
  ),
});

const sendPushNotification = async (deviceToken, title, body, data) => {
  try {
    const message = {
      notification: { title, body },
      data: data,
      token: deviceToken,
    };

    const response = await admin.messaging().send(message);
    console.log("Notification sent:", response);
    return response;
  } catch (error) {
    console.error("Push notification error:", error);
    throw error;
  }
};

const sendMulticastNotification = async (deviceTokens, title, body) => {
  try {
    const message = {
      notification: { title, body },
      tokens: deviceTokens,
    };

    const response = await admin.messaging().sendMulticast(message);
    console.log("Multicast sent:", response);
    return response;
  } catch (error) {
    console.error("Multicast error:", error);
    throw error;
  }
};

module.exports = { sendPushNotification, sendMulticastNotification };
```

#### **Flutter FCM Implementation**

```dart
// lib/services/notification_service.dart
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

  Future<void> initializeNotifications() async {
    // Request permissions
    await _firebaseMessaging.requestPermission();

    // Get FCM token
    final token = await _firebaseMessaging.getToken();
    print('FCM Token: $token');
    // Send token to backend

    // Handle foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('Got a message whilst in the foreground!');
      _showLocalNotification(
        message.notification?.title ?? 'Notification',
        message.notification?.body ?? '',
        message.data
      );
    });

    // Handle background messages
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  Future<void> _showLocalNotification(String title, String body, Map<String, dynamic> data) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'rahlet_umrah_channel',
      'Rahlet Umrah Notifications',
      importance: Importance.max,
      priority: Priority.high,
    );

    const NotificationDetails platformChannelSpecifics =
        NotificationDetails(android: androidPlatformChannelSpecifics);

    await _localNotificationsPlugin.show(0, title, body, platformChannelSpecifics);
  }
}

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print('Handling a background message: ${message.messageId}');
}
```

### File Upload Service (AWS S3)

```javascript
// backend/src/services/file-upload.service.js
const AWS = require("aws-sdk");

const s3 = new AWS.S3({
  accessKeyId: process.env.AWS_ACCESS_KEY,
  secretAccessKey: process.env.AWS_SECRET_KEY,
  region: process.env.AWS_REGION,
});

const uploadToS3 = async (file, folder) => {
  const timestamp = Date.now();
  const filename = `${folder}/${timestamp}-${file.originalname}`;

  const params = {
    Bucket: process.env.AWS_S3_BUCKET,
    Key: filename,
    Body: file.buffer,
    ContentType: file.mimetype,
    ACL: "public-read",
  };

  try {
    const result = await s3.upload(params).promise();
    return result.Location;
  } catch (error) {
    console.error("S3 upload error:", error);
    throw error;
  }
};

const deleteFromS3 = async (fileUrl) => {
  const key = fileUrl.split("/").slice(-1)[0];

  const params = {
    Bucket: process.env.AWS_S3_BUCKET,
    Key: key,
  };

  try {
    await s3.deleteObject(params).promise();
  } catch (error) {
    console.error("S3 delete error:", error);
    throw error;
  }
};

module.exports = { uploadToS3, deleteFromS3 };
```

---

## Deployment Architecture

### Production Environment

```
┌─────────────────────────────────────────────────────────────┐
│                    CDN (CloudFront)                         │
│  (Serves static assets, cached pages)                       │
└─────────────────────────────────────────────────────────────┘
                           │
        ┌──────────────────┼──────────────────┐
        ▼                  ▼                   ▼
┌──────────────┐   ┌──────────────┐   ┌──────────────┐
│ Next.js on   │   │ Flutter App  │   │ Admin/Vendor │
│ Vercel       │   │ (App Stores) │   │ (Next.js)    │
└──────────────┘   └──────────────┘   └──────────────┘
                           │
        ┌──────────────────┼──────────────────┐
        │                  ▼                  │
        │         ┌─────────────────┐        │
        │         │  API Gateway    │        │
        │         │  (Rate limiting)│        │
        │         └────────┬────────┘        │
        │                  │                 │
        ▼                  ▼                 ▼
    ┌─────────┐    ┌──────────────────────────────────┐
    │   LB    │    │  Express.js Cluster (ECS/EKS)    │
    │(Layer 7)│    │  ├─ API Instance 1               │
    └────┬────┘    │  ├─ API Instance 2               │
         │         │  └─ API Instance 3 (Auto-scale) │
         │         └──────────────────────────────────┘
         │                    │
         └────────┬───────────┘
                  ▼
        ┌─────────────────────┐
        │  PostgreSQL RDS     │
        │  (Primary + Replica)│
        │  - Multi-AZ         │
        │  - Automated backup │
        └─────────────────────┘
                  │
        ┌─────────┴──────────┬────────────────┐
        ▼                    ▼                ▼
    ┌────────┐          ┌────────┐      ┌─────────────┐
    │ Redis  │          │   S3   │      │ Elasticache│
    │ Cache  │          │ Storage│      │  (Sessions)│
    └────────┘          └────────┘      └─────────────┘
```

### Deployment Process with CI/CD

#### **GitHub Actions Workflow**

```yaml
# .github/workflows/deploy.yml
name: Deploy to Production

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2

      - name: Setup Node.js
        uses: actions/setup-node@v2
        with:
          node-version: "18"

      - name: Install dependencies
        run: npm install

      - name: Run unit tests
        run: npm run test:unit

      - name: Run integration tests
        run: npm run test:integration

      - name: Run linting
        run: npm run lint

  build:
    needs: test
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2

      - name: Build Docker image
        run: |
          docker build -t rahlet-umrah-api:${{ github.sha }} .
          docker tag rahlet-umrah-api:${{ github.sha }} rahlet-umrah-api:latest

      - name: Push to ECR
        env:
          AWS_ACCESS_KEY_ID: ${{ secrets.AWS_ACCESS_KEY_ID }}
          AWS_SECRET_ACCESS_KEY: ${{ secrets.AWS_SECRET_ACCESS_KEY }}
        run: |
          aws ecr get-login-password | docker login --username AWS --password-stdin $ECR_REGISTRY
          docker push rahlet-umrah-api:${{ github.sha }}

  deploy:
    needs: build
    runs-on: ubuntu-latest
    steps:
      - name: Deploy to ECS
        env:
          AWS_ACCESS_KEY_ID: ${{ secrets.AWS_ACCESS_KEY_ID }}
          AWS_SECRET_ACCESS_KEY: ${{ secrets.AWS_SECRET_ACCESS_KEY }}
        run: |
          aws ecs update-service \
            --cluster production \
            --service rahlet-umrah-api \
            --force-new-deployment
```

### Docker Configuration

```dockerfile
# backend/Dockerfile
FROM node:18-alpine

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm ci --only=production

# Copy source code
COPY src ./src

# Expose port
EXPOSE 3000

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=40s --retries=3 \
  CMD node healthcheck.js

# Start application
CMD ["node", "src/index.js"]
```

```yaml
# docker-compose.yml
version: "3.8"

services:
  api:
    build: ./backend
    ports:
      - "3000:3000"
    environment:
      DATABASE_URL: postgresql://user:password@postgres:5432/rahletumrah
      JWT_SECRET: ${JWT_SECRET}
      STRIPE_SECRET_KEY: ${STRIPE_SECRET_KEY}
    depends_on:
      - postgres
      - redis
    networks:
      - rahlet-network
    restart: unless-stopped

  postgres:
    image: postgres:15-alpine
    environment:
      POSTGRES_USER: rahlet_user
      POSTGRES_PASSWORD: ${DB_PASSWORD}
      POSTGRES_DB: rahletumrah
    volumes:
      - postgres_data:/var/lib/postgresql/data
    networks:
      - rahlet-network
    restart: unless-stopped

  redis:
    image: redis:7-alpine
    networks:
      - rahlet-network
    restart: unless-stopped

volumes:
  postgres_data:

networks:
  rahlet-network:
    driver: bridge
```

---

## Security Measures

### 1. Authentication & Authorization

| Measure              | Implementation                                                         |
| -------------------- | ---------------------------------------------------------------------- |
| **JWT Tokens**       | HS256 algorithm, 1-hour expiration, refresh tokens with 7-day rotation |
| **OTP Verification** | 6-digit code, 10-minute expiration, max 3 attempts                     |
| **HTTPS/TLS**        | All API communications encrypted with TLS 1.3                          |
| **CORS**             | Whitelist trusted domains only                                         |
| **Password Hashing** | bcrypt with salt rounds = 12                                           |

```javascript
// Password hashing implementation
const bcrypt = require("bcrypt");

const hashPassword = async (password) => {
  const salt = await bcrypt.genSalt(12);
  return await bcrypt.hash(password, salt);
};

const verifyPassword = async (password, hash) => {
  return await bcrypt.compare(password, hash);
};
```

### 2. Data Protection

| Measure                   | Details                                                           |
| ------------------------- | ----------------------------------------------------------------- |
| **Encryption at Rest**    | AES-256 for sensitive PII                                         |
| **Encryption in Transit** | TLS 1.3 for all connections                                       |
| **Database Security**     | Row-level security policies, encrypted columns for sensitive data |
| **PII Handling**          | Minimal collection, hashed phone numbers for matching             |
| **Secure Headers**        | X-Frame-Options, X-Content-Type-Options, CSP                      |

### 3. Payment Security

| Measure                  | Implementation                                            |
| ------------------------ | --------------------------------------------------------- |
| **PCI DSS Compliance**   | Use tokenized payments (Stripe), never store card details |
| **Payment Verification** | Webhook signature validation                              |
| **SSL/TLS**              | All payment endpoints over HTTPS                          |
| **Rate Limiting**        | Max 5 payment attempts per booking in 1 hour              |

### 4. API Security

| Measure                      | Implementation                                      |
| ---------------------------- | --------------------------------------------------- |
| **Rate Limiting**            | 100 requests per minute per IP for public endpoints |
| **Input Validation**         | Joi/Yup schemas for all inputs                      |
| **SQL Injection Prevention** | Parameterized queries, ORM usage                    |
| **CSRF Protection**          | CSRF tokens for state-changing operations           |

---

## Performance Optimization

### 1. Database Optimization

- **Indexing Strategy:** Create indexes on frequently queried columns (phone, email, user_id, booking_status, vendor_id, departure_date)
- **Query Optimization:** Use EXPLAIN ANALYZE for complex queries
- **Connection Pooling:** Maintain max 20 connections with 30-second idle timeout
- **Replication:** Primary-replica setup for read-heavy operations

### 2. Caching Strategy

- **Redis Caching:** Cache package listings for 5 minutes, user profiles for 10 minutes
- **Cache Invalidation:** Clear related caches on data updates
- **Distributed Caching:** Use Redis for session management and rate limiting
- **CDN Caching:** Cache static assets with 30-day expiration

### 3. API Response Optimization

- **Pagination:** Limit 20 items per page by default
- **Field Projection:** Allow clients to select specific fields
- **Response Compression:** Enable gzip compression for all responses
- **Lazy Loading:** Load related data only when requested

### 4. Frontend Performance

- **Code Splitting:** Automatic splitting in Next.js
- **Image Optimization:** Use Next.js Image component with lazy loading
- **Lazy Components:** Load components on demand
- **Service Workers:** Cache assets for offline access (Flutter)

### 5. Monitoring & Analytics

- **APM Tools:** Use New Relic or DataDog for performance monitoring
- **Custom Metrics:** Track API response times, database query times
- **Real User Monitoring:** Collect Web Vitals data
- **Error Tracking:** Use Sentry for error monitoring

---

## Environment Variables

```bash
# .env.example

# Database
DATABASE_URL=postgresql://user:password@localhost:5432/rahletumrah
DB_USER=rahlet_user
DB_PASSWORD=secure_password
DB_HOST=localhost
DB_PORT=5432
DB_NAME=rahletumrah

# JWT
JWT_SECRET=your-secret-jwt-key-change-in-production
JWT_EXPIRY=1h
REFRESH_TOKEN_SECRET=your-secret-refresh-token-key
REFRESH_TOKEN_EXPIRY=7d

# Payment Gateway
STRIPE_SECRET_KEY=sk_test_...
STRIPE_PUBLISHABLE_KEY=pk_test_...
STRIPE_WEBHOOK_SECRET=whsec_...

# Email Service
SENDGRID_API_KEY=SG.xxx
SENDGRID_FROM_EMAIL=noreply@rahletumrah.com

# SMS Service
TWILIO_ACCOUNT_SID=ACxxx
TWILIO_AUTH_TOKEN=xxx
TWILIO_PHONE_NUMBER=+1234567890

# Firebase/Push Notifications
FIREBASE_CREDENTIALS='{...}'
FIREBASE_PROJECT_ID=rahlet-umrah

# AWS/File Storage
AWS_ACCESS_KEY_ID=AKIAIOSFODNN7EXAMPLE
AWS_SECRET_ACCESS_KEY=wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY
AWS_REGION=us-east-1
AWS_S3_BUCKET=rahlet-umrah-files

# Redis
REDIS_HOST=localhost
REDIS_PORT=6379
REDIS_PASSWORD=

# Node Environment
NODE_ENV=production
PORT=3000

# Logging
LOG_LEVEL=info
SENTRY_DSN=https://xxx@sentry.io/xxx

# Third Party
GOOGLE_OAUTH_CLIENT_ID=xxx
GOOGLE_OAUTH_CLIENT_SECRET=xxx
APPLE_OAUTH_CLIENT_ID=xxx
APPLE_OAUTH_CLIENT_SECRET=xxx
```

---

## Conclusion

This comprehensive technical plan provides a complete roadmap for developing the Rahlet Umrah platform using Flutter (mobile), Next.js (website), Express.js (backend), and PostgreSQL. The architecture is designed to be scalable, secure, and maintainable while meeting all specified business requirements.

**Key Deliverables:**

- Clear tech stack rationale with justification
- Comprehensive database schema supporting core features
- RESTful API design with detailed endpoints
- Robust authentication and authorization
- Complete booking workflow with vendor roles management
- Third-party integration guidelines
- Production-ready deployment architecture
- Security best practices and compliance measures
- Performance optimization strategies

The phased approach allows for MVP delivery with core functionality, followed by enhancements and optimization in subsequent phases.

---

**Document prepared on:** February 8, 2026  
**For:** Rahlet Umrah Development Team  
**Status:** Ready for Implementation
