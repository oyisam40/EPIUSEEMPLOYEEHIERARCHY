# Docker Deployment Guide

This guide covers Docker deployment for the Employee Hierarchy Management System using optimized multi-stage builds and production-ready configurations.

## 🐳 Docker Files Overview

### Files Created/Updated:
- **`Dockerfile`** - Optimized multi-stage production Dockerfile
- **`.dockerignore`** - Comprehensive ignore file for Maven/Java projects
- **`docker-compose.yml`** - Development environment with hot reload
- **`docker-compose.prod.yml`** - Production environment with security hardening

## 🚀 Quick Start

### Development Environment
```bash
# Build and run with hot reload
docker-compose up --build

# Run in background
docker-compose up -d

# View logs
docker-compose logs -f app
```

### Production Environment
```bash
# Set environment variables
export POSTGRES_PASSWORD=your_secure_password
export JWT_SECRET=your_jwt_secret_key
export PORT=8080

# Run production stack
docker-compose -f docker-compose.prod.yml up -d

# Check status
docker-compose -f docker-compose.prod.yml ps
```

## 📋 Dockerfile Features

### Multi-Stage Build
```dockerfile
# Build stage - Full JDK for compilation
FROM eclipse-temurin:21-jdk AS build

# Runtime stage - JRE only for smaller image
FROM eclipse-temurin:21-jre AS runtime
```

### Security Features
- **Non-root user**: Application runs as `spring` user
- **Minimal attack surface**: JRE-only runtime image
- **Health checks**: Built-in application health monitoring
- **Resource limits**: JVM memory optimization

### Performance Optimizations
- **Dependency caching**: Maven dependencies cached in separate layer
- **Layer optimization**: Minimal layers for faster builds
- **JVM tuning**: G1GC and string deduplication enabled
- **Memory management**: Automatic RAM percentage allocation

## 🔧 Configuration

### Environment Variables

#### Required Variables
```bash
# Database Configuration
POSTGRES_DB=employeehierarchy
POSTGRES_USER=postgres
POSTGRES_PASSWORD=your_secure_password

# Application Configuration
JWT_SECRET=your_jwt_secret_key_32_chars_minimum
PORT=8080
SPRING_PROFILES_ACTIVE=prod
```

#### Optional Variables
```bash
# JVM Configuration
JAVA_OPTS="-XX:MaxRAMPercentage=75 -XX:+UseG1GC"

# Database Connection
SPRING_DATASOURCE_URL=jdbc:postgresql://postgres:5432/employeehierarchy
SPRING_DATASOURCE_USERNAME=postgres
SPRING_DATASOURCE_PASSWORD=your_password
```

### Port Configuration
The application dynamically binds to the `PORT` environment variable:
- **Development**: Port 8080 (default)
- **Production**: Uses `PORT` environment variable
- **Railway**: Automatically uses Railway's assigned port

## 🏗️ Build Process

### Development Build
```bash
# Build image
docker build -t employee-hierarchy:dev .

# Run container
docker run -p 8080:8080 \
  -e SPRING_DATASOURCE_URL=jdbc:postgresql://host.docker.internal:5432/employeehierarchy \
  -e SPRING_DATASOURCE_USERNAME=postgres \
  -e SPRING_DATASOURCE_PASSWORD=your_password \
  -e JWT_SECRET=your_secret \
  employee-hierarchy:dev
```

### Production Build
```bash
# Build production image
docker build -t employee-hierarchy:prod .

# Run with production settings
docker run -d \
  --name employee-hierarchy \
  -p 8080:8080 \
  -e SPRING_PROFILES_ACTIVE=prod \
  -e JWT_SECRET=your_production_secret \
  -e POSTGRES_PASSWORD=secure_password \
  employee-hierarchy:prod
```

## 🐳 Docker Compose

### Development Stack
```yaml
# Features:
- PostgreSQL database
- Spring Boot application
- PgAdmin (optional)
- Hot reload support
- Development profiles
```

### Production Stack
```yaml
# Features:
- Isolated network
- Environment variable injection
- Health checks
- Restart policies
- Security hardening
```

## 🔒 Security Considerations

### Container Security
- **Non-root execution**: Application runs as `spring` user
- **Minimal base image**: JRE-only runtime
- **No shell access**: No unnecessary tools in runtime
- **Read-only filesystem**: Immutable application layer

### Network Security
- **Isolated networks**: Services communicate through Docker networks
- **No external database exposure**: Database only accessible from app
- **Health check endpoints**: Internal health monitoring

