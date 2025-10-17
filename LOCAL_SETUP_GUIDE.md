# Local Setup Guide - Employee Hierarchy Management System

This guide provides step-by-step instructions for setting up the Employee Hierarchy Management System on your local machine.

## 📋 Prerequisites

### Required Software
- **Java 21** or higher
- **Maven 3.6+** (or use the included Maven wrapper)
- **PostgreSQL 15+** (or use Docker)
- **Git** (for cloning the repository)
- **Web Browser** (Chrome, Firefox, Safari, or Edge)

### Optional Software
- **IDE** (IntelliJ IDEA, Eclipse, or VS Code)
- **Docker Desktop** (for containerized setup)
- **pgAdmin** (for database management)

## 🚀 Quick Setup (Recommended)

### Option 1: Docker Setup (Easiest)
If you have Docker installed, this is the fastest way to get started:

1. **Clone the Repository**
   ```bash
   git clone <your-repository-url>
   cd employeehierarchy
   ```

2. **Start with Docker Compose**
   ```bash
   docker-compose up --build
   ```

3. **Access the Application**
   - Open your browser and go to: `http://localhost:8080`
   - Login with: `admin@epiuse.com` / `admin123`

That's it! The application will be running with a PostgreSQL database.

---

## 🛠️ Manual Setup (Step-by-Step)

### Step 1: Install Java 21

