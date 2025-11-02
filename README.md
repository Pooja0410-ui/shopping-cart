
# 🛒 Shopping Cart — Java Web Application

A simple **Shopping Cart Web Application** built using **JSP, Servlets, and MySQL**.  
This project demonstrates CRUD operations, session management, and product handling for an e-commerce-style platform.

---

## 🚀 Features

- 🧍 User Registration & Login  
- 🛍️ Add / Remove Products from Cart  
- 💾 Persistent Data using MySQL Database  
- 🧾 Order Summary Page  
- ⚙️ MVC Architecture (Model–View–Controller)  
- 💻 Built with JSP, Servlets, and Maven  

---

## 🧱 Tech Stack

| Layer | Technology |
|--------|-------------|
| **Frontend** | JSP, HTML, CSS |
| **Backend** | Java Servlets |
| **Database** | MySQL |
| **Build Tool** | Maven |
| **Server** | Apache Tomcat (v8/v9/v10) |
| **IDE** | Eclipse IDE |
| **Version Control** | Git & GitHub |

---

## 🧩 Project Structure

```
Shopping_cart/
│
├── src/main/java/cn/tectetorial/     # Java Servlets and business logic
├── WebContent/                       # JSP files, CSS, JS, WEB-INF/web.xml
├── target/                           # Compiled class files (auto-generated)
│
├── pom.xml                           # Maven dependencies configuration
├── .classpath / .project             # Eclipse IDE metadata
└── README.md                         # Project documentation
```

---

## 🧱 Dependencies (pom.xml)

**Key dependencies used in the project:**

```xml
<dependencies>
    <!-- Servlet API -->
    <dependency>
        <groupId>javax.servlet</groupId>
        <artifactId>javax.servlet-api</artifactId>
        <version>4.0.1</version>
        <scope>provided</scope>
    </dependency>

    <!-- JSP API -->
    <dependency>
        <groupId>javax.servlet.jsp</groupId>
        <artifactId>javax.servlet.jsp-api</artifactId>
        <version>2.3.3</version>
        <scope>provided</scope>
    </dependency>

    <!-- MySQL Connector -->
    <dependency>
        <groupId>mysql</groupId>
        <artifactId>mysql-connector-java</artifactId>
        <version>8.0.33</version>
    </dependency>

    <!-- JSTL Tag Library -->
    <dependency>
        <groupId>javax.servlet</groupId>
        <artifactId>jstl</artifactId>
        <version>1.2</version>
    </dependency>
</dependencies>
```

---

## ⚙️ Setup Instructions

1. **Clone the repository**
   ```bash
   git clone https://github.com/Pooja0410-ui/shopping-cart.git
   ```

2. **Open in Eclipse IDE**

3. **Configure Tomcat Server**  
   - Go to `Run > Run Configurations > Server`  
   - Add Apache Tomcat (v8/v9/v10)

4. **Create Database in MySQL**
   ```sql
   CREATE DATABASE shopping_cart;
   USE shopping_cart;
   ```

5. **Update Database Configuration**  
   - In your DAO or DB connection file, update:
     ```java
     String url = "jdbc:mysql://localhost:3306/shopping_cart";
     String username = "root";
     String password = "your_password";
     ```

6. **Build Project using Maven**
   ```bash
   mvn clean install
   ```

7. **Run on Tomcat Server**  
   Access the app at 👉 `http://localhost:8080/Shopping_cart`

---


---

## 👩‍💻 Author

**Pooja**  
📧 [GitHub Profile](https://github.com/Pooja0410-ui)
💡 Java Full Stack Developer | Passionate about Web Technologies

---

✅ *This project is created for learning purposes — JSP, Servlets, and Maven Web Development.*

