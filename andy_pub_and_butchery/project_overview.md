# Project Overview: Andy's Pub & Butchery System

## Project Structure & Main Apps

- **andysystem/**: Main Django project folder.



- **core/**: Central app for shared logic, inventory, and admin features.
- **inventory/**: Handles product management, analytics, and stock tracking.
- **orders/**: Manages customer orders, order status, and order history.
- **pos/**: Point of Sale system for processing sales and updating inventory.
- **crm/**: Customer Relationship Management, tracks customer data and feedback.
- **events/**: Event and ticketing management (bookings, ticket types, availability).
- **delivery/**: Delivery management, route optimization, and delivery status.
- **sales/**, **security/**, **reports/**: Additional business logic, reporting, and security.

## Key Features by App

### Inventory
- Product CRUD (Create, Read, Update, Delete)
- Real-time analytics dashboard (total stock, stock value, low/critical/out-of-stock)
- Search, filter, and restock actions
- Alerts for low/critical stock

### POS
- Sales processing (pub and butchery)
- Supports multiple payment methods
- Automatically updates inventory after sales
- Handles weight-based pricing for butchery items

### Orders
- Tracks customer orders from initiation to completion
- Supports custom and braai orders
- Real-time order status updates

### Events
- Online event booking and ticketing
- Prevents double bookings
- Manages ticket types and seating

### Delivery
- Tracks deliveries and updates status
- Route optimization for rural areas
- Scheduling and mobile support for staff

### CRM
- Collects and analyzes customer data
- Tracks purchasing behavior
- Sends promotions and manages feedback

## Functional Requirements Mapping

- All analytics cards in inventory use live backend data: `total_stock`, `total_stock_value`, `low_stock_count`, `critical_stock_count`, `out_of_stock_count`.
- POS and inventory are integrated: sales update stock in real time.
- Order, event, and delivery management are modular and extensible.
- Security and reporting are handled in dedicated apps.

## How to Test
- Add/edit/delete products in inventory to see analytics update.
- Place sales via POS to see inventory decrease.
- Create orders, events, and deliveries to test workflow.
- Use Django admin (create a superuser) for full access.

## Next Steps
- Expand documentation for each app (usage, API, admin).
- Add screenshots and user stories for each workflow.
- Ensure all requirements are covered in user and developer docs.

---
This file provides a high-level overview. For detailed usage, see the README, user manual, and in-app documentation.
