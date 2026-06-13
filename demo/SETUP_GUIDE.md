# Product Management System - CRUD Application

A modern, full-featured Product Management System with an intuitive UI/UX for Create, Read, Update, and Delete operations.

## Features

✅ **Create Products** - Add new products with detailed information
✅ **Read Products** - View all products in a responsive table with search functionality
✅ **Update Products** - Edit existing product information
✅ **Delete Products** - Remove products with confirmation
✅ **Search** - Search products by name in real-time
✅ **Filter by Category** - Organize products by categories
✅ **Responsive Design** - Works seamlessly on desktop, tablet, and mobile devices
✅ **Beautiful UI** - Modern gradient design with smooth animations

## Tech Stack

- **Backend**: Spring Boot 3.5.15
- **Database**: MySQL
- **Frontend**: Thymeleaf, HTML5, CSS3
- **Build Tool**: Maven
- **Java Version**: 17

## Project Structure

```
src/
├── main/
│   ├── java/com/example/demo/
│   │   ├── model/
│   │   │   └── Product.java              # Product entity model
│   │   ├── repository/
│   │   │   └── ProductRepository.java    # Data access layer
│   │   ├── service/
│   │   │   └── ProductService.java       # Business logic layer
│   │   ├── controller/
│   │   │   └── ProductController.java    # Web controller
│   │   └── DemoApplication.java          # Main application class
│   └── resources/
│       ├── templates/products/
│       │   ├── list.html                 # Product list view
│       │   ├── form.html                 # Create/Edit form
│       │   └── details.html              # Product details view
│       └── application.properties        # Application configuration
└── test/
    └── java/com/example/demo/
        └── DemoApplicationTests.java
```

## Prerequisites

- Java 17 or higher
- MySQL Server 5.7 or higher
- Maven 3.6+
- Git

## Setup Instructions

### 1. Clone the Repository
```bash
cd "c:\Users\admin\Desktop\Thered file\demo"
```

### 2. Create the Database

Open MySQL command line or MySQL Workbench and execute the SQL script:

```bash
mysql -u root -p < database-schema.sql
```

Or if you prefer to manually create:
```sql
CREATE DATABASE product_db;
USE product_db;

CREATE TABLE products (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description LONGTEXT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    quantity INT NOT NULL DEFAULT 0,
    category VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
```

### 3. Configure Database Connection

Edit `src/main/resources/application.properties`:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/product_db
spring.datasource.username=root
spring.datasource.password=YOUR_PASSWORD
```

### 4. Build the Project

```bash
mvn clean install
```

Or using the provided script:
```bash
mvnw.cmd clean install
```

### 5. Run the Application

```bash
mvn spring-boot:run
```

Or:
```bash
mvnw.cmd spring-boot:run
```

The application will start on `http://localhost:8080`

## Usage Guide

### Home Page
Navigate to `http://localhost:8080/products` to see the product list.

### View All Products
- All products are displayed in a responsive table
- Color-coded stock status (Green = High, Orange = Medium, Red = Low)
- Quick action buttons for View, Edit, and Delete

### Create a Product
1. Click the **"➕ Add Product"** button
2. Fill in all required fields:
   - Product Name
   - Category (Electronics, Clothing, Food & Beverages, Home & Garden, Books, Sports, Other)
   - Price
   - Quantity
   - Description
3. Click **"✅ Create Product"** button

### View Product Details
1. Click the **"👁️ View"** button on any product row
2. See complete product information including timestamps

### Edit a Product
1. Click the **"✏️ Edit"** button on any product row, OR
2. Go to product details and click **"✏️ Edit Product"**
3. Modify the fields as needed
4. Click **"✅ Update Product"** button

### Delete a Product
1. Click the **"🗑️ Delete"** button on any product row, OR
2. Go to product details and click **"🗑️ Delete Product"**
3. Confirm the deletion in the popup dialog

### Search Products
1. Use the search box in the header
2. Type the product name (partial or full)
3. Click **"🔍 Search"** button
4. Results will be filtered in real-time

## API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/products` | Get all products |
| GET | `/products/{id}` | Get product details |
| GET | `/products/new` | Show create product form |
| POST | `/products` | Create new product |
| GET | `/products/{id}/edit` | Show edit form |
| POST | `/products/{id}` | Update product |
| GET | `/products/{id}/delete` | Delete product |
| GET | `/products/search?query=` | Search products by name |

## Database Schema

### Products Table

```sql
Column Name  | Type          | Description
-------------|---------------|---------------------------
id           | BIGINT        | Primary Key, Auto-increment
name         | VARCHAR(255)  | Product name
description  | LONGTEXT      | Detailed description
price        | DECIMAL(10,2) | Product price
quantity     | INT           | Stock quantity
category     | VARCHAR(100)  | Product category
created_at   | TIMESTAMP     | Creation timestamp
updated_at   | TIMESTAMP     | Last update timestamp
```

## UI Features

### Modern Design
- Gradient color scheme (Purple to Blue)
- Smooth animations and transitions
- Responsive layout for all devices
- Clean and intuitive interface

### User Experience
- Real-time search functionality
- Status indicators for stock levels
- Confirmation dialogs for destructive actions
- Flash messages for user feedback
- Mobile-friendly navigation

### Accessibility
- Clear labels and placeholders
- Keyboard navigation support
- Color-coded status indicators
- ARIA labels where applicable

## Browser Compatibility

- Chrome 90+
- Firefox 88+
- Safari 14+
- Edge 90+
- Mobile browsers (iOS Safari, Chrome Mobile)

## Troubleshooting

### Database Connection Error
**Problem**: `Communications link failure`
- **Solution**: Ensure MySQL is running and credentials are correct in `application.properties`

### Port Already in Use
**Problem**: `Port 8080 is already in use`
- **Solution**: Change the port in `application.properties`:
  ```properties
  server.port=8081
  ```

### Thymeleaf Template Not Found
**Problem**: Template resolution failed
- **Solution**: Ensure template files are in `src/main/resources/templates/products/`

### No Products Displayed
**Problem**: Product table is empty
- **Solution**: Run the database-schema.sql script to populate sample data

## Sample Data

The database includes 8 sample products across different categories:
- Wireless Bluetooth Headphones (Electronics)
- USB-C Charging Cable (Electronics)
- Laptop Stand (Electronics)
- Organic Coffee Beans (Food & Beverages)
- Stainless Steel Water Bottle (Sports)
- Yoga Mat (Sports)
- Desk Lamp with USB Port (Home & Garden)
- Python Programming Book (Books)

## Future Enhancements

- User authentication and authorization
- Product image uploads
- Advanced filtering and sorting
- Product reviews and ratings
- Inventory alerts
- Export to CSV/PDF
- Admin dashboard with analytics

## License

This project is open source and available under the MIT License.

## Support

For issues or questions, please create an issue in the project repository.

---

**Made with ❤️ for efficient product management**