#### Windows
1. **Download Java 21**
   - Go to [Oracle JDK](https://www.oracle.com/java/technologies/downloads/) or [Eclipse Temurin](https://adoptium.net/)
   - Download Java 21 for Windows
   - Run the installer and follow the instructions

2. **Verify Installation**
   ```cmd
   java -version
   javac -version
   ```
   You should see Java version 21.x.x

#### macOS
1. **Using Homebrew (Recommended)**
   ```bash
   brew install openjdk@21
   echo 'export PATH="/opt/homebrew/opt/openjdk@21/bin:$PATH"' >> ~/.zshrc
   source ~/.zshrc
   ```

2. **Verify Installation**
   ```bash
   java -version
   ```

#### Linux (Ubuntu/Debian)
1. **Install Java 21**
   ```bash
   sudo apt update
   sudo apt install openjdk-21-jdk
   ```

2. **Verify Installation**
   ```bash
   java -version
   ```

### Step 2: Install PostgreSQL

#### Windows
1. **Download PostgreSQL**
   - Go to [PostgreSQL Downloads](https://www.postgresql.org/download/windows/)
   - Download PostgreSQL 15+ for Windows
   - Run the installer

2. **During Installation**
   - Remember the password you set for the `postgres` user
   - Note the port (default: 5432)
   - Keep default settings

3. **Verify Installation**
   - Open Command Prompt
   - Run: `psql --version`

#### macOS
1. **Using Homebrew (Recommended)**
   ```bash
   brew install postgresql@15
   brew services start postgresql@15
   ```

2. **Create Database**
   ```bash
   createdb employeehierarchy
   ```

#### Linux (Ubuntu/Debian)
1. **Install PostgreSQL**
   ```bash
   sudo apt update
   sudo apt install postgresql postgresql-contrib
   sudo systemctl start postgresql
   sudo systemctl enable postgresql
   ```

2. **Create Database**
   ```bash
   sudo -u postgres createdb employeehierarchy
   ```

### Step 3: Clone and Setup Project

1. **Clone Repository**
   ```bash
   git clone <your-repository-url>
   cd employeehierarchy
   ```

2. **Verify Maven Wrapper**
   ```bash
   # Windows
   .\mvnw --version
   
   # macOS/Linux
   ./mvnw --version
   ```

### Step 4: Configure Database

1. **Create Database**
   ```sql
   -- Connect to PostgreSQL
   psql -U postgres
   
   -- Create database
   CREATE DATABASE employeehierarchy;
   
   -- Create user (optional)
   CREATE USER app_user WITH PASSWORD 'your_password';
   GRANT ALL PRIVILEGES ON DATABASE employeehierarchy TO app_user;
   
   -- Exit
   \q
   ```

2. **Update Application Properties**
   Edit `src/main/resources/application.properties`:
   ```properties
   # Database Configuration
   spring.datasource.url=jdbc:postgresql://localhost:5432/employeehierarchy
   spring.datasource.username=postgres
   spring.datasource.password=your_postgres_password
   spring.datasource.driver-class-name=org.postgresql.Driver
   
   # JPA Configuration
   spring.jpa.database-platform=org.hibernate.dialect.PostgreSQLDialect
   spring.jpa.hibernate.ddl-auto=update
   spring.jpa.show-sql=true
   
   # Server Configuration
   server.port=8087
   ```

### Step 5: Run the Application

1. **Start the Application**
   ```bash
   # Windows
   .\mvnw spring-boot:run
   
   # macOS/Linux
   ./mvnw spring-boot:run
   ```

2. **Wait for Startup**
   You should see output like:
   ```
   Started EmployeehierarchyApplication in 4.383 seconds
   ```

3. **Access the Application**
   - Open your browser
   - Go to: `http://localhost:8087`
   - You should see the login page

### Step 6: Initial Login

1. **Default Credentials**
   - **Admin**: `admin@epiuse.com` / `admin123`
   - **Manager**: `manager@company.com` / `manager123`
   - **Employee**: `employee@company.com` / `employee123`

2. **Test the Application**
   - Login with admin credentials
   - Verify you can see the employee directory
   - Test adding a new employee
   - Check the hierarchy view

## 🔧 Troubleshooting

### Common Issues and Solutions

#### Java Version Issues
**Problem**: `java.lang.UnsupportedClassVersionError`
**Solution**: 
```bash
# Check Java version
java -version

# If not Java 21, update your JAVA_HOME
# Windows: Set JAVA_HOME environment variable
# macOS/Linux: Update PATH in ~/.bashrc or ~/.zshrc
```

#### PostgreSQL Connection Issues
**Problem**: `Connection refused` or `Authentication failed`
**Solutions**:
1. **Check PostgreSQL is running**
   ```bash
   # Windows
   services.msc # Look for PostgreSQL service
   
   # macOS
   brew services list | grep postgresql
   
   # Linux
   sudo systemctl status postgresql
   ```

2. **Verify connection details**
   ```bash
   psql -h localhost -p 5432 -U postgres -d employeehierarchy
   ```

3. **Check firewall settings**
   - Ensure port 5432 is not blocked
   - Check Windows Firewall or macOS/Linux firewall

#### Port Already in Use
**Problem**: `Port 8087 was already in use`
**Solutions**:
1. **Kill existing process**
   ```bash
   # Find process using port 8087
   netstat -ano | findstr :8087  # Windows
   lsof -i :8087                # macOS/Linux
   
   # Kill the process
   taskkill /PID <process_id> /F  # Windows
   kill -9 <process_id>          # macOS/Linux
   ```

2. **Change port in application.properties**
   ```properties
   server.port=8088
   ```

#### Maven Build Issues
**Problem**: `BUILD FAILURE` or dependency issues
**Solutions**:
1. **Clean and rebuild**
   ```bash
   .\mvnw clean install
   ```

2. **Update dependencies**
   ```bash
   .\mvnw dependency:resolve
   ```

3. **Skip tests if needed**
   ```bash
   .\mvnw spring-boot:run -DskipTests
   ```

### Database Setup Issues

#### Database Doesn't Exist
**Solution**:
```sql
-- Connect to PostgreSQL
psql -U postgres

-- Create database
CREATE DATABASE employeehierarchy;

-- Grant permissions
GRANT ALL PRIVILEGES ON DATABASE employeehierarchy TO postgres;
```

#### Permission Denied
**Solution**:
```sql
-- Connect as postgres user
psql -U postgres

-- Grant permissions
GRANT ALL PRIVILEGES ON DATABASE employeehierarchy TO your_username;
```

## 🎯 Development Setup

### IDE Configuration

#### IntelliJ IDEA
1. **Import Project**
   - Open IntelliJ IDEA
   - File → Open → Select project folder
   - Choose "Import project from external model" → Maven

2. **Configure JDK**
   - File → Project Structure → Project
   - Set Project SDK to Java 21

3. **Run Configuration**
   - Right-click on `EmployeehierarchyApplication.java`
   - Select "Run 'EmployeehierarchyApplication'"

#### VS Code
1. **Install Extensions**
   - Extension Pack for Java
   - Spring Boot Extension Pack
   - PostgreSQL Extension

2. **Open Project**
   - File → Open Folder → Select project folder
   - VS Code will detect Maven project

#### Eclipse
1. **Import Project**
   - File → Import → Existing Maven Projects
   - Select project folder

2. **Configure JDK**
   - Project → Properties → Java Build Path
   - Set Java 21 as the project JDK

### Database Management

#### Using pgAdmin
1. **Install pgAdmin**
   - Download from [pgAdmin.org](https://www.pgadmin.org/)
   - Install and setup

2. **Connect to Database**
   - Host: localhost
   - Port: 5432
   - Database: employeehierarchy
   - Username: postgres
   - Password: your_password

#### Using Command Line
```bash
# Connect to database
psql -h localhost -p 5432 -U postgres -d employeehierarchy

# List tables
\dt

# View table structure
\d employees

# Exit
\q
```

## 📊 Verification Checklist

### ✅ Pre-Setup Checklist
- [ ] Java 21 installed and configured
- [ ] PostgreSQL 15+ installed and running
- [ ] Git installed
- [ ] Web browser available
- [ ] IDE installed (optional)

### ✅ Setup Checklist
- [ ] Repository cloned successfully
- [ ] Database created
- [ ] Application properties configured
- [ ] Application starts without errors
- [ ] Can access `http://localhost:8087`
- [ ] Login page loads correctly

### ✅ Functionality Checklist
- [ ] Can login with admin credentials
- [ ] Employee directory loads
- [ ] Can add new employees
- [ ] Can edit employees
- [ ] Can delete employees
- [ ] Hierarchy view works
- [ ] Search functionality works
- [ ] File upload works (if implemented)

## 🚀 Next Steps

### After Successful Setup
1. **Explore the Application**
   - Try different user roles
   - Test all CRUD operations
   - Explore the hierarchy view

2. **Development Workflow**
   - Make code changes
   - Application will auto-reload
   - Test changes in browser

3. **Database Management**
   - Use pgAdmin for database management
   - Monitor application logs
   - Check database tables

### Production Deployment
Once local setup is working:
1. **Railway Deployment**: Follow `RAILWAY_DEPLOYMENT.md`
2. **Docker Deployment**: Follow `DOCKER_DEPLOYMENT.md`
3. **Cloud Deployment**: Follow `DEPLOYMENT.md`

## 📞 Support

### Getting Help
- **Documentation**: Check all `.md` files in the project
- **Logs**: Check application logs for error messages
- **Database**: Verify PostgreSQL is running and accessible
- **Network**: Ensure ports 8087 and 5432 are available

### Common Commands
```bash
# Check Java version
java -version

# Check PostgreSQL status
# Windows: services.msc
# macOS: brew services list | grep postgresql
# Linux: sudo systemctl status postgresql

# Check if ports are in use
netstat -ano | findstr :8087  # Windows
lsof -i :8087                # macOS/Linux

# Restart application
# Stop with Ctrl+C, then run:
.\mvnw spring-boot:run
```

---

**Your Employee Hierarchy Management System is now ready for local development! 🚀**

For additional help, refer to the other documentation files or contact the development team.
