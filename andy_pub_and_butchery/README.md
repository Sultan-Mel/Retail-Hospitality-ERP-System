# Andy's Pub & Butchery Management System

A comprehensive Django-based business management system for Andy's Pub & Butchery, combining pub operations, butchery services, and customer relationship management.

## 🏪 Overview

Andy's Pub & Butchery is a full-service establishment offering:
- **Pub Services**: Drinks, pub food, and entertainment
- **Butchery Services**: Fresh meat sales with weight-based pricing
- **Event Management**: Booking system for special events
- **Delivery Services**: Local delivery with route optimization

## 🏗️ System Architecture

### Core Technologies
- **Framework**: Django 5.1+ (Python 3.13 compatible)
- **Database**: PostgreSQL (production) / SQLite (development)
- **Frontend**: Django Templates with Bootstrap
- **API**: Django REST Framework
- **Authentication**: Django's built-in auth system with role-based access

### Key Dependencies
- `psycopg2-binary` - PostgreSQL adapter
- `djangorestframework` - REST API framework
- `django-cors-headers` - CORS handling
- `Pillow` - Image processing
- `redis` - Caching (optional)

## 📁 Project Structure

```
andysystem/
├── andysystem/           # Main Django project
│   ├── settings.py      # Django settings
│   ├── urls.py         # Main URL configuration
│   └── wsgi.py         # WSGI application
├── core/                # Shared logic and admin features
├── inventory/           # Product management and stock tracking
├── orders/             # Order management system
├── pos/                # Point of Sale system
├── crm/                # Customer Relationship Management
├── events/             # Event booking and ticketing
├── delivery/           # Delivery management
├── sales/              # Sales analytics and reporting
├── security/           # Security and access control
├── reports/            # Business reporting
├── static/             # Static files (CSS, JS, images)
├── templates/          # HTML templates
├── media/              # User-uploaded files
└── requirements.txt    # Python dependencies
```

## 🎯 Core Features

### 1. **Inventory Management**
- **Product CRUD**: Create, read, update, delete products
- **Stock Tracking**: Real-time inventory levels with alerts
- **Product Types**: Meat, pub drinks, pub food, sides, condiments
- **Weight-based Pricing**: Special pricing for butchery items
- **Stock Alerts**: Low stock and critical stock notifications

### 2. **Point of Sale (POS)**
- **Sales Processing**: Handle pub and butchery sales
- **Payment Methods**: Cash, card, mobile payments
- **Inventory Updates**: Automatic stock reduction after sales
- **Receipt Generation**: Professional receipts with order details

### 3. **Order Management**
- **Order Types**: Dine-in, takeaway, delivery, events
- **Order Status Tracking**: Pending → Confirmed → Preparing → Ready → Delivered
- **Priority Levels**: Normal, High, Urgent orders
- **Customer Information**: Name, phone, email, delivery address
- **Special Instructions**: Custom order requirements

### 4. **Customer Relationship Management (CRM)**
- **Customer Profiles**: Basic customer information tracking
- **Feedback System**: Customer reviews and ratings
- **Interaction History**: Track customer communications
- **Promotions Management**: Active promotions and discounts
- **Analytics Dashboard**: Customer insights and statistics

### 5. **Event Management**
- **Event Booking**: Online booking system
- **Ticket Types**: Different pricing tiers
- **Availability Management**: Prevent double bookings
- **Event Calendar**: Schedule and capacity management

### 6. **Delivery Management**
- **Route Optimization**: Efficient delivery routing
- **Status Tracking**: Real-time delivery updates
- **Rural Area Support**: Specialized routing for local areas
- **Mobile Access**: Delivery staff mobile interface

### 7. **Reporting & Analytics**
- **Sales Reports**: Daily, weekly, monthly sales data
- **Inventory Reports**: Stock levels and usage patterns
- **Customer Reports**: Customer behavior and preferences
- **Financial Reports**: Revenue, profit, and cost analysis

## 👥 User Roles & Permissions

### System Roles
- **Admin**: Full system access, user management, system configuration
- **Manager**: Business operations, reporting, inventory management, staff oversight
- **Cashier**: POS operations, basic order management, customer transactions
- **Kitchen Staff**: Order preparation, cooking instructions, status updates
- **Delivery Staff**: Delivery management, route tracking, delivery status updates

### Role-Based Dashboards
Each role gets a customized dashboard with relevant features:

#### Admin Dashboard
- Complete system overview with all metrics
- User management and role assignments
- Full access to all business operations
- System configuration and settings

#### Manager Dashboard
- Business analytics and reporting
- Inventory management and restocking
- Order oversight and status monitoring
- Event management and delivery coordination

#### Cashier Dashboard
- Point of Sale (POS) system access
- Order creation and processing
- Today's sales summary
- Event viewing and customer service

