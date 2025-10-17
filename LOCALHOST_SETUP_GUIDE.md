# Localhost Setup Guide - Employee Hierarchy Management System

## 📖 Overview

This guide will help you set up and run the Employee Hierarchy Management System on your local machine at `http://localhost:8087`. Follow these steps carefully to get your website running on your laptop.

## 🎯 What You'll Need

### Required Software
- **Java 21** (or higher)
- **PostgreSQL Database** (version 15 or higher)
- **Web Browser** (Chrome, Firefox, Safari, or Edge)
- **Git** (to download the project)

### Optional but Recommended
- **IDE** (IntelliJ IDEA, VS Code, or Eclipse)
- **pgAdmin** (for database management)

---

## 🚀 Quick Start (3 Steps)

### Step 1: Download and Install Prerequisites

#### Install Java 21
**Windows:**
1. Go to [Eclipse Temurin](https://adoptium.net/)
2. Download "Temurin 21 (LTS)" for Windows
3. Run the installer and follow the instructions
4. Verify installation by opening Command Prompt and typing: `java -version`

**macOS:**
1. Open Terminal
2. Install Homebrew (if not installed): `/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"`
3. Install Java: `brew install openjdk@21`
4. Verify: `java -version`

**Linux (Ubuntu/Debian):**
1. Open Terminal
2. Update packages: `sudo apt update`
3. Install Java: `sudo apt install openjdk-21-jdk`
4. Verify: `java -version`

#### Install PostgreSQL
**Windows:**
1. Go to [PostgreSQL Downloads](https://www.postgresql.org/download/windows/)
2. Download PostgreSQL 15+ for Windows
3. Run the installer
4. **Important:** Remember the password you set for the `postgres` user
5. Keep all default settings

**macOS:**
1. Open Terminal
2. Install PostgreSQL: `brew install postgresql@15`
3. Start service: `brew services start postgresql@15`

**Linux:**
1. Open Terminal
2. Install PostgreSQL: `sudo apt install postgresql postgresql-contrib`
3. Start service: `sudo systemctl start postgresql`
4. Enable auto-start: `sudo systemctl enable postgresql`

### Step 2: Download the Project

1. **Clone the Repository**
   ```bash
   git clone <your-repository-url>
   cd employeehierarchy
   ```

2. **Verify Project Structure**
   You should see these files:
   - `pom.xml` (Maven configuration)
   - `mvnw` or `mvnw.cmd` (Maven wrapper)
   - `src/` folder (source code)
   - `README.md`

### Step 3: Setup Database and Run

1. **Create Database**
   ```bash
   # Windows (Command Prompt)
   psql -U postgres -c "CREATE DATABASE employeehierarchy;"
   
   # macOS/Linux (Terminal)
   createdb employeehierarchy
   ```

2. **Start the Application**
   ```bash
   # Windows
   .\mvnw spring-boot:run
   
   # macOS/Linux
   ./mvnw spring-boot:run
   ```

3. **Access Your Website**
   - Open your web browser
   - Go to: `http://localhost:8087`
   - You should see the login page!

---

## 🔧 Detailed Setup Instructions

### Windows Setup

#### 1. Install Java 21
1. Download from [Eclipse Temurin](https://adoptium.net/)
2. Choose "Temurin 21 (LTS)" for Windows x64
3. Run the `.msi` installer
4. Follow the installation wizard
5. **Important:** Check "Set JAVA_HOME variable" during installation

#### 2. Install PostgreSQL
1. Download from [PostgreSQL Downloads](https://www.postgresql.org/download/windows/)
2. Run the installer
3. Choose installation directory (default is fine)
4. **Set password for postgres user** (remember this password!)
5. Keep port 5432 (default)
6. Keep locale as "Default locale"
7. Complete installation

#### 3. Verify Installations
Open Command Prompt and run:
```cmd
java -version
psql --version
```

#### 4. Download and Setup Project
```cmd
git clone <your-repository-url>
cd employeehierarchy
```

#### 5. Create Database
```cmd
psql -U postgres
```
In PostgreSQL prompt:
```sql
CREATE DATABASE employeehierarchy;
\q
```

#### 6. Run the Application
```cmd
.\mvnw spring-boot:run
```

### macOS Setup

#### 1. Install Homebrew (if not installed)
```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

#### 2. Install Java 21
```bash
brew install openjdk@21
echo 'export PATH="/opt/homebrew/opt/openjdk@21/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

#### 3. Install PostgreSQL
```bash
brew install postgresql@15
brew services start postgresql@15
```

#### 4. Download and Setup Project
```bash
git clone <your-repository-url>
cd employeehierarchy
chmod +x mvnw
```

#### 5. Create Database
```bash
createdb employeehierarchy
```

#### 6. Run the Application
```bash
./mvnw spring-boot:run
```

### Linux (Ubuntu/Debian) Setup

#### 1. Update System
```bash
sudo apt update
sudo apt upgrade
```

#### 2. Install Java 21
```bash
sudo apt install openjdk-21-jdk
```

#### 3. Install PostgreSQL
```bash
sudo apt install postgresql postgresql-contrib
sudo systemctl start postgresql
sudo systemctl enable postgresql
```

#### 4. Download and Setup Project
```bash
git clone <your-repository-url>
cd employeehierarchy
chmod +x mvnw
```

#### 5. Create Database
```bash
sudo -u postgres createdb employeehierarchy
```

#### 6. Run the Application
```bash
./mvnw spring-boot:run
```

---

## 🌐 Accessing Your Website

### 1. Open Your Web Browser
- Chrome, Firefox, Safari, or Edge
- Go to: `http://localhost:8087`

### 2. Login Credentials
Use these default accounts to test the system:

| Role | Username | Password | What You Can Do |
|------|----------|----------|-----------------|
| **Admin** | `admin@epiuse.com` | `admin123` | Full access - add, edit, delete employees |
| **Manager** | `manager@company.com` | `manager123` | View team members and reports |
| **Employee** | `employee@company.com` | `employee123` | View employee directory |

### 3. Test the Features
- **Employee Directory**: View all employees
- **Add Employee**: Click "Add Employee" button
- **Search**: Use the search bar to find employees
- **Hierarchy View**: Click "Hierarchy" tab to see organization chart
- **Edit/Delete**: Use the action buttons (admin only)

---

## 🔧 Troubleshooting

### Common Issues and Solutions

#### "Java not found" Error
**Problem**: `'java' is not recognized as an internal or external command`
**Solution**:
1. **Windows**: Add Java to PATH
   - Go to System Properties → Environment Variables
   - Add Java bin directory to PATH
   - Restart Command Prompt

2. **macOS/Linux**: Update PATH
   ```bash
   echo 'export PATH="/opt/homebrew/opt/openjdk@21/bin:$PATH"' >> ~/.zshrc
   source ~/.zshrc
   ```

#### "Port 8087 already in use" Error
**Problem**: `Port 8087 was already in use`
**Solution**:
1. **Find what's using the port**:
   ```cmd
   # Windows
   netstat -ano | findstr :8087
   
   # macOS/Linux
   lsof -i :8087
   ```

2. **Kill the process**:
   ```cmd
   # Windows
   taskkill /PID <process_id> /F
   
   # macOS/Linux
   kill -9 <process_id>
   ```

3. **Or change the port** in `src/main/resources/application.properties`:
   ```properties
   server.port=8088
   ```

#### "Database connection failed" Error
**Problem**: `Connection to localhost:5432 refused`
**Solution**:
1. **Check PostgreSQL is running**:
   ```cmd
   # Windows: Check Services (services.msc)
   # macOS: brew services list | grep postgresql
   # Linux: sudo systemctl status postgresql
   ```

2. **Start PostgreSQL**:
   ```bash
   # macOS
   brew services start postgresql@15
   
   # Linux
   sudo systemctl start postgresql
   ```

3. **Verify database exists**:
   ```bash
   psql -U postgres -l
   ```

#### "Maven build failed" Error
**Problem**: Build errors or dependency issues
**Solution**:
1. **Clean and rebuild**:
   ```bash
   .\mvnw clean install
   ```

2. **Skip tests if needed**:
   ```bash
   .\mvnw spring-boot:run -DskipTests
   ```

3. **Check Java version**:
   ```bash
   java -version
   # Should show Java 21.x.x
   ```

### Getting Help

#### Check Application Logs
When the application starts, you'll see logs like:
```
Started EmployeehierarchyApplication in 4.383 seconds
```

If you see errors, note them down for troubleshooting.

#### Verify Everything is Working
1. **Application starts without errors**
2. **Can access `http://localhost:8087`**
3. **Login page loads**
4. **Can login with admin credentials**
5. **Employee directory shows data**

---

## 📱 Using the Website

### Main Features

#### 1. Employee Directory
- View all employees in a table
- See employee photos (Gravatar integration)
- Search by name or employee number
- Filter by role

#### 2. Add New Employee
- Click "Add Employee" button
- Fill in employee details
- Upload profile picture (optional)
- Assign manager (follows hierarchy rules)

#### 3. Edit Employee
- Click "Edit" button next to employee
- Modify details
- Save changes

#### 4. Delete Employee
- Click "Delete" button
- Confirm deletion
- **Note**: Cannot delete employees who have subordinates

#### 5. Hierarchy View
- Click "Hierarchy" tab
- See organizational structure
- Expand/collapse departments
- Visual representation of reporting relationships

### User Roles

#### Admin (`admin@epiuse.com`)
- Full access to all features
- Can add, edit, delete employees
- Can see salary information
- Access to admin dashboard

#### Manager (`manager@company.com`)
- View team members
- Access manager dashboard
- Cannot modify employee data

#### Employee (`employee@company.com`)
- View employee directory
- Basic search functionality
- Read-only access

---

## 🎉 Success!

If you've followed all the steps, you should now have:

✅ **Java 21** installed and working  
✅ **PostgreSQL** database running  
✅ **Employee Hierarchy Management System** running at `http://localhost:8087`  
✅ **Access to the website** with login functionality  
✅ **All features working** (add, edit, delete, search, hierarchy view)  

### Next Steps
- **Explore the application** with different user roles
- **Add sample employees** to test functionality
- **Try all features** to familiarize yourself
- **Check the hierarchy view** to see organizational structure

### For Development
- **Make code changes** and see them reflected immediately
- **Use an IDE** like IntelliJ IDEA for better development experience
- **Check logs** for debugging information

---

## 📞 Support

### If You Need Help
1. **Check the logs** when starting the application
2. **Verify all prerequisites** are installed correctly
3. **Try the troubleshooting steps** above
4. **Check the other documentation files** in the project

### Common Commands Reference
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
.\mvnw spring-boot:run        # Windows
./mvnw spring-boot:run        # macOS/Linux
```

---

**Congratulations! Your Employee Hierarchy Management System is now running on your laptop! 🚀**

**Website URL:** `http://localhost:8087`  
**Admin Login:** `admin@epiuse.com` / `admin123`
