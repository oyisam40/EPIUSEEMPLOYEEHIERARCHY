# Quick Start Guide

## 🚀 Fastest Way to Get Started

### Option 1: Automated Setup Scripts

#### Windows Users
1. **Download the project**
   ```cmd
   git clone <your-repository-url>
   cd employeehierarchy
   ```

2. **Run the setup script**
   ```cmd
   setup-windows.bat
   ```

3. **Access your website**
   - Open browser: `http://localhost:8087`
   - Login: `admin@epiuse.com` / `admin123`

#### macOS Users
1. **Download the project**
   ```bash
   git clone <your-repository-url>
   cd employeehierarchy
   ```

2. **Run the setup script**
   ```bash
   chmod +x setup-macos.sh
   ./setup-macos.sh
   ```

3. **Access your website**
   - Open browser: `http://localhost:8087`
   - Login: `admin@epiuse.com` / `admin123`

#### Linux Users
1. **Download the project**
   ```bash
   git clone <your-repository-url>
   cd employeehierarchy
   ```

2. **Run the setup script**
   ```bash
   chmod +x setup-linux.sh
   ./setup-linux.sh
   ```

3. **Access your website**
   - Open browser: `http://localhost:8087`
   - Login: `admin@epiuse.com` / `admin123`

### Option 2: Docker (Easiest)

If you have Docker installed:

```bash
git clone <your-repository-url>
cd employeehierarchy
docker-compose up --build
```

Then access: `http://localhost:8080`

### Option 3: Manual Setup

Follow the detailed guide in `LOCALHOST_SETUP_GUIDE.md`

---

## 📋 What You Need

### Required
- **Java 21** (or higher)
- **PostgreSQL 15+**
- **Web Browser**
- **Git**

### The Setup Scripts Will:
- ✅ Check if Java and PostgreSQL are installed
- ✅ Install missing dependencies (macOS/Linux)
- ✅ Create the database
- ✅ Build the application
- ✅ Start the website at `http://localhost:8087`

---

## 🎯 After Setup

### Login Credentials
| Role | Username | Password | Access |
|------|----------|----------|---------|
| **Admin** | `admin@epiuse.com` | `admin123` | Full access |
| **Manager** | `manager@company.com` | `manager123` | View team |
| **Employee** | `employee@company.com` | `employee123` | View directory |

### What You Can Do
- **View Employee Directory** - See all employees with photos
- **Add New Employees** - Create employee records
- **Edit Employee Details** - Update information
- **Search Employees** - Find by name or number
- **View Hierarchy** - See organizational structure
- **Upload Photos** - Custom profile pictures

---

## 🔧 Troubleshooting

### If Setup Fails
1. **Check prerequisites** are installed
2. **Follow manual setup** in `LOCALHOST_SETUP_GUIDE.md`
3. **Use Docker** if available: `docker-compose up --build`

### Common Issues
- **Java not found**: Install Java 21
- **PostgreSQL not found**: Install PostgreSQL 15+
- **Port in use**: Change port in `application.properties`
- **Database error**: Check PostgreSQL is running

---

## 📚 Documentation

- **`LOCALHOST_SETUP_GUIDE.md`** - Detailed setup instructions
- **`README.md`** - Project overview
- **`USER_GUIDE.md`** - How to use the application
- **`DEPLOYMENT.md`** - Deploy to cloud platforms

---

**Need help?** Check the troubleshooting section or follow the detailed setup guide!