### Environment Security
- **Secret management**: Use Docker secrets or environment files
- **No hardcoded credentials**: All secrets via environment variables
- **Production profiles**: Separate configuration for production

## 📊 Monitoring and Health Checks

### Health Check Configuration
```dockerfile
HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 \
    CMD wget -qO- http://127.0.0.1:${PORT:-8080}/actuator/health | grep -q '"status":"UP"' || exit 1
```

### Monitoring Endpoints
- **Health**: `/actuator/health`
- **Info**: `/actuator/info`
- **Metrics**: `/actuator/metrics`

### Log Management
```bash
# View application logs
docker-compose logs -f app

# View database logs
docker-compose logs -f postgres

# Follow all logs
docker-compose logs -f
```

## 🚀 Deployment Strategies

### Single Container Deployment
```bash
# Build and run
docker build -t employee-hierarchy .
docker run -d -p 8080:8080 employee-hierarchy
```

### Docker Compose Deployment
```bash
# Development
docker-compose up -d

# Production
docker-compose -f docker-compose.prod.yml up -d
```

### Cloud Deployment
```bash
# Build for cloud
docker build -t your-registry/employee-hierarchy:latest .

# Push to registry
docker push your-registry/employee-hierarchy:latest

# Deploy to cloud
# (Use cloud-specific deployment commands)
```

## 🔧 Troubleshooting

### Common Issues

#### Build Failures
```bash
# Check build logs
docker build --no-cache -t employee-hierarchy .

# Debug build process
docker build --progress=plain -t employee-hierarchy .
```

#### Runtime Issues
```bash
# Check container logs
docker logs employee-hierarchy-app

# Access container shell
docker exec -it employee-hierarchy-app sh

# Check health status
docker inspect employee-hierarchy-app | grep Health
```

#### Database Connection Issues
```bash
# Check database connectivity
docker exec -it employee-hierarchy-db psql -U postgres -d employeehierarchy

# Test connection from app container
docker exec -it employee-hierarchy-app wget -qO- http://localhost:8080/actuator/health
```

### Performance Optimization

#### Memory Tuning
```bash
# Set JVM memory limits
docker run -e JAVA_OPTS="-Xmx512m -Xms256m" employee-hierarchy
```

#### Resource Limits
```yaml
# In docker-compose.yml
services:
  app:
    deploy:
      resources:
        limits:
          memory: 1G
          cpus: '0.5'
```

## 📈 Production Best Practices

### Image Optimization
- **Multi-stage builds**: Separate build and runtime environments
- **Layer caching**: Optimize layer order for better caching
- **Minimal base images**: Use JRE instead of JDK for runtime
- **Security scanning**: Regularly scan images for vulnerabilities

### Resource Management
- **Memory limits**: Set appropriate JVM memory limits
- **CPU limits**: Configure CPU usage limits
- **Storage optimization**: Use volumes for persistent data
- **Network isolation**: Use Docker networks for service communication

### Monitoring and Logging
- **Health checks**: Implement comprehensive health monitoring
- **Log aggregation**: Use centralized logging solutions
- **Metrics collection**: Monitor application and system metrics
- **Alerting**: Set up alerts for critical issues

## 🔄 CI/CD Integration

### GitHub Actions Example
```yaml
name: Docker Build and Deploy

on:
  push:
    branches: [main]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Build Docker image
        run: docker build -t employee-hierarchy:${{ github.sha }} .
      - name: Push to registry
        run: docker push your-registry/employee-hierarchy:${{ github.sha }}
```

### Automated Deployment
```bash
# Build and tag
docker build -t employee-hierarchy:$(git rev-parse --short HEAD) .

# Deploy to production
docker-compose -f docker-compose.prod.yml up -d
```

## 📚 Additional Resources

### Docker Documentation
- [Dockerfile Best Practices](https://docs.docker.com/develop/dev-best-practices/)
- [Multi-stage Builds](https://docs.docker.com/develop/multi-stage-builds/)
- [Docker Security](https://docs.docker.com/engine/security/)

### Spring Boot Docker
- [Spring Boot Docker Guide](https://spring.io/guides/gs/spring-boot-docker/)
- [Containerizing Spring Boot](https://docs.spring.io/spring-boot/docs/current/reference/html/container-images.html)

---

**Your Employee Hierarchy Management System is now ready for Docker deployment! 🐳**

For additional support or questions, refer to the main documentation or contact the development team.
