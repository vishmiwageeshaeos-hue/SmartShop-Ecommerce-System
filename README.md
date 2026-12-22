# SmartShop — Demo E-commerce Web Application

A responsive PHP + MySQL online-store demo created as a learning and software-quality-assurance portfolio project.

## Features
- Customer registration and login (passwords hashed with PHP password_hash)
- Product catalogue, search and category filtering
- Session-based shopping cart and quantity updates
- Demo checkout with stock validation and database transaction
- Customer order history
- Admin product catalogue view and add-product function

> Local demonstration only. Checkout does not process real payments. Do not deploy with default local database credentials or without additional production security review.

## Run on macOS with XAMPP
1. Copy the `SmartShop` folder into `/Applications/XAMPP/htdocs/`.
2. Open XAMPP and start **Apache** and **MySQL**.
3. Open `http://localhost/phpmyadmin`.
4. Choose **Import**, select `SmartShop/database.sql`, and run it.
5. Check `config/database.php` for your local MySQL username/password. XAMPP commonly uses `root` with a blank password locally.
6. Open `http://localhost/SmartShop/`.
7. Register a customer account and test shopping/cart/checkout.

## Create an admin account locally
1. Register through the website.
2. In phpMyAdmin, select the `smartshop` database and run this query, replacing the email with your registered email:
```sql
UPDATE users SET role='admin' WHERE email='your-email@example.com';
```
3. Log out and log in again. The Admin link will appear.

## Manual QA checklist
| ID | Test | Expected result |
|---|---|---|
| TC01 | Register with valid details | Account is created |
| TC02 | Register with invalid email | Input is rejected |
| TC03 | Log in with valid credentials | User reaches the shop |
| TC04 | Log in with incorrect password | Error message appears |
| TC05 | Search for “watch” | Matching product appears |
| TC06 | Add a product to cart | Cart count and subtotal update |
| TC07 | Change cart quantity | Total reflects the new quantity |
| TC08 | Checkout while logged in | Demo order is stored and stock decreases |
| TC09 | Open orders while logged out | User is redirected to login |
| TC10 | Open admin page as a customer | Access is denied |

## GitHub upload
Create a new **public** repository named `smartshop-ecommerce-web-app` under the intended GitHub account. Upload the contents of this folder (not the ZIP file) and keep `README.md` at the repository root. Do not commit real passwords or customer data.
## Screenshots

### SmartShop Homepage

![Homepage](home%20page.jpeg)

![Homepage View 2](home%20page%202.jpeg)

![Homepage View 3](home%20page%203.jpeg)