#### Kitchen Staff Dashboard
- Pending orders queue
- Order preparation status updates
- Cooking instructions and special requests
- Real-time order status tracking

#### Delivery Staff Dashboard
- Assigned deliveries with status updates
- Available deliveries for claiming
- Route optimization and delivery tracking
- Customer contact information

### Access Control
- **Secure Authentication**: Django's built-in auth system with role-based access
- **Permission-Based Features**: Each dashboard shows only relevant functions
- **Session Security**: Secure session handling and CSRF protection
- **Audit Logging**: User actions are tracked for security

### Testing Role-Based Access

Test users have been created for each role (password: `test123`):

```bash
# Test Users Created:
- test_admin / test123 (Admin)
- test_manager / test123 (Manager)  
- test_cashier / test123 (Cashier)
- test_kitchen / test123 (Kitchen Staff)
- test_delivery / test123 (Delivery Staff)
```

**To test role-based dashboards:**
1. Visit http://127.0.0.1:8000/login/
2. Login with different test users
3. Observe how each role gets different dashboard content and access levels

## 🚀 Getting Started

### Prerequisites
- Python 3.13+
- PostgreSQL (recommended) or SQLite
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd andysystem
   ```

2. **Create virtual environment**
   ```bash
   python -m venv env
   source env/bin/activate  # On Windows: env\Scripts\activate
   ```

3. **Install dependencies**
   ```bash
   pip install -r requirements.txt
   ```

4. **Database setup**
   ```bash
   python manage.py migrate
   ```

5. **Create superuser**
   ```bash
   python manage.py createsuperuser
   ```

6. **Run development server**
   ```bash
   python manage.py runserver
   ```

6. **Access the application**
   - Main site: http://127.0.0.1:8000/
   - Admin panel: http://127.0.0.1:8000/admin/

7. **Test Role-Based Access**
   - Login with test users to see different dashboards:
     - `test_admin` / `test123` (Full system access)
     - `test_manager` / `test123` (Management features)
     - `test_cashier` / `test123` (POS and orders)
     - `test_kitchen` / `test123` (Kitchen operations)
     - `test_delivery` / `test123` (Delivery management)

## 🔧 Configuration

### Environment Variables
Create a `.env` file in the project root:

```env
SECRET_KEY=your-secret-key-here
DEBUG=True
ALLOWED_HOSTS=localhost,127.0.0.1
DATABASE_URL=postgresql://user:password@localhost:5432/andysystem
REDIS_URL=redis://localhost:6379/1
```

### Database Configuration
The system supports multiple database backends:
- **PostgreSQL** (recommended for production)
- **SQLite** (development default)
- **MySQL** (alternative option)

## 📊 Data Models

### Key Entities

#### Product
- Name, type, description
- Pricing (fixed or weight-based)
- Stock levels and thresholds
- Active status

#### Order (BraaiOrder)
- Customer information
- Product and quantity
- Order type and status
- Payment and delivery details

#### Customer
- Contact information
- Purchase history
- Loyalty program data
- Communication preferences

#### Event
- Event details and capacity
- Ticket types and pricing
- Booking management

## 🔐 Security Features

- **Authentication**: Secure login/logout system
- **Authorization**: Role-based access control
- **CSRF Protection**: Cross-site request forgery prevention
- **SQL Injection Prevention**: Django ORM protection
- **XSS Protection**: Template escaping
- **Session Security**: Secure session handling

## 📈 Business Logic

### Order Processing Flow
1. **Order Creation**: Customer places order via POS or online
2. **Payment Processing**: Multiple payment method support
3. **Inventory Update**: Automatic stock reduction
4. **Status Tracking**: Real-time order status updates
5. **Delivery Coordination**: Route optimization and tracking

### Inventory Management
- **Stock Alerts**: Automatic notifications for low stock
- **Restocking**: Easy restock functionality
- **Analytics**: Stock usage patterns and trends
- **Reporting**: Comprehensive inventory reports

## 🧪 Testing

Run the test suite:
```bash
python manage.py test
```

## 🚀 Deployment

### Production Checklist
- [ ] Set `DEBUG = False`
- [ ] Configure production database
- [ ] Set secure `SECRET_KEY`
- [ ] Configure static file serving
- [ ] Set up proper logging
- [ ] Configure email settings
- [ ] Set up monitoring and backups

### Deployment Options
- **Heroku**: Easy Django deployment
- **AWS**: Scalable cloud infrastructure
- **DigitalOcean**: Cost-effective VPS hosting
- **Docker**: Containerized deployment

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📝 License

This project is proprietary software for Andy's Pub & Butchery.

## 📞 Support

For technical support or questions:
- Check the documentation
- Review the code comments
- Contact the development team

---

