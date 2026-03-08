# RAHLET UMRAH - UI/UX DESIGN PLAN

**Document Version:** 1.0  
**Last Updated:** February 9, 2026  
**Project Name:** Rahlet Umrah - Digital Marketplace for Hajj & Umrah Services

---

## Table of Contents

1. [Design Philosophy & Principles](#design-philosophy--principles)
2. [User Personas & Journey Maps](#user-personas--journey-maps)
3. [Information Architecture](#information-architecture)
4. [Mobile App UI/UX Design](#mobile-app-uiux-design)
5. [Website UI/UX Design](#website-uiux-design)
6. [Vendor Dashboard UI/UX Design](#vendor-dashboard-uiux-design)
7. [Admin Dashboard UI/UX Design](#admin-dashboard-uiux-design)
8. [Data Entry Workflows](#data-entry-workflows)
9. [Permission & Access Control UX](#permission--access-control-ux)
10. [Accessibility & Inclusive Design](#accessibility--inclusive-design)
11. [Visual Design System](#visual-design-system)
12. [Interactive Prototypes & Wireframes](#interactive-prototypes--wireframes)

---

## Design Philosophy & Principles

### Core Design Values

#### 1. **Simplicity First**

- Minimize cognitive load for users planning sacred journeys
- Clear, uncluttered interfaces with single-purpose screens
- Progressive disclosure - show information when needed
- Remove unnecessary steps from booking flow

#### 2. **Cultural Sensitivity**

- Right-to-left (RTL) language support for Arabic
- Islamic design patterns and color psychology
- Respectful imagery of holy sites
- Prayer time integration and Qibla direction

#### 3. **Trust & Transparency**

- Clear pricing breakdown with no hidden fees
- Vendor verification badges prominently displayed
- Real-time booking status updates
- Secure payment indicators

#### 4. **Accessibility for All**

- Support for users of all age groups (18-70+)
- High contrast for outdoor use
- Large touch targets (minimum 44x44pt)
- Screen reader compatibility
- Offline functionality for limited connectivity

#### 5. **Performance & Speed**

- Fast load times (<3 seconds)
- Optimistic UI updates
- Skeleton screens during loading
- Lazy loading for images

### Design Considerations

#### Race Condition Handling in UI/UX

**Problem:** Multiple users booking the same package simultaneously or vendors updating availability during user checkout.

**UX Solutions:**

1. **Real-Time Availability Indicators**
   - Show live seat availability counters
   - Update availability every 5 seconds
   - Visual indicators: "5 seats left" → "Limited availability" → "Last seat!"
   - Countdown timer during checkout (10 minutes to complete)

2. **Optimistic UI with Rollback**
   - Show booking as "Processing" immediately
   - If race condition detected, show friendly error:
     - "This package just became fully booked"
     - Offer similar alternatives instantly
     - "Reserve your spot on the next available date"

3. **Session Locking**
   - Reserve selected package for 10 minutes during checkout
   - Show countdown timer: "Your reservation expires in 8:45"
   - Option to extend time once (+5 minutes)

4. **Queue System for High Demand**
   - During peak seasons (Ramadan), implement virtual queue
   - Show position: "You're #12 in line. Estimated wait: 3 minutes"
   - Send notification when it's user's turn

5. **Visual Feedback States**
   ```
   Normal → Loading → Success → Error
     ↓         ↓         ↓        ↓
   [Book]  [●●●]    [✓ Done]  [⚠ Try Again]
   ```

#### Permission Denied UX Patterns

**Problem:** Users attempting actions without proper permissions (RPC permission denied).

**UX Solutions:**

1. **Proactive Permission Indicators**
   - Disable buttons for unauthorized actions
   - Show tooltips explaining why: "Available after phone verification"
   - Use visual hierarchy: grayed out + lock icon

2. **Contextual Permission Requests**

   ```
   User tries to book → Not logged in

   ✗ Show error: "Permission Denied"
   ✓ Show: "Sign in to book this package" + [Sign In Button]
   ```

3. **Progressive Disclosure**
   - Registration: Only name + phone required
   - Booking: Request additional info when needed
   - Payment: Request payment details at checkout only

4. **Clear Error Messages**

   ```
   ✗ "RPC Permission Denied"
   ✓ "Please verify your phone number to continue booking"

   ✗ "Error 403"
   ✓ "Only verified vendors can create packages. Complete your verification to unlock this feature."
   ```

5. **Permission Recovery Flow**
   ```
   User Action → Permission Check → Denied
                                      ↓
                            [Modal: Explain + Action]
                                      ↓
                            Guide to resolve (e.g., verify OTP)
                                      ↓
                            Resume original action
   ```

---

## User Personas & Journey Maps

### Persona 1: Customer/Pilgrim - Ahmed (35 years old)

**Background:**

- First-time Umrah pilgrim
- Moderate tech literacy
- Wants reliable, trusted service
- Budget-conscious but values quality

**Goals:**

- Find affordable Umrah package
- Compare multiple options
- Book and pay securely
- Receive clear confirmation

**Pain Points:**

- Overwhelmed by too many choices
- Unclear pricing and inclusions
- Complicated booking forms
- Worried about scams

**Journey Map:**

```
DISCOVER → COMPARE → DECIDE → BOOK → PAY → PREPARE → TRAVEL → REVIEW

1. DISCOVER (Home/Search)
   Emotion: Curious → Hopeful
   Actions: Browse packages, filter by price/date
   Needs: Clear categories, trust signals

2. COMPARE (Package Details)
   Emotion: Analytical → Cautious
   Actions: Compare 3 packages side-by-side
   Needs: Clear feature comparison, reviews

3. DECIDE (Package Selection)
   Emotion: Confident → Excited
   Actions: Select package, check availability
   Needs: Real-time availability, clear CTA

4. BOOK (Data Entry)
   Emotion: Focused → Anxious
   Actions: Enter traveler details
   Needs: Auto-fill, validation, progress indicator

5. PAY (Payment)
   Emotion: Cautious → Relieved
   Actions: Enter payment details
   Needs: Security badges, multiple payment options

6. PREPARE (Pre-Travel)
   Emotion: Excited → Prepared
   Actions: Check booking status, contact vendor
   Needs: Clear timeline, checklists

7. TRAVEL (During Trip)
   Emotion: Spiritual → Grateful
   Actions: Access booking details, contact support
   Needs: Offline access, emergency contacts

8. REVIEW (Post-Travel)
   Emotion: Reflective → Helpful
   Actions: Rate vendor, write review
   Needs: Easy review form, photo upload
```

### Persona 2: Vendor - Fatima (42 years old)

**Background:**

- Owner of licensed Umrah service company
- 10 years experience
- Managing 5 employees
- Needs efficient tools to manage bookings

**Goals:**

- Showcase packages attractively
- Manage bookings efficiently
- Track payments and communicate with customers
- Minimize administrative work

**Pain Points:**

- Manual booking management
- Payment tracking complexity
- Customer communication scattered
- Difficult to update multiple packages

**Journey Map:**

```
ONBOARD → CREATE → MANAGE → FULFILL → ANALYZE

1. ONBOARD (Registration)
   Emotion: Hopeful → Determined
   Actions: Register company, upload documents
   Needs: Clear requirements, status updates

2. CREATE (Package Setup)
   Emotion: Creative → Productive
   Actions: Create packages, set pricing
   Needs: Templates, bulk actions, preview

3. MANAGE (Daily Operations)
   Emotion: Busy → Organized
   Actions: Review bookings, update availability
   Needs: Dashboard overview, notifications

4. FULFILL (Service Delivery)
   Emotion: Responsible → Satisfied
   Actions: Update booking workflow, communicate
   Needs: Clear workflow steps, customer contact

5. ANALYZE (Performance)
   Emotion: Curious → Strategic
   Actions: View reports, identify trends
   Needs: Visual charts, exportable data
```

---

## Information Architecture

### Mobile App Sitemap

```
Rahlet Umrah Mobile App
│
├── 🔐 Authentication
│   ├── Welcome Screen
│   ├── Register (Name + Phone)
│   ├── OTP Verification
│   └── Login (Phone + OTP)
│
├── 🏠 Home
│   ├── Search Bar
│   ├── Featured Packages
│   ├── Active Offers
│   ├── Popular Packages
│   └── Quick Filters
│
├── 🔍 Search & Browse
│   ├── Package Listing
│   ├── Filters & Sort
│   ├── Map View
│   └── Saved Searches
│
├── 📦 Package Details
│   ├── Gallery
│   ├── Overview
│   ├── Itinerary
│   ├── Inclusions
│   ├── Pricing
│   ├── Reviews
│   ├── Vendor Info
│   └── Book Now CTA
│
├── 🏢 Vendors
│   ├── Vendor List
│   ├── Vendor Profile
│   └── Vendor Reviews
│
├── 🛒 Booking Flow
│   ├── Step 1: Select Package
│   ├── Step 2: Traveler Details
│   ├── Step 3: Contact Info
│   ├── Step 4: Review Summary
│   └── Step 5: Payment
│
├── 💳 Payment
│   ├── Payment Method Selection
│   ├── Payment Details
│   ├── Processing
│   └── Confirmation
│
├── 📱 My Bookings
│   ├── Upcoming Trips
│   ├── Booking Details
│   ├── Booking Timeline
│   ├── Contact Vendor
│   └── Past Bookings
│
├── ⭐ Favorites
│   ├── Saved Packages
│   └── Saved Vendors
│
├── 🔔 Notifications
│   ├── Booking Updates
│   ├── Payment Alerts
│   ├── Offers
│   └── Reminders
│
├── 👤 Profile
│   ├── Personal Info
│   ├── Settings
│   ├── Payment Methods
│   ├── Language & Currency
│   └── Support
│
└── ℹ️ More
    ├── About Us
    ├── Help Center
    ├── FAQs
    ├── Contact Support
    └── Terms & Privacy
```

### Vendor Dashboard Sitemap

```
Vendor Dashboard
│
├── 📊 Dashboard Home
│   ├── Overview Stats
│   ├── Recent Bookings
│   ├── Revenue Summary
│   └── Quick Actions
│
├── 📦 Packages
│   ├── All Packages
│   ├── Create Package
│   ├── Edit Package
│   ├── Package Templates
│   └── Bulk Actions
│
├── 📋 Bookings
│   ├── All Bookings
│   ├── Pending Requests
│   ├── Confirmed Bookings
│   ├── Booking Details
│   ├── Booking Workflow
│   └── Booking Roles Management
│
├── 💰 Payments
│   ├── Payment Overview
│   ├── Transaction History
│   ├── Payment Tracking
│   └── Financial Reports
│
├── 👥 Customers
│   ├── Customer List
│   ├── Customer Details
│   └── Communication History
│
├── 📈 Analytics
│   ├── Booking Trends
│   ├── Revenue Reports
│   ├── Package Performance
│   └── Customer Insights
│
├── 🏢 Company Profile
│   ├── Business Information
│   ├── Documents
│   ├── Bank Details
│   └── Verification Status
│
├── ⚙️ Settings
│   ├── Account Settings
│   ├── Notification Preferences
│   └── Team Management
│
└── ❓ Support
    ├── Help Center
    └── Contact Admin
```

---

## Mobile App UI/UX Design

### 1. Authentication Flow

#### Welcome Screen

```
┌─────────────────────────────────┐
│         [App Logo]              │
│                                 │
│     Rahlet Umrah               │
│  Your Trusted Umrah Partner     │
│                                 │
│         [Illustration]          │
│     (Holy Kaaba Image)          │
│                                 │
│   [Continue with Phone Number]  │
│                                 │
│   Already have an account?      │
│         [Sign In]               │
│                                 │
│   By continuing, you agree to   │
│   Terms & Privacy Policy        │
└─────────────────────────────────┘
```

#### Registration - Step 1: Phone Number

```
┌─────────────────────────────────┐
│  [←]  Register                  │
│                                 │
│  Step 1 of 2                    │
│  [●━━━━━━━━━━━] 50%            │
│                                 │
│  Enter your phone number        │
│                                 │
│  ┌─────────────────────────┐   │
│  │  +02 │              │   │
│  └─────────────────────────┘   │
│  │   5XX XXX XXXX           │   │
│  └─────────────────────────┘   │
│                                 │
│  We'll send you a verification  │
│  code via SMS                   │
│                                 │
│      [Continue]                 │
│                                 │
└─────────────────────────────────┘
```

**UX Considerations:**

- Auto-detect country code from device
- Format phone number as user types
- Clear error messages below input
- Disable "Continue" until valid phone entered
- Show keyboard automatically

#### Registration - Step 2: OTP Verification

```
┌─────────────────────────────────┐
│  [←]  Verify Phone              │
│                                 │
│  Step 2 of 2                    │
│  [●●━━━━━━━━━━] 100%           │
│                                 │
│  Enter the code sent to         │
│  +966 5XX XXX XXXX [Edit]       │
│                                 │
│  ┌───┐ ┌───┐ ┌───┐ ┌───┐      │
│  │ 1 │ │ 2 │ │ 3 │ │ 4 │      │
│  └───┘ └───┘ └───┘ └───┘      │
│  ┌───┐ ┌───┐                   │
│  │ 5 │ │ 6 │                   │
│  └───┘ └───┘                   │
│                                 │
│  Resend code in 00:45           │
│  [Resend Code]                  │
│                                 │
│      [Verify]                   │
│                                 │
└─────────────────────────────────┘
```

**UX Considerations:**

- Auto-focus first digit
- Auto-advance to next digit
- Auto-submit when 6 digits entered
- Clear countdown timer
- Disable resend button until timer expires
- Option to edit phone number

#### Registration - Step 3: Name Entry

```
┌─────────────────────────────────┐
│  [←]  Complete Registration     │
│                                 │
│  What should we call you?       │
│                                 │
│  Full Name                      │
│  ┌─────────────────────────┐    │
│  │ Ahmed Al-Rashid         │    │
│  └─────────────────────────┘    │
│                                 │
│  This will appear on your       │
│  booking confirmations          │
│                                 │
│                                 │
│                                 │
│      [Complete Setup]           │
│                                 │
└─────────────────────────────────┘
```

**UX Considerations:**

- Single name field (easier for Arabic names)
- Keyboard type: text with auto-capitalization
- Character limit: 100
- Real-time validation
- Option to skip and complete later

### 2. Home Screen

```
┌─────────────────────────────────┐
│ [≡] Rahlet Umrah    [🔔] [👤]   │
├─────────────────────────────────┤
│                                 │
│  ┌─────────────────────────┐    │
│  │ 🔍 Search packages...   │    │
│  └─────────────────────────┘    │
│                                 │
│  Featured Packages              │
│  ────────────────────           │
│                                 │
│  ┌──────────────────────────┐   │
│  │ [Package Image]          │   │
│  │ 10-Day Premium Umrah     │   │
│  │ ⭐ 4.8 (127 reviews)     │   │
│  │ SAR 5,999 per person     │   │
│  │ Next: Dec 15, 2026       │   │
│  └──────────────────────────┘   │
│  ← ────────────────────── →     │
│                                 │
│  Active Offers 🎁               │
│  ────────────────────           │
│  ┌──────────────────────────┐   │
│  │ 🎯 Early Bird Discount   │   │
│  │    Save up to 15%        │   │
│  └──────────────────────────┘   │
│                                 │
│  Popular Packages               │
│  ────────────────────           │
│  [Package Card 1]               │
│  [Package Card 2]               │
│  [Package Card 3]               │
│                                 │
└─────────────────────────────────┘
```

**UX Considerations:**

- Persistent search bar at top
- Horizontal scrollable featured carousel
- Pull-to-refresh functionality
- Skeleton screens during load
- Quick filter chips below search
- Bottom navigation bar

### 3. Package Listing with Filters

```
┌─────────────────────────────────┐
│ [←] Search Results      [⚙️]    │
├─────────────────────────────────┤
│                                 │
│  32 packages found              │
│                                 │
│  [All] [Umrah] [Hajj]          │
│                                 │
│  Sort by: [Price ▼]            │
│                                 │
│  ┌──────────────────────────┐  │
│  │ [Image] 7-Day Economy    │  │
│  │ Al-Noor Travel           │  │
│  │ ⭐ 4.5 • ✓ Verified     │  │
│  │ SAR 3,499/person         │  │
│  │ • Hotel 3★ • Meals ✓    │  │
│  │ Next: Jan 10             │  │
│  │ [❤] 12 seats left        │  │
│  └──────────────────────────┘  │
│                                 │
│  ┌──────────────────────────┐  │
│  │ [Image] 10-Day Premium   │  │
│  │ Rahma Services           │  │
│  │ ⭐ 4.9 • ✓ Verified     │  │
│  │ SAR 5,999/person         │  │
│  │ • Hotel 5★ • Meals ✓    │  │
│  │ Next: Dec 15             │  │
│  │ [❤] Last 3 seats!        │  │
│  └──────────────────────────┘  │
│                                 │
└─────────────────────────────────┘
```

**Filter Panel (Slide from right):**

```
┌─────────────────────────────────┐
│  Filters              [✕]       │
├─────────────────────────────────┤
│                                 │
│  Price Range                    │
│  [━━●━━━━━━] SAR 3K - 10K      │
│                                 │
│  Package Type                   │
│  ☑ Umrah  ☑ Hajj               │
│  ☐ Extended Umrah              │
│                                 │
│  Departure Date                 │
│  [Dec 2026 ▼]                  │
│                                 │
│  Accommodation                  │
│  ☐ Basic  ☐ Standard           │
│  ☑ Premium  ☑ Luxury           │
│                                 │
│  Hotel Rating                   │
│  ☐ 3★  ☑ 4★  ☑ 5★           │
│                                 │
│  Services Included              │
│  ☑ Meals  ☑ Transportation     │
│  ☐ Visa  ☐ Guide               │
│                                 │
│  [Clear All]  [Apply Filters]  │
│                                 │
└─────────────────────────────────┘
```

**UX Considerations:**

- Live results count updates as filters applied
- Save filter preferences
- Quick filter chips for common options
- Clear visual hierarchy
- Infinite scroll or pagination
- Sticky header with search

### 4. Package Details Screen

```
┌─────────────────────────────────┐
│ [←]                [❤] [⋮]     │
├─────────────────────────────────┤
│  [Full-width Image Gallery]     │
│  ← ────●───── → 3/8            │
├─────────────────────────────────┤
│  10-Day Premium Umrah Package   │
│  Al-Noor Travel Company         │
│  ⭐ 4.8 (127 reviews) ✓        │
│                                 │
│  SAR 5,999 per person           │
│  [View Price Breakdown]         │
│                                 │
│  ┌───┐ ┌───┐ ┌───┐            │
│  │📅│ │🏨│ │✈️│            │
│  │10 │ │5★│ │Inc│            │
│  │Day│ │Hot│ │Fli│            │
│  └───┘ └───┘ └───┘            │
│                                 │
│  [Overview] [Itinerary] [Hotels]│
│  [Reviews] [Vendor]             │
│                                 │
│  📅 Next Departure: Dec 15     │
│  🟢 12 seats available          │
│                                 │
│  Package Highlights             │
│  • Direct flights from Jeddah  │
│  • 5-star hotel near Haram     │
│  • All meals included          │
│  • Professional Umrah guide    │
│  • Visa processing included    │
│                                 │
│  [Read More ▼]                 │
│                                 │
└─────────────────────────────────┘
│  [Book Now - SAR 5,999]        │
└─────────────────────────────────┘
```

**Itinerary Tab:**

```
┌─────────────────────────────────┐
│  Day-by-Day Itinerary           │
│                                 │
│  📍 Day 1 - Arrival             │
│  • Arrival at Jeddah Airport   │
│  • Transfer to Makkah hotel    │
│  • Check-in and rest           │
│  • Evening: Visit Haram        │
│                                 │
│  📍 Day 2 - Umrah Rituals       │
│  • Morning: Ihram preparation  │
│  • Tawaf around Kaaba          │
│  • Sa'i between Safa & Marwa   │
│  • Halq/Taqsir                 │
│                                 │
│  [View Full Itinerary]         │
│                                 │
└─────────────────────────────────┘
```

**Reviews Tab:**

```
┌─────────────────────────────────┐
│  Reviews & Ratings              │
│                                 │
│  ⭐ 4.8 out of 5                │
│  Based on 127 reviews           │
│                                 │
│  [5★] ████████████ 85 (67%)    │
│  [4★] ███░░░░░░░░ 32 (25%)    │
│  [3★] █░░░░░░░░░░  8 (6%)     │
│  [2★] ░░░░░░░░░░░  2 (2%)     │
│  [1★] ░░░░░░░░░░░  0 (0%)     │
│                                 │
│  Most Recent                    │
│                                 │
│  ⭐⭐⭐⭐⭐                      │
│  Ahmed K. • Verified Booking    │
│  "Excellent service and very    │
│  organized. The guide was       │
│  knowledgeable..."              │
│  [Read More]                    │
│  👍 Helpful (12)                │
│                                 │
└─────────────────────────────────┘
```

**UX Considerations:**

- Sticky bottom CTA button
- Swipeable image gallery
- Expandable sections
- Share button (WhatsApp, etc.)
- Add to favorites heart icon
- Vendor badge verification
- Real-time availability updates

### 5. Booking Flow

#### Step 1: Package Selection & Travelers

```
┌─────────────────────────────────┐
│ [←] Booking                     │
├─────────────────────────────────┤
│  Step 1 of 4                    │
│  [●━━━━━━━━━━━] 25%           │
│                                 │
│  10-Day Premium Umrah           │
│  Al-Noor Travel                 │
│                                 │
│  Select Departure Date          │
│  ┌─────────────────────────┐   │
│  │ 📅 Dec 15, 2026         │   │
│  └─────────────────────────┘   │
│                                 │
│  Number of Travelers            │
│  ┌──────────────┐              │
│  │  [-]  2  [+] │              │
│  └──────────────┘              │
│                                 │
│  Price Summary                  │
│  ────────────────────           │
│  2 travelers × SAR 5,999        │
│  = SAR 11,998                   │
│                                 │
│  🟢 12 seats available          │
│  ⏱️ Price locked for 10 min    │
│                                 │
│      [Continue]                 │
│                                 │
└─────────────────────────────────┘
```

**UX Considerations:**

- Progress indicator at top
- Real-time price calculation
- Availability check before proceeding
- Session lock timer
- Auto-save draft booking

#### Step 2: Traveler Information

```
┌─────────────────────────────────┐
│ [←] Traveler Details            │
├─────────────────────────────────┤
│  Step 2 of 4                    │
│  [●●━━━━━━━━━━] 50%           │
│                                 │
│  Traveler 1 (You)               │
│  ────────────────────           │
│  Full Name (as per passport)    │
│  ┌─────────────────────────┐   │
│  │ Ahmed Al-Rashid          │   │
│  └─────────────────────────┘   │
│                                 │
│  Passport Number                │
│  ┌─────────────────────────┐   │
│  │ A12345678                │   │
│  └─────────────────────────┘   │
│                                 │
│  Date of Birth                  │
│  ┌─────────────────────────┐   │
│  │ 📅 Jan 15, 1988         │   │
│  └─────────────────────────┘   │
│                                 │
│  Gender                         │
│  ○ Male  ○ Female               │
│                                 │
│  [+ Add Another Traveler]       │
│                                 │
│  [Save & Continue]              │
│                                 │
└─────────────────────────────────┘
```

**UX Considerations:**

- Auto-fill from profile if available
- Input validation (passport format)
- Date picker for DOB
- Collapsible traveler cards
- Save as draft
- Clear field labels and placeholders

#### Step 3: Contact Information

```
┌─────────────────────────────────┐
│ [←] Contact Information         │
├─────────────────────────────────┤
│  Step 3 of 4                    │
│  [●●●━━━━━━━━━] 75%           │
│                                 │
│  How should the vendor          │
│  contact you?                   │
│                                 │
│  Phone Number                   │
│  ┌─────────────────────────┐   │
│  │ +966 5XX XXX XXXX        │   │
│  └─────────────────────────┘   │
│  ✓ Verified                     │
│                                 │
│  Email Address (Optional)       │
│  ┌─────────────────────────┐   │
│  │ ahmed@example.com        │   │
│  └─────────────────────────┘   │
│                                 │
│  Additional Notes               │
│  ┌─────────────────────────┐   │
│  │ Prefer early morning     │   │
│  │ flights...               │   │
│  │                          │   │
│  └─────────────────────────┘   │
│                                 │
│  ℹ️ This information will be   │
│  shared with the vendor to      │
│  complete your booking          │
│                                 │
│  [Continue to Review]           │
│                                 │
└─────────────────────────────────┘
```

**UX Considerations:**

- Pre-filled with registered phone
- Optional email field
- Character counter for notes
- Privacy notice
- Vendor will receive this info

#### Step 4: Review & Confirm

```
┌─────────────────────────────────┐
│ [←] Review Booking              │
├─────────────────────────────────┤
│  Step 4 of 4                    │
│  [●●●●━━━━━━━━] 100%          │
│                                 │
│  Package Details                │
│  ────────────────────           │
│  10-Day Premium Umrah           │
│  📅 Dec 15 - Dec 24, 2026      │
│  👤 2 travelers                 │
│  [Edit]                         │
│                                 │
│  Travelers                      │
│  ────────────────────           │
│  1. Ahmed Al-Rashid             │
│  2. Sarah Al-Zahrani            │
│  [Edit]                         │
│                                 │
│  Contact Information            │
│  ────────────────────           │
│  📱 +966 5XX XXX XXXX           │
│  ✉️ ahmed@example.com           │
│  [Edit]                         │
│                                 │
│  Price Breakdown                │
│  ────────────────────           │
│  Package (2×5,999)   11,998 SAR │
│  Service Fee            199 SAR │
│  ────────────────────           │
│  Total              12,197 SAR │
│                                 │
│  ☑ I agree to Terms & Conditions│
│                                 │
│  [Proceed to Payment]           │
│                                 │
└─────────────────────────────────┘
```

**UX Considerations:**

- Clear summary of all inputs
- Edit links for each section
- Price breakdown transparency
- Terms checkbox required
- Session timer reminder

#### Step 5: Payment

```
┌─────────────────────────────────┐
│ [←] Payment                     │
├─────────────────────────────────┤
│  Booking #RAHLET-2026-00123     │
│  Amount Due: SAR 12,197         │
│                                 │
│  Select Payment Method          │
│                                 │
│  ○ 💳 Credit/Debit Card        │
│  ○ 🍎 Apple Pay                │
│  ○ 🏦 Bank Transfer            │
│  ○ 💰 Installment Plan         │
│                                 │
│  ─────────────────────          │
│                                 │
│  Card Number                    │
│  ┌─────────────────────────┐   │
│  │ 1234 5678 9012 3456      │   │
│  └─────────────────────────┘   │
│                                 │
│  Expiry          CVV            │
│  ┌──────┐  ┌──────┐            │
│  │ 12/26│  │ 123  │            │
│  └──────┘  └──────┘            │
│                                 │
│  ☑ Save card for future use    │
│                                 │
│  🔒 Your payment is secured     │
│  by SSL encryption              │
│                                 │
│  [Pay SAR 12,197]               │
│                                 │
└─────────────────────────────────┘
```

**Payment Processing:**

```
┌─────────────────────────────────┐
│                                 │
│         [Loading Spinner]       │
│                                 │
│    Processing your payment...   │
│                                 │
│    Please do not close this     │
│    screen or press back         │
│                                 │
│         ●●● Loading ●●●         │
│                                 │
└─────────────────────────────────┘
```

**Payment Success:**

```
┌─────────────────────────────────┐
│                                 │
│           ✅ Success!           │
│                                 │
│    Your booking is confirmed!   │
│                                 │
│    Booking Reference:           │
│    RAHLET-2026-00123            │
│                                 │
│  A confirmation has been sent   │
│  to your phone and email        │
│                                 │
│  The vendor will contact you    │
│  within 24 hours                │
│                                 │
│  [View Booking Details]         │
│  [Download Receipt]             │
│                                 │
│  [Return to Home]               │
│                                 │
└─────────────────────────────────┘
```

**UX Considerations:**

- Multiple payment options
- Security badges prominently displayed
- Clear loading states
- Success confirmation with actions
- Email/SMS confirmation sent
- Error handling with retry option

### 6. My Bookings Screen

```
┌─────────────────────────────────┐
│ [←] My Bookings                 │
├─────────────────────────────────┤
│                                 │
│  [Upcoming] [Past] [Cancelled]  │
│                                 │
│  ┌──────────────────────────┐  │
│  │ 🟢 Confirmed              │  │
│  │ 10-Day Premium Umrah      │  │
│  │ Departure: Dec 15, 2026   │  │
│  │ 2 travelers               │  │
│  │                           │  │
│  │ Booking: #RAHLET-00123    │  │
│  │ Status: Visa Processing   │  │
│  │                           │  │
│  │ [●●●○○] 60% Complete     │  │
│  │                           │  │
│  │ [View Details]            │  │
│  └──────────────────────────┘  │
│                                 │
│  ┌──────────────────────────┐  │
│  │ 🟡 Pending Payment         │  │
│  │ 7-Day Economy Umrah       │  │
│  │ Departure: Jan 20, 2027   │  │
│  │                           │  │
│  │ [Complete Payment]        │  │
│  └──────────────────────────┘  │
│                                 │
└─────────────────────────────────┘
```

**Booking Details:**

```
┌─────────────────────────────────┐
│ [←] Booking Details             │
├─────────────────────────────────┤
│  #RAHLET-2026-00123             │
│  🟢 Confirmed                   │
│                                 │
│  10-Day Premium Umrah Package   │
│  Al-Noor Travel Company         │
│                                 │
│  📅 Departure                   │
│  Dec 15, 2026 - Dec 24, 2026    │
│  (45 days to go)                │
│                                 │
│  👥 Travelers                   │
│  Ahmed Al-Rashid, Sarah Al-Z.   │
│                                 │
│  💰 Payment Status              │
│  ✅ Paid - SAR 12,197           │
│                                 │
│  📋 Booking Progress            │
│  ────────────────────           │
│  ✅ Booking Confirmed           │
│  ✅ Payment Received            │
│  ⏳ Visa Processing             │
│  ⏱️ Documents Review            │
│  ⏱️ Final Confirmation          │
│                                 │
│  [Contact Vendor]               │
│  [Download Invoice]             │
│  [View Package Details]         │
│                                 │
│  Need Help?                     │
│  [Contact Support]              │
│                                 │
└─────────────────────────────────┘
```

**UX Considerations:**

- Status badges (color-coded)
- Progress timeline visualization
- Quick actions (contact, download)
- Countdown to departure
- Support access

---

## Website UI/UX Design

### 1. Homepage (Desktop)

```
┌────────────────────────────────────────────────────────────────┐
│  [Logo] Rahlet Umrah    [Packages] [Vendors] [About] [Contact] │
│                                        [🔔] [👤 Sign In]        │
├────────────────────────────────────────────────────────────────┤
│                                                                │
│              Find Your Perfect Umrah Journey                   │
│          Trusted. Verified. Comprehensive.                     │
│                                                                │
│  ┌──────────────────────────────────────────────────────────┐ │
│  │ 🔍 Search packages, vendors, destinations...             │ │
│  │                                    [Search]               │ │
│  └──────────────────────────────────────────────────────────┘ │
│                                                                │
│  Quick Filters: [All Packages] [Umrah] [Hajj] [Budget]       │
│                                                                │
├────────────────────────────────────────────────────────────────┤
│  Featured Packages                         [View All →]        │
│  ─────────────────────────────────────────────────            │
│                                                                │
│  ┌─────────┐  ┌─────────┐  ┌─────────┐  ┌─────────┐         │
│  │[Image]  │  │[Image]  │  │[Image]  │  │[Image]  │         │
│  │10-Day   │  │7-Day    │  │14-Day   │  │5-Day    │         │
│  │Premium  │  │Economy  │  │Deluxe   │  │Express  │         │
│  │⭐ 4.8   │  │⭐ 4.5   │  │⭐ 4.9   │  │⭐ 4.6   │         │
│  │SAR 5,999│  │SAR 3,499│  │SAR 8,999│  │SAR 2,999│         │
│  │[❤]      │  │[❤]      │  │[❤]      │  │[❤]      │         │
│  └─────────┘  └─────────┘  └─────────┘  └─────────┘         │
│                                                                │
├────────────────────────────────────────────────────────────────┤
│  Why Choose Rahlet Umrah?                                      │
│  ─────────────────────────────────────────────────            │
│                                                                │
│  [✓ Icon]           [✓ Icon]           [✓ Icon]              │
│  Verified Vendors   Secure Payments    24/7 Support           │
│  All vendors are    SSL encrypted      Customer service       │
│  licensed and       payment gateway    always available       │
│  verified                                                      │
│                                                                │
├────────────────────────────────────────────────────────────────┤
│  What Our Customers Say                                        │
│  ─────────────────────────────────────────────────            │
│                                                                │
│  "Amazing experience! Everything was well organized..."        │
│  ⭐⭐⭐⭐⭐ - Ahmed K.                                         │
│                                                                │
├────────────────────────────────────────────────────────────────┤
│  Footer: [About] [FAQ] [Terms] [Privacy] [Contact]           │
│  © 2026 Rahlet Umrah. All rights reserved.                    │
└────────────────────────────────────────────────────────────────┘
```

### 2. Package Comparison Page

```
┌────────────────────────────────────────────────────────────────┐
│  [Logo] Rahlet Umrah                              [👤 Ahmed]   │
├────────────────────────────────────────────────────────────────┤
│  [←] Back to Results        Compare Packages (3 selected)      │
│                                                                │
│  ┌──────────┬──────────┬──────────┬──────────┐               │
│  │          │ Package A │ Package B │ Package C │               │
│  ├──────────┼──────────┼──────────┼──────────┤               │
│  │ Image    │ [Img A]  │ [Img B]  │ [Img C]  │               │
│  │          │          │          │          │               │
│  │ Name     │ 10-Day   │ 7-Day    │ 14-Day   │               │
│  │          │ Premium  │ Economy  │ Deluxe   │               │
│  │          │          │          │          │               │
│  │ Vendor   │ Al-Noor  │ Rahma    │ Makkah   │               │
│  │          │ Travel   │ Services │ Elite    │               │
│  │          │          │          │          │               │
│  │ Rating   │ ⭐ 4.8  │ ⭐ 4.5  │ ⭐ 4.9  │               │
│  │          │ (127)    │ (85)     │ (203)    │               │
│  │          │          │          │          │               │
│  │ Price    │ SAR      │ SAR      │ SAR      │               │
│  │          │ 5,999    │ 3,499    │ 8,999    │               │
│  │          │          │          │          │               │
│  │ Duration │ 10 Days  │ 7 Days   │ 14 Days  │               │
│  │          │          │          │          │               │
│  │ Hotel    │ 5★       │ 3★       │ 5★       │               │
│  │          │ 200m     │ 800m     │ 100m     │               │
│  │          │          │          │          │               │
│  │ Flights  │ ✅ Inc.  │ ❌ Not   │ ✅ Inc.  │               │
│  │          │          │ Inc.     │          │               │
│  │          │          │          │          │               │
│  │ Meals    │ ✅ All   │ ✅ B'fast│ ✅ All   │               │
│  │          │          │ Only     │          │               │
│  │          │          │          │          │               │
│  │ Visa     │ ✅ Inc.  │ ❌ Extra │ ✅ Inc.  │               │
│  │          │          │          │          │               │
│  │ Guide    │ ✅ Yes   │ ❌ No    │ ✅ Yes   │               │
│  │          │          │          │          │               │
│  │ Action   │ [Book]   │ [Book]   │ [Book]   │               │
│  │          │ [Details]│ [Details]│ [Details]│               │
│  └──────────┴──────────┴──────────┴──────────┘               │
│                                                                │
│  [Export as PDF] [Share Comparison]                           │
│                                                                │
└────────────────────────────────────────────────────────────────┘
```

**UX Considerations:**

- Sticky header with package names
- Color-coded differences (green=best, red=missing)
- Inline booking CTAs
- Export functionality
- Mobile: Swipeable cards instead of table

---

## Vendor Dashboard UI/UX Design

### 1. Vendor Dashboard Home

```
┌────────────────────────────────────────────────────────────────┐
│  [≡] Rahlet Umrah - Vendor Portal        [🔔] [👤 Al-Noor]   │
├────────────────────────────────────────────────────────────────┤
│                                                                │
│  Sidebar                  Main Content                         │
│  ────────                ─────────────                        │
│  📊 Dashboard            Welcome back, Al-Noor Travel!         │
│  📦 Packages                                                   │
│  📋 Bookings             Quick Stats                           │
│  💰 Payments             ─────────────────────                │
│  👥 Customers            ┌──────┐ ┌──────┐ ┌──────┐          │
│  📈 Analytics            │  📦  │ │  📋  │ │  💰  │          │
│  🏢 Profile              │  12  │ │  24  │ │ 65K  │          │
│  ⚙️ Settings            │Active│ │ New  │ │ Rev. │          │
│  ❓ Help                │Pkgs  │ │Book. │ │(SAR) │          │
│                         └──────┘ └──────┘ └──────┘          │
│                                                                │
│                         Recent Bookings                        │
│                         ─────────────────────                 │
│                         ┌────────────────────────────────┐    │
│                         │ #123 | Ahmed A. | 10-Day Pkg  │    │
│                         │ 🟢 Confirmed | SAR 5,999      │    │
│                         │ [View] [Update Status]         │    │
│                         ├────────────────────────────────┤    │
│                         │ #124 | Sarah K. | 7-Day Pkg   │    │
│                         │ 🟡 Pending | SAR 3,499        │    │
│                         │ [View] [Accept] [Reject]      │    │
│                         └────────────────────────────────┘    │
│                                                                │
│                         Package Performance                    │
│                         ─────────────────────                 │
│                         [Chart: Bookings by Package]          │
│                                                                │
└────────────────────────────────────────────────────────────────┘
```

**UX Considerations:**

- Collapsed sidebar on smaller screens
- Real-time stat updates
- Quick action buttons
- Visual performance charts
- Color-coded status indicators

### 2. Create/Edit Package Form

```
┌────────────────────────────────────────────────────────────────┐
│  [←] Back to Packages      Create New Package                  │
├────────────────────────────────────────────────────────────────┤
│                                                                │
│  Step 1: Basic Information                [●━━━━] 1/4         │
│  ─────────────────────────────────────────────────            │
│                                                                │
│  Package Name *                                                │
│  ┌──────────────────────────────────────────────┐            │
│  │ 10-Day Premium Umrah Package                 │            │
│  └──────────────────────────────────────────────┘            │
│  50/100 characters                                             │
│                                                                │
│  Package Type *                                                │
│  ○ Umrah  ○ Hajj  ○ Extended Umrah                           │
│                                                                │
│  Package Description *                                         │
│  ┌──────────────────────────────────────────────┐            │
│  │ Experience a spiritual journey with our      │            │
│  │ premium Umrah package including...           │            │
│  │                                               │            │
│  └──────────────────────────────────────────────┘            │
│  250/500 characters                                            │
│                                                                │
│  Duration *                                                    │
│  ┌────────┐ days                                              │
│  │   10   │                                                    │
│  └────────┘                                                    │
│                                                                │
│  Departure Date *                                              │
│  ┌──────────────────┐    Return Date *                       │
│  │ 📅 Dec 15, 2026  │    ┌──────────────────┐               │
│  └──────────────────┘    │ 📅 Dec 24, 2026  │               │
│                          └──────────────────┘               │
│                                                                │
│  [Save as Draft]              [Continue to Pricing →]         │
│                                                                │
└────────────────────────────────────────────────────────────────┘
```

**Step 2: Pricing & Capacity**

```
┌────────────────────────────────────────────────────────────────┐
│  [←] Back      Pricing & Capacity              [●●━━] 2/4      │
├────────────────────────────────────────────────────────────────┤
│                                                                │
│  Price per Person *                                            │
│  ┌──────────┐                                                 │
│  │ SAR      │ 5,999                                            │
│  └──────────┘                                                 │
│                                                                │
│  ☑ Include promotional pricing                                │
│  Promotional Price: SAR 5,499                                  │
│  Valid until: Dec 1, 2026                                      │
│                                                                │
│  Maximum Participants *                                        │
│  ┌──────────┐                                                 │
│  │    50    │ travelers                                        │
│  └──────────┘                                                 │
│                                                                │
│  Available Seats *                                             │
│  ┌──────────┐                                                 │
│  │    50    │ (automatically updated on booking)              │
│  └──────────┘                                                 │
│                                                                │
│  Accommodation Level *                                         │
│  ○ Basic  ○ Standard  ● Premium  ○ Luxury                    │
│                                                                │
│  [← Previous]             [Continue to Services →]            │
│                                                                │
└────────────────────────────────────────────────────────────────┘
```

**Step 3: Services & Inclusions**

```
┌────────────────────────────────────────────────────────────────┐
│  [←] Back      Services & Inclusions           [●●●━] 3/4      │
├────────────────────────────────────────────────────────────────┤
│                                                                │
│  Included Services *                                           │
│  ☑ Round-trip flights                                         │
│  ☑ Hotel accommodation                                        │
│  ☑ All meals (breakfast, lunch, dinner)                       │
│  ☑ Umrah guide                                                │
│  ☑ Visa processing                                            │
│  ☑ Ground transportation                                      │
│  ☐ Ziyarat tours                                              │
│  ☐ Travel insurance                                           │
│                                                                │
│  Hotel Details                                                 │
│  ─────────────────────                                        │
│  Makkah Hotel *                                                │
│  ┌──────────────────────────────────────────────┐            │
│  │ Swissotel Makkah                             │            │
│  └──────────────────────────────────────────────┘            │
│                                                                │
│  Hotel Rating: ○ 3★  ○ 4★  ● 5★                             │
│                                                                │
│  Distance from Haram *                                         │
│  ┌──────────┐ meters                                          │
│  │   200    │                                                  │
│  └──────────┘                                                 │
│                                                                │
│  Madinah Hotel (if applicable)                                │
│  ┌──────────────────────────────────────────────┐            │
│  │ Dar Al Eiman Royal Hotel                     │            │
│  └──────────────────────────────────────────────┘            │
│                                                                │
│  Additional Notes                                              │
│  ┌──────────────────────────────────────────────┐            │
│  │ Private transportation from hotel to Haram   │            │
│  │                                               │            │
│  └──────────────────────────────────────────────┘            │
│                                                                │
│  [← Previous]             [Continue to Gallery →]            │
│                                                                │
└────────────────────────────────────────────────────────────────┘
```

**Step 4: Images & Final Review**

```
┌────────────────────────────────────────────────────────────────┐
│  [←] Back      Images & Gallery                [●●●●] 4/4      │
├────────────────────────────────────────────────────────────────┤
│                                                                │
│  Package Images *                                              │
│  Upload at least 3 high-quality images                         │
│                                                                │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐    │
│  │ [Image1] │  │ [Image2] │  │ [Image3] │  │  [+Add]  │    │
│  │  [✕]     │  │  [✕]     │  │  [✕]     │  │          │    │
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘    │
│                                                                │
│  Drag to reorder | Maximum 8 images | JPG, PNG (max 5MB)      │
│                                                                │
│  Terms & Conditions *                                          │
│  ┌──────────────────────────────────────────────┐            │
│  │ - Full payment required 30 days before...    │            │
│  │ - Cancellation policy: 50% refund if...      │            │
│  │ - Passport validity: minimum 6 months        │            │
│  │                                               │            │
│  └──────────────────────────────────────────────┘            │
│                                                                │
│  Package Status                                                │
│  ○ Active (visible to users)                                  │
│  ○ Draft (save for later)                                     │
│                                                                │
│  ─────────────────────────────────────────────────            │
│                                                                │
│  [Preview Package]  [Save as Draft]  [Publish Package]        │
│                                                                │
└────────────────────────────────────────────────────────────────┘
```

**UX Considerations:**

- Multi-step form with progress indicator
- Auto-save functionality
- Field validation in real-time
- Preview before publishing
- Ability to duplicate existing packages
- Draft saving at each step
- Clear character/file size limits
- Helpful tooltips and examples

### 3. Booking Management

```
┌────────────────────────────────────────────────────────────────┐
│  [≡] Bookings                              [🔔] [👤 Al-Noor]  │
├────────────────────────────────────────────────────────────────┤
│                                                                │
│  [All (48)] [Pending (12)] [Confirmed (24)] [Completed (10)]  │
│  [Cancelled (2)]                                               │
│                                                                │
│  🔍 Search bookings...         [Filter ▼] [Export CSV]        │
│                                                                │
│  ┌────────────────────────────────────────────────────────┐  │
│  │ #RAHLET-2026-00123    🟢 Confirmed                      │  │
│  ├────────────────────────────────────────────────────────┤  │
│  │ Customer: Ahmed Al-Rashid                              │  │
│  │ Package: 10-Day Premium Umrah                          │  │
│  │ Travelers: 2 | Departure: Dec 15, 2026                 │  │
│  │ Amount: SAR 11,998 | Payment: ✅ Paid                  │  │
│  │                                                         │  │
│  │ Contact: +966 5XX XXX XXXX | ahmed@example.com         │  │
│  │ Notes: Prefer early morning flights                    │  │
│  │                                                         │  │
│  │ Workflow Progress: [●●●○○] 60%                        │  │
│  │ ✅ Booking Confirmed                                   │  │
│  │ ✅ Payment Received                                    │  │
│  │ ⏳ Visa Processing (In Progress)                       │  │
│  │ ⏱️ Documents Review                                    │  │
│  │ ⏱️ Final Confirmation                                  │  │
│  │                                                         │  │
│  │ [View Full Details] [Update Status] [Manage Roles]     │  │
│  │ [Contact Customer] [Download Invoice]                  │  │
│  └────────────────────────────────────────────────────────┘  │
│                                                                │
│  ┌────────────────────────────────────────────────────────┐  │
│  │ #RAHLET-2026-00124    🟡 Pending                        │  │
│  ├────────────────────────────────────────────────────────┤  │
│  │ Customer: Sarah Al-Zahrani                             │  │
│  │ Package: 7-Day Economy Umrah                           │  │
│  │ Travelers: 1 | Departure: Jan 20, 2027                 │  │
│  │ Amount: SAR 3,499 | Payment: ⏳ Pending                │  │
│  │                                                         │  │
│  │ [Accept Booking] [Reject] [View Details]              │  │
│  └────────────────────────────────────────────────────────┘  │
│                                                                │
└────────────────────────────────────────────────────────────────┘
```

**Booking Details Modal:**

```
┌────────────────────────────────────────────────────────────────┐
│  Booking Details - #RAHLET-2026-00123          [✕ Close]       │
├────────────────────────────────────────────────────────────────┤
│                                                                │
│  [Overview] [Travelers] [Payment] [Workflow] [Roles]          │
│  [Communication]                                               │
│                                                                │
│  ─── OVERVIEW TAB ───────────────────────────                 │
│                                                                │
│  Booking Information                                           │
│  Reference: #RAHLET-2026-00123                                 │
│  Status: 🟢 Confirmed                                         │
│  Booked on: Nov 10, 2026 at 2:30 PM                          │
│                                                                │
│  Customer Details                                              │
│  Name: Ahmed Al-Rashid                                         │
│  Phone: +966 5XX XXX XXXX [Call] [WhatsApp]                  │
│  Email: ahmed@example.com [Email]                             │
│                                                                │
│  Package Details                                               │
│  Package: 10-Day Premium Umrah                                 │
│  Departure: Dec 15, 2026                                       │
│  Return: Dec 24, 2026                                          │
│  Travelers: 2 persons                                          │
│                                                                │
│  Special Requests                                              │
│  "Prefer early morning flights. One traveler has dietary       │
│  restrictions (vegetarian meals required)."                    │
│                                                                │
│  Payment Summary                                               │
│  Package Cost: SAR 11,998                                      │
│  Service Fee: SAR 199                                          │
│  Total: SAR 12,197                                             │
│  Status: ✅ Paid on Nov 10, 2026                              │
│                                                                │
│  [Update Status] [Send Message] [Download PDF]                │
│                                                                │
└────────────────────────────────────────────────────────────────┘
```

**Workflow Management Tab:**

```
┌────────────────────────────────────────────────────────────────┐
│  Booking Workflow - #RAHLET-2026-00123                         │
├────────────────────────────────────────────────────────────────┤
│                                                                │
│  Current Stage: Visa Processing                                │
│                                                                │
│  ✅ Stage 1: Booking Confirmed                                │
│     Completed on: Nov 10, 2026                                 │
│     By: System (Auto)                                          │
│                                                                │
│  ✅ Stage 2: Payment Received                                 │
│     Completed on: Nov 10, 2026                                 │
│     By: Payment Gateway                                        │
│                                                                │
│  ⏳ Stage 3: Visa Processing                                  │
│     Status: In Progress                                        │
│     Assigned to: Fatima (Visa Coordinator)                     │
│     ┌────────────────────────────────────────┐               │
│     │ Update Stage                            │               │
│     │ Status: ○ In Progress  ○ Completed     │               │
│     │                                         │               │
│     │ Internal Notes:                         │               │
│     │ ┌─────────────────────────────────┐   │               │
│     │ │ Visa applications submitted...  │   │               │
│     │ └─────────────────────────────────┘   │               │
│     │                                         │               │
│     │ [Update & Notify Customer]             │               │
│     └────────────────────────────────────────┘               │
│                                                                │
│  ⏱️ Stage 4: Documents Review                                 │
│     Status: Pending                                            │
│     Will start after Stage 3                                   │
│                                                                │
│  ⏱️ Stage 5: Final Confirmation                               │
│     Status: Pending                                            │
│     Will start after Stage 4                                   │
│                                                                │
└────────────────────────────────────────────────────────────────┘
```

**Booking Roles Management Tab:**

```
┌────────────────────────────────────────────────────────────────┐
│  Booking Roles - #RAHLET-2026-00123              [+ Add Role]  │
├────────────────────────────────────────────────────────────────┤
│                                                                │
│  Assigned Roles                                                │
│                                                                │
│  ┌────────────────────────────────────────────────────────┐  │
│  │ 👤 Visa Coordinator                                     │  │
│  │ Assigned to: Fatima Al-Saud                            │  │
│  │ Phone: +966 5XX XXX XXX1                               │  │
│  │ Email: fatima@alnoor.com                               │  │
│  │ Status: ⏳ In Progress                                  │  │
│  │                                                         │  │
│  │ Notes: Processing visa for 2 travelers. Expected       │  │
│  │ completion by Nov 25.                                   │  │
│  │                                                         │  │
│  │ [Edit] [Mark Complete] [Remove]                        │  │
│  └────────────────────────────────────────────────────────┘  │
│                                                                │
│  ┌────────────────────────────────────────────────────────┐  │
│  │ 👤 Accommodation Coordinator                            │  │
│  │ Assigned to: Mohammed Ibrahim                          │  │
│  │ Phone: +966 5XX XXX XXX2                               │  │
│  │ Status: ⏱️ Pending                                      │  │
│  │                                                         │  │
│  │ [Edit] [Start] [Remove]                                │  │
│  └────────────────────────────────────────────────────────┘  │
│                                                                │
│  ┌────────────────────────────────────────────────────────┐  │
│  │ 👤 Transportation Coordinator                           │  │
│  │ Assigned to: Khalid Ahmed                              │  │
│  │ Status: ✅ Completed (Nov 12, 2026)                     │  │
│  │                                                         │  │
│  │ Notes: Flight bookings confirmed. E-tickets sent to    │  │
│  │ customer.                                               │  │
│  │                                                         │  │
│  │ [View Details]                                         │  │
│  └────────────────────────────────────────────────────────┘  │
│                                                                │
└────────────────────────────────────────────────────────────────┘
```

**Add Booking Role Modal:**

```
┌───────────────────────────────────────────┐
│  Add Booking Role            [✕ Close]    │
├───────────────────────────────────────────┤
│                                           │
│  Role Name *                              │
│  ┌─────────────────────────────────┐    │
│  │ [Select from templates ▼]       │    │
│  └─────────────────────────────────┘    │
│                                           │
│  Templates:                               │
│  • Guide Assignment                       │
│  • Accommodation Coordinator              │
│  • Transportation Coordinator             │
│  • Documentation Handler                  │
│  • Customer Service                       │
│  • Custom Role                            │
│                                           │
│  Or enter custom role:                    │
│  ┌─────────────────────────────────┐    │
│  │ Flight Booking Manager           │    │
│  └─────────────────────────────────┘    │
│                                           │
│  Role Description                         │
│  ┌─────────────────────────────────┐    │
│  │ Manages flight bookings and      │    │
│  │ confirmations for travelers      │    │
│  │                                   │    │
│  └─────────────────────────────────┘    │
│                                           │
│  Assign to Staff Member *                 │
│  ┌─────────────────────────────────┐    │
│  │ [Select staff member ▼]         │    │
│  └─────────────────────────────────┘    │
│                                           │
│  Or enter manually:                       │
│  Name: ┌─────────────────────┐          │
│        │ Khalid Ahmed         │          │
│        └─────────────────────┘          │
│                                           │
│  Phone: ┌─────────────────────┐         │
│         │ +966 5XX XXX XXXX    │         │
│         └─────────────────────┘         │
│                                           │
│  Email: ┌─────────────────────┐         │
│         │ khalid@alnoor.com    │         │
│         └─────────────────────┘         │
│                                           │
│  Internal Notes                           │
│  ┌─────────────────────────────────┐    │
│  │ First time handling this type... │    │
│  │                                   │    │
│  └─────────────────────────────────┘    │
│                                           │
│  [Cancel]            [Add Role]          │
│                                           │
└───────────────────────────────────────────┘
```

**UX Considerations:**

- Color-coded status badges
- Inline editing capabilities
- Bulk actions for multiple bookings
- Export functionality
- Real-time status updates
- Customer contact integration (WhatsApp, Phone, Email)
- Timeline visualization
- Role templates for quick assignment
- Internal notes (not visible to customers)

---

## Admin Dashboard UI/UX Design

### 1. Admin Dashboard Overview

```
┌────────────────────────────────────────────────────────────────┐
│  [≡] Rahlet Umrah - Admin Portal    [🔔] [⚙️] [👤 Admin]     │
├────────────────────────────────────────────────────────────────┤
│                                                                │
│  Sidebar              Main Dashboard                           │
│  ────────             ───────────────                         │
│  📊 Dashboard          Platform Overview                       │
│  👥 Users              ─────────────────                      │
│  🏢 Vendors            ┌───────┐ ┌───────┐ ┌───────┐         │
│  📦 Packages           │ 👥    │ │ 🏢    │ │ 📦    │         │
│  📋 Bookings           │ 2,453 │ │  127  │ │  548  │         │
│  💰 Payments           │ Users │ │Vendors│ │Pkgs   │         │
│  📈 Analytics          │ +12%  │ │  +5   │ │ +23   │         │
│  🎯 Marketing          └───────┘ └───────┘ └───────┘         │
│  ⚙️ Settings           ┌───────┐ ┌───────┐                   │
│  📝 Audit Logs         │ 📋    │ │ 💰    │                   │
│  ❓ Support            │ 1,245 │ │ 3.2M  │                   │
│                        │ Book. │ │ Rev.  │                   │
│                        │ +45   │ │ (SAR) │                   │
│                        └───────┘ └───────┘                   │
│                                                                │
│                        Revenue Trend (Last 30 Days)           │
│                        [Line Chart]                            │
│                                                                │
│                        Recent Activities                       │
│                        ─────────────────────                  │
│                        • New vendor registration: Makkah Elite │
│                        • Booking confirmed: #RAHLET-00345     │
│                        • Payment processed: SAR 12,500        │
│                        • User reported issue: #TICKET-789     │
│                                                                │
│                        Pending Approvals                       │
│                        ─────────────────────                  │
│                        • 5 vendor applications                 │
│                        • 12 package reviews                    │
│                        • 3 refund requests                     │
│                                                                │
└────────────────────────────────────────────────────────────────┘
```

### 2. Vendor Management

```
┌────────────────────────────────────────────────────────────────┐
│  [←] Vendors                                   [+ Add Vendor]  │
├────────────────────────────────────────────────────────────────┤
│                                                                │
│  [All (127)] [Pending (5)] [Approved (115)] [Rejected (4)]   │
│  [Suspended (3)]                                               │
│                                                                │
│  🔍 Search vendors...              [Filter ▼] [Export]        │
│                                                                │
│  ┌────────────────────────────────────────────────────────┐  │
│  │ Al-Noor Travel Company    🟢 Approved                   │  │
│  ├────────────────────────────────────────────────────────┤  │
│  │ License: UMR-2023-12345 | Expires: Dec 31, 2027        │  │
│  │ Contact: +966 5XX XXX XXXX | info@alnoor.com           │  │
│  │ Joined: Jan 15, 2024 | Verified: Jan 20, 2024          │  │
│  │                                                         │  │
│  │ Performance:                                            │  │
│  │ ⭐ 4.8 rating | 45 active packages | 234 bookings      │  │
│  │ Revenue: SAR 1.2M | Commission: SAR 60K                │  │
│  │                                                         │  │
│  │ [View Details] [Edit] [Suspend] [Delete]              │  │
│  └────────────────────────────────────────────────────────┘  │
│                                                                │
│  ┌────────────────────────────────────────────────────────┐  │
│  │ Makkah Elite Services     🟡 Pending Approval           │  │
│  ├────────────────────────────────────────────────────────┤  │
│  │ License: UMR-2026-98765 | Expires: Dec 31, 2028        │  │
│  │ Contact: +966 5XX XXX XXXY | info@makkah-elite.com    │  │
│  │ Applied: Nov 10, 2026                                   │  │
│  │                                                         │  │
│  │ Documents Submitted:                                    │  │
│  │ ✅ Business License                                    │  │
│  │ ✅ Tax Registration                                    │  │
│  │ ✅ Bank Details                                        │  │
│  │ ⏳ Insurance Certificate (Pending Review)              │  │
│  │                                                         │  │
│  │ [View Application] [Approve] [Reject] [Request Info]  │  │
│  └────────────────────────────────────────────────────────┘  │
│                                                                │
└────────────────────────────────────────────────────────────────┘
```

**Vendor Approval Modal:**

```
┌───────────────────────────────────────────┐
│  Vendor Approval - Makkah Elite           │
│                              [✕ Close]    │
├───────────────────────────────────────────┤
│                                           │
│  [Documents] [Business Info] [Notes]     │
│                                           │
│  ─── DOCUMENTS TAB ──────────────         │
│                                           │
│  ✅ Business License                     │
│  [View PDF] Valid until: Dec 31, 2028    │
│                                           │
│  ✅ Tax Registration Certificate         │
│  [View PDF] Tax ID: 123456789            │
│                                           │
│  ✅ Bank Account Details                 │
│  [View PDF] Bank: Al Rajhi Bank          │
│                                           │
│  ⏳ Insurance Certificate                │
│  [View PDF] Status: Under Review         │
│  Notes: Coverage amount needs            │
│  verification                             │
│                                           │
│  Verification Checklist:                  │
│  ☑ Business license valid                │
│  ☑ Tax registration verified             │
│  ☑ Bank account verified                 │
│  ☐ Insurance coverage adequate           │
│  ☐ Background check completed            │
│                                           │
│  Admin Notes (Internal):                  │
│  ┌─────────────────────────────────┐    │
│  │ All documents verified except... │    │
│  │                                   │    │
│  └─────────────────────────────────┘    │
│                                           │
│  Decision:                                │
│  ○ Approve                                │
│  ○ Reject                                 │
│  ○ Request More Information               │
│                                           │
│  Message to Vendor:                       │
│  ┌─────────────────────────────────┐    │
│  │ Your application has been...     │    │
│  │                                   │    │
│  └─────────────────────────────────┘    │
│                                           │
│  [Cancel]           [Submit Decision]    │
│                                           │
└───────────────────────────────────────────┘
```

### 3. System Settings

```
┌────────────────────────────────────────────────────────────────┐
│  [←] Settings                                                  │
├────────────────────────────────────────────────────────────────┤
│                                                                │
│  [General] [Payment] [Notifications] [Security] [Integrations]│
│                                                                │
│  ─── GENERAL SETTINGS ─────────────────────                   │
│                                                                │
│  Platform Configuration                                        │
│                                                                │
│  Platform Name                                                 │
│  ┌──────────────────────────────────────────────┐            │
│  │ Rahlet Umrah                                 │            │
│  └──────────────────────────────────────────────┘            │
│                                                                │
│  Default Currency                                              │
│  ○ SAR (Saudi Riyal)  ○ USD  ○ EUR                           │
│                                                                │
│  Commission Rate (%)                                           │
│  ┌──────────┐                                                 │
│  │   5.0    │ % per booking                                    │
│  └──────────┘                                                 │
│                                                                │
│  Booking Hold Time                                             │
│  ┌──────────┐ minutes                                         │
│  │    10    │                                                  │
│  └──────────┘                                                 │
│  Time to complete booking once started                         │
│                                                                │
│  Vendor Verification                                           │
│  ☑ Require manual admin approval                             │
│  ☑ Require business license                                   │
│  ☑ Require insurance certificate                              │
│  ☐ Require bank guarantee                                     │
│                                                                │
│  User Registration                                             │
│  ☑ Phone verification required                                │
│  ☐ Email verification required                                │
│  ☐ Require national ID for bookings                           │
│                                                                │
│  [Save Changes]                                                │
│                                                                │
└────────────────────────────────────────────────────────────────┘
```

**UX Considerations:**

- Comprehensive vendor approval workflow
- Document verification checklist
- Audit trail for all admin actions
- Role-based permissions
- System configuration controls
- Real-time monitoring dashboards

---

## Data Entry Workflows

### Customer Registration Data Entry

**Complexity:** Low  
**Fields:** 2 required  
**Time:** ~30 seconds

```
Flow: Welcome → Phone Entry → OTP → Name → Complete

Step 1: Phone Number
- Auto-detect country code
- Format as user types: +966 5XX XXX XXXX
- Validation: 9 digits after country code
- Error: "Please enter a valid Saudi phone number"

Step 2: OTP Verification
- 6-digit code input
- Auto-focus first digit
- Auto-advance between digits
- Auto-submit when complete
- Resend after 60 seconds
- Error: "Invalid code. X attempts remaining"

Step 3: Name Entry
- Single field for full name
- Auto-capitalize
- Character limit: 100
- Validation: Minimum 2 characters
- Can skip and complete later
```

### Booking Data Entry

**Complexity:** Medium  
**Fields:** 8-12 (varies by travelers)  
**Time:** 3-5 minutes

```
Progressive Disclosure Pattern:

Step 1: Package Selection (15 seconds)
- Pre-selected from package details
- Adjust travelers count only
- Real-time price update
- Continue immediately

Step 2: Traveler Details (2 minutes)
- Per traveler:
  * Full name (as per passport)
  * Passport number
  * Date of birth (date picker)
  * Gender (radio buttons)
- Auto-fill first traveler from profile
- "Same as another traveler" option
- Collapsible cards for multiple travelers

Step 3: Contact Info (30 seconds)
- Pre-filled phone (verified)
- Optional email
- Optional notes (textarea)
- Clear privacy notice

Step 4: Review (1 minute)
- Read-only summary
- Edit links for each section
- Terms checkbox
- Price breakdown

Step 5: Payment (1 minute)
- Payment method selection
- Card details or alternative
- Security indicators
- One-click payment
```

### Vendor Package Creation Data Entry

**Complexity:** High  
**Fields:** 25+ fields  
**Time:** 10-15 minutes

```
Multi-Step Wizard with Auto-Save:

Step 1: Basic Info (2 minutes)
- Package name (text)
- Package type (radio)
- Description (rich text, 500 chars)
- Duration (number)
- Dates (date range picker)
- Auto-save every 30 seconds

Step 2: Pricing (2 minutes)
- Price per person (currency input)
- Promotional pricing (optional)
- Capacity (number)
- Accommodation level (radio)
- Clear calculations shown

Step 3: Services (3 minutes)
- Checkboxes for included services
- Conditional fields (if flight selected, show flight details)
- Hotel details (autocomplete)
- Hotel rating (radio)
- Distance from Haram (number + unit)
- Progressive disclosure

Step 4: Itinerary (4 minutes)
- Day-by-day builder
- Add/remove days
- Reorder days (drag-drop)
- Rich text editor per day
- Template options

Step 5: Gallery (2 minutes)
- Drag-drop upload
- Maximum 8 images
- Reorder by drag
- Preview before upload
- File size/type validation

Step 6: Terms (1 minute)
- Template options
- Rich text editor
- Common clauses as checkboxes

Step 7: Review & Publish (1 minute)
- Preview as customer would see
- Save as draft or publish
- Duplicate option for similar packages
```

**Data Entry Best Practices:**

1. **Input Validation**
   - Real-time validation (not just on submit)
   - Clear, actionable error messages
   - Success indicators (green checkmarks)
   - Inline help text

2. **Auto-Fill & Smart Defaults**
   - Pre-fill from profile data
   - Remember previous entries
   - Suggest based on patterns
   - Country/currency detection

3. **Progressive Enhancement**
   - Start with required fields only
   - Show optional fields as "Add more details"
   - Conditional logic (show/hide based on selections)
   - Step-by-step for complex forms

4. **Error Prevention**
   - Input masks (phone numbers, dates)
   - Dropdown vs. free text (reduce typos)
   - Confirmation for destructive actions
   - Auto-save drafts

5. **Mobile Optimization**
   - Appropriate keyboard types (number, email, tel)
   - Large touch targets (minimum 44pt)
   - Avoid horizontal scrolling
   - Single-column layouts

---

## Permission & Access Control UX

### Permission States

```
1. AUTHENTICATED (Logged In)
2. VERIFIED (Phone verified)
3. CUSTOMER (Regular user)
4. VENDOR (Service provider)
5. ADMIN (Platform administrator)
```

### Permission-Based UI States

#### Not Logged In

```
┌─────────────────────────────────┐
│  10-Day Premium Umrah           │
│  SAR 5,999 per person           │
│                                 │
│  [Book Now - Sign In Required] │
│  🔒                             │
└─────────────────────────────────┘

On Click:
┌─────────────────────────────────┐
│  Sign in to book this package   │
│                                 │
│  Creating an account is quick   │
│  and secure.                    │
│                                 │
│  [Sign In] [Register]           │
│                                 │
│  [✕ Continue Browsing]          │
└─────────────────────────────────┘
```

#### Logged In, Not Verified

```
┌─────────────────────────────────┐
│  ⚠️ Verify Your Phone           │
│                                 │
│  To book packages, please       │
│  verify your phone number.      │
│                                 │
│  [Verify Now]                   │
│                                 │
│  We'll send a code to:          │
│  +966 5XX XXX XXXX              │
└─────────────────────────────────┘
```

#### Vendor Trying to Access Customer Features

```
┌─────────────────────────────────┐
│  ℹ️ Vendor Account              │
│                                 │
│  This feature is for customers  │
│  only. Vendors cannot book      │
│  packages.                      │
│                                 │
│  [Go to Vendor Dashboard]       │
│                                 │
│  Need a customer account?       │
│  [Create Customer Account]      │
└─────────────────────────────────┘
```

#### Customer Trying to Access Vendor Features

```
┌─────────────────────────────────┐
│  🏢 Become a Vendor             │
│                                 │
│  This feature is for registered │
│  vendors only.                  │
│                                 │
│  Interested in listing your     │
│  packages on Rahlet Umrah?      │
│                                 │
│  [Apply to Become a Vendor]     │
│                                 │
│  [✕ Go Back]                    │
└─────────────────────────────────┘
```

#### Vendor Not Yet Approved

```
┌─────────────────────────────────┐
│  Vendor Dashboard               │
├─────────────────────────────────┤
│  ⏳ Account Under Review        │
│                                 │
│  Your vendor application is     │
│  being reviewed by our team.    │
│                                 │
│  Status: Pending Approval       │
│  Submitted: Nov 10, 2026        │
│  Est. Review Time: 2-3 days     │
│                                 │
│  While you wait:                │
│  • [Prepare Your Packages]      │
│  • [Upload Documents]           │
│  • [Read Vendor Guide]          │
│                                 │
│  Questions? [Contact Support]   │
└─────────────────────────────────┘

Features Disabled:
- ❌ Create/Publish Packages (grayed out)
- ✅ View Dashboard (read-only)
- ✅ Edit Profile
- ❌ Manage Bookings (none yet)
```

#### Vendor Suspended

```
┌─────────────────────────────────┐
│  🚫 Account Suspended           │
│                                 │
│  Your vendor account has been   │
│  temporarily suspended.         │
│                                 │
│  Reason: License expired        │
│  Suspended on: Nov 15, 2026     │
│                                 │
│  To reactivate your account:    │
│  1. Upload renewed license      │
│  2. Contact support for review  │
│                                 │
│  [Upload License]               │
│  [Contact Support]              │
│                                 │
│  All your packages are now      │
│  hidden from customers.         │
└─────────────────────────────────┘
```

### Race Condition UX Patterns

#### Booking Race Condition

```
Scenario: User A and User B try to book last seat simultaneously

User A sees:
┌─────────────────────────────────┐
│  ⚠️ Package Availability        │
│     Changed                     │
│                                 │
│  This package just became       │
│  fully booked.                  │
│                                 │
│  Would you like to:             │
│  • [Join Waitlist]              │
│  • [See Similar Packages]       │
│  • [Pick Different Dates]       │
│                                 │
│  We've saved your traveler      │
│  information for next booking.  │
└─────────────────────────────────┘

User B sees:
┌─────────────────────────────────┐
│  ✅ Booking Confirmed           │
│                                 │
│  You secured the last seat!     │
│  Reference: #RAHLET-00123       │
└─────────────────────────────────┘
```

#### Session Timeout During Booking

```
┌─────────────────────────────────┐
│  ⏱️ Session Expiring Soon       │
│                                 │
│  Your booking reservation will  │
│  expire in 2:30 minutes.        │
│                                 │
│  [Extend Time (+5 min)]         │
│  [Complete Booking Now]         │
│                                 │
│  Progress saved: Step 3 of 4    │
└─────────────────────────────────┘

After expiration:
┌─────────────────────────────────┐
│  ⏱️ Reservation Expired         │
│                                 │
│  Your booking reservation has   │
│  expired to allow others to     │
│  book this package.             │
│                                 │
│  Don't worry - we saved your    │
│  information!                   │
│                                 │
│  [Start New Booking]            │
│  (Info auto-filled)             │
└─────────────────────────────────┘
```

#### Vendor Updates Package During User Booking

```
User in Step 3 of booking:
┌─────────────────────────────────┐
│  ℹ️ Package Updated             │
│                                 │
│  The vendor has updated this    │
│  package's details.             │
│                                 │
│  Changes:                       │
│  • Price: SAR 5,999 → 5,499    │
│  • Available seats: 5 → 8       │
│                                 │
│  [Continue with New Price]      │
│  [Cancel Booking]               │
│                                 │
│  Your entered information is    │
│  saved.                         │
└─────────────────────────────────┘
```

#### Payment Processing Race

```
During payment:
┌─────────────────────────────────┐
│  Processing Payment...          │
│                                 │
│  ●●● Please wait ●●●           │
│                                 │
│  Do not close this window or    │
│  press back.                    │
│                                 │
│  This may take up to 30 seconds │
└─────────────────────────────────┘

If duplicate payment attempt:
┌─────────────────────────────────┐
│  ⚠️ Payment In Progress         │
│                                 │
│  A payment for this booking is  │
│  already being processed.       │
│                                 │
│  Please wait for confirmation   │
│  before trying again.           │
│                                 │
│  [View Payment Status]          │
└─────────────────────────────────┘
```

### Permission-Based Feature Access Matrix

| Feature              | Guest         | Logged In       | Verified | Customer         | Vendor                | Admin |
| -------------------- | ------------- | --------------- | -------- | ---------------- | --------------------- | ----- |
| Browse Packages      | ✅            | ✅              | ✅       | ✅               | ✅                    | ✅    |
| View Package Details | ✅            | ✅              | ✅       | ✅               | ✅                    | ✅    |
| Save Favorites       | ❌ Show login | ✅              | ✅       | ✅               | ❌ Wrong account type | ✅    |
| Start Booking        | ❌ Show login | ❌ Verify first | ✅       | ✅               | ❌ Wrong account type | ✅    |
| Complete Payment     | ❌            | ❌              | ✅       | ✅               | ❌                    | ✅    |
| View My Bookings     | ❌            | ❌              | ✅       | ✅               | ❌                    | ✅    |
| Create Package       | ❌            | ❌              | ❌       | ❌ Become vendor | ⏳ If approved        | ✅    |
| Manage Bookings      | ❌            | ❌              | ❌       | ❌               | ✅                    | ✅    |
| Approve Vendors      | ❌            | ❌              | ❌       | ❌               | ❌                    | ✅    |

---

## Accessibility & Inclusive Design

### Age-Appropriate Design

#### For Younger Users (25-40)

- Modern, clean interfaces
- Fast interactions
- Social sharing features
- Mobile-first approach

#### For Older Users (50-70+)

- Larger font sizes (minimum 16px body text)
- High contrast ratios (WCAG AAA: 7:1)
- Simplified navigation
- Clear, descriptive labels
- Avoid reliance on icons alone
- Provide phone support prominently

### WCAG 2.1 AA Compliance

#### Visual Design

- Contrast ratio: 4.5:1 for normal text
- Contrast ratio: 3:1 for large text (18pt+)
- Text resizable up to 200%
- No information conveyed by color alone

#### Keyboard Navigation

- All interactive elements keyboard accessible
- Visible focus indicators
- Logical tab order
- Skip navigation links

#### Screen Reader Support

- Semantic HTML (proper headings)
- ARIA labels for custom components
- Alt text for all images
- Form labels properly associated

#### Touch Targets

- Minimum 44x44pt touch targets
- Adequate spacing between buttons
- No tiny checkboxes or radio buttons

### Right-to-Left (RTL) Support

```
English (LTR):
┌─────────────────────────────────┐
│ [≡] Rahlet Umrah    [🔔] [👤]  │
│                                 │
│  Featured Packages →            │
└─────────────────────────────────┘

Arabic (RTL):
┌─────────────────────────────────┐
│  [👤] [🔔]    رحلة عمرة [≡]    │
│                                 │
│            ← الباقات المميزة   │
└─────────────────────────────────┘
```

**RTL Considerations:**

- Mirror layout (not just flip text)
- Icons position flipped
- Progress bars flow right-to-left
- Proper Arabic typography
- Date formats (Hijri calendar support)

### Offline Functionality

**Critical Offline Features:**

- View saved packages
- Access booking confirmations
- Contact vendor (queued until online)
- View booking timeline
- Emergency contact numbers

**Offline UI:**

```
┌─────────────────────────────────┐
│  ⚠️ You're Offline              │
│                                 │
│  Some features are limited      │
│  while offline.                 │
│                                 │
│  Available:                     │
│  ✅ View saved packages         │
│  ✅ View your bookings          │
│  ✅ Emergency contacts          │
│                                 │
│  Unavailable:                   │
│  ❌ Search new packages         │
│  ❌ Make new bookings           │
│  ❌ Process payments            │
│                                 │
│  [Dismiss]                      │
└─────────────────────────────────┘
```

---

## Visual Design System

### Color Palette

```
Primary Colors:
──────────────
🟢 Primary Green:    #00704A (Islamic heritage, trust)
🟢 Light Green:      #E8F5E9 (backgrounds, highlights)
🟢 Dark Green:       #004D33 (headers, emphasis)

Secondary Colors:
────────────────
🟡 Gold/Warning:     #DAA520 (premium features, attention)
🔵 Info Blue:        #2196F3 (informational messages)
🔴 Error Red:        #D32F2F (errors, cancellations)
⚪ Success:          #4CAF50 (confirmations)

Neutral Colors:
───────────────
⬜ White:            #FFFFFF (backgrounds)
◼️ Black:            #000000 (text)
⬛ Dark Gray:        #333333 (body text)
◻️ Medium Gray:      #757575 (secondary text)
◽ Light Gray:       #F5F5F5 (dividers, borders)
```

### Typography

```
Arabic Font:
──────────────
Family: Dubai, Noto Sans Arabic, sans-serif
Weights: Regular (400), Medium (500), Bold (700)

English Font:
─────────────
Family: Inter, SF Pro Display, -apple-system, sans-serif
Weights: Regular (400), Medium (500), Bold (700)

Font Sizes:
───────────
Display:     32px / 2rem (Hero titles)
H1:          28px / 1.75rem (Page titles)
H2:          24px / 1.5rem (Section headers)
H3:          20px / 1.25rem (Sub-sections)
Body:        16px / 1rem (Default text)
Small:       14px / 0.875rem (Captions)
Tiny:        12px / 0.75rem (Labels)

Line Heights:
─────────────
Display:     1.2
Headings:    1.3
Body:        1.6
Small:       1.4
```

### Spacing System

```
Based on 8px grid:

4px   - Tight spacing (icon padding)
8px   - Base unit
16px  - Default spacing between elements
24px  - Section spacing
32px  - Large section spacing
48px  - Major section breaks
64px  - Hero section padding
```

### Component Library

#### Buttons

```
Primary Button:
┌──────────────────┐
│   Book Now      │  Green background, white text
└──────────────────┘

Secondary Button:
┌──────────────────┐
│  View Details    │  White background, green border
└──────────────────┘

Text Button:
[Cancel]            No background, green text

Disabled Button:
┌──────────────────┐
│   Book Now      │  Gray background, gray text
└──────────────────┘  + cursor: not-allowed

States:
- Default
- Hover (darker shade)
- Active (pressed state)
- Disabled (grayed out)
- Loading (spinner + disabled)
```

#### Cards

```
Package Card:
┌────────────────────────┐
│  [Image]               │
│  ┌──────────────────┐ │
│  │ Package Name     │ │
│  │ ⭐ 4.8 (127)    │ │
│  │ SAR 5,999        │ │
│  │ [❤] [View]      │ │
│  └──────────────────┘ │
└────────────────────────┘

Elevation: 2px shadow
Border-radius: 8px
Padding: 16px
Border: 1px solid #E0E0E0
```

#### Form Inputs

```
Text Input:
┌────────────────────────┐
│ Enter your name        │  Label above
└────────────────────────┘  Placeholder inside

With Value:
┌────────────────────────┐
│ Ahmed Al-Rashid        │  Dark text
└────────────────────────┘

Error State:
┌────────────────────────┐
│ Ahmed Al-Rashid        │  Red border
└────────────────────────┘
⚠️ Please enter a valid name

Success State:
┌────────────────────────┐
│ Ahmed Al-Rashid       ✓│  Green checkmark
└────────────────────────┘
```

#### Status Badges

```
🟢 Confirmed    Green background
🟡 Pending      Yellow background
🔴 Cancelled    Red background
⚪ Completed    Gray background
🔵 Processing   Blue background
```

### Icons

```
Icon Set: Material Icons / Custom Islamic Icons

Size Options:
- Small: 16px
- Medium: 24px (default)
- Large: 32px

Common Icons:
🏠 Home
🔍 Search
📦 Package
📋 Booking
💰 Payment
⭐ Rating
❤️ Favorite
🔔 Notification
👤 Profile
⚙️ Settings
🕌 Mosque (custom)
🧳 Luggage
✈️ Flight
🏨 Hotel
```

---

## Interactive Prototypes & Wireframes

### Mobile App Flow Prototype

```
USER JOURNEY: First-Time Booking

Screen 1: Welcome
↓ [Continue with Phone]
Screen 2: Phone Entry
↓ [Send OTP]
Screen 3: OTP Verification
↓ [Verify]
Screen 4: Name Entry
↓ [Complete]
Screen 5: Home Screen
↓ [Browse Packages]
Screen 6: Package Listing
↓ [Select Package]
Screen 7: Package Details
↓ [Book Now]
Screen 8: Booking Step 1 (Travelers)
↓ [Continue]
Screen 9: Booking Step 2 (Details)
↓ [Continue]
Screen 10: Booking Step 3 (Contact)
↓ [Continue]
Screen 11: Booking Step 4 (Review)
↓ [Proceed to Payment]
Screen 12: Payment
↓ [Pay]
Screen 13: Processing
↓ [Auto-advance]
Screen 14: Success + Confirmation
```

### Vendor Dashboard Flow

```
VENDOR JOURNEY: Creating First Package

Screen 1: Dashboard (Empty State)
↓ [Create First Package]
Screen 2: Package Form Step 1 (Basic Info)
↓ [Continue]
Screen 3: Package Form Step 2 (Pricing)
↓ [Continue]
Screen 4: Package Form Step 3 (Services)
↓ [Continue]
Screen 5: Package Form Step 4 (Gallery)
↓ [Continue]
Screen 6: Package Form Step 5 (Review)
↓ [Publish]
Screen 7: Success Message
↓ [View Package]
Screen 8: Package Detail (Vendor View)
```

### Wireframe Annotations

**Key Interaction Points:**

1. **Home Screen**
   - Search bar: Tap to expand, show recent searches
   - Package cards: Tap to view details, heart to favorite
   - Pull-to-refresh: Updates featured packages

2. **Package Details**
   - Image gallery: Swipe horizontally, pinch to zoom
   - Tabs: Swipe or tap to switch
   - Sticky CTA: Always visible at bottom

3. **Booking Flow**
   - Progress bar: Visual indicator, tappable to jump back
   - Form fields: Auto-advance on completion
   - Save draft: Auto-save every 30 seconds

4. **Vendor Dashboard**
   - Sidebar: Collapsible on mobile
   - Bulk actions: Select multiple, action bar appears
   - Inline editing: Click to edit, ESC to cancel

---

## Implementation Guidelines

### Design Handoff Checklist

- [ ] All screens designed in Figma/Adobe XD
- [ ] Mobile (375px, 414px) and Tablet (768px) breakpoints
- [ ] Desktop (1440px) and large desktop (1920px)
- [ ] Dark mode variants (optional Phase 2)
- [ ] All component states documented
- [ ] Animation specifications (timing, easing)
- [ ] Micro-interactions defined
- [ ] Error states for all forms
- [ ] Empty states for all lists
- [ ] Loading states for all async actions
- [ ] Accessibility annotations
- [ ] RTL variants for Arabic
- [ ] Design tokens exported (colors, spacing, typography)

### Development Best Practices

1. **Component-Based Architecture**
   - Reusable UI components
   - Atomic design principles
   - Storybook for component library

2. **Responsive Design**
   - Mobile-first approach
   - Fluid typography
   - Flexible grid system
   - Touch-friendly targets

3. **Performance Optimization**
   - Lazy load images
   - Code splitting
   - Optimize bundle size
   - Skeleton screens during load

4. **Testing Strategy**
   - Unit tests for components
   - Integration tests for flows
   - Accessibility testing
   - Cross-browser testing
   - Device testing (iOS, Android)

### Design QA Checklist

- [ ] All fonts loaded correctly
- [ ] Colors match design system
- [ ] Spacing consistent throughout
- [ ] Animations smooth (60fps)
- [ ] Touch targets minimum 44x44pt
- [ ] Text readable (contrast ratios)
- [ ] Loading states implemented
- [ ] Error messages helpful
- [ ] Success feedback clear
- [ ] Navigation intuitive
- [ ] Forms validated properly
- [ ] Keyboard navigation works
- [ ] Screen reader compatible
- [ ] RTL layout correct

---

## Conclusion

This UI/UX design plan provides a comprehensive foundation for building the Rahlet Umrah platform with:

- **User-Centric Design**: Focused on simplifying the Umrah booking journey
- **Clear Data Entry**: Step-by-step workflows with validation and helpful guidance
- **Permission Management**: Transparent, helpful UX for permission-denied scenarios
- **Race Condition Handling**: Proactive UI patterns to manage concurrent actions
- **Accessibility**: Inclusive design for users of all abilities and age groups
- **Cultural Sensitivity**: Islamic design patterns, RTL support, prayer times
- **Scalability**: Design system that grows with the platform

The design prioritizes trust, simplicity, and spiritual sensitivity - essential for a platform serving pilgrims on their sacred journey.

---

**Document Prepared:** February 9, 2026  
**For:** Rahlet Umrah Development & Design Team  
**Next Steps:**

1. Create high-fidelity mockups in Figma
2. Build interactive prototypes
3. Conduct user testing with target demographics
4. Iterate based on feedback
5. Begin component library development

**Status:** Ready for Design Phase
