# Inception

A Docker-based infrastructure project that sets up a complete web stack using Docker Compose with NGINX, WordPress, and MariaDB containers.


## 🎯 About

This project creates a small infrastructure composed of different services under specific rules using Docker Compose. The entire setup runs in containers with:

- **NGINX** as a reverse proxy with SSL/TLS encryption
- **WordPress** with PHP-FPM for content management
- **MariaDB** as the database backend
- **Custom Docker network** for secure inter-container communication
- **Persistent volumes** for data storage

## 🏗️ Architecture

```
┌─────────────────┐
│   Internet      │
└─────────┬───────┘
          │ HTTPS (443)
          │
┌─────────▼───────┐    ┌─────────────────┐    ┌─────────────────┐
│     NGINX       │────│   WordPress     │────│    MariaDB      │
│  (Reverse Proxy)│    │   (PHP-FPM)     │    │   (Database)    │
│   TLS 1.2/1.3   │    │                 │    │                 │
└─────────────────┘    └─────────────────┘    └─────────────────┘
          │                       │                       │
          └───────────────────────┼───────────────────────┘
                                  │
                        ┌─────────▼───────┐
                        │ inception_net   │
                        │ (Docker Network)│
                        └─────────────────┘
```

## ✅ Prerequisites

- Virtual Machine (Ubuntu/Debian recommended)
- Docker Engine
- Docker Compose
- Make utility
- Root/sudo access for volume mounting

## 🚀 Installation

1. **Clone the repository:**
   ```bash
   git clone git@github.com:rekoune/inception.git
   cd inception
   ```

2. **Configure domain name:**
   ```bash
   echo "127.0.0.1 your_domain_name" | sudo tee -a /etc/hosts
   ```

## ⚙️ Configuration

### Environment Variables

Create a `.env` file in the `srcs/` directory with the following variables:

```bash
# Domain Configuration
DOMAIN_NAME=your domain name

# MySQL/MariaDB Configuration
MYSQL_DB= Database name
MYSQL_ROOT=root
MYSQL_ROOT_PASS=your_root_password
MYSQL_USER= user
MYSQL_PASSWORD=user password

# WordPress User Configuration
WP_USER=wp_user
WP_PASS=your_wp_password
WP_USER_ROLE=author
WP_USER_EMAIL=user@example.com

# WordPress Admin Configuration
WP_ADMIN=wp_admin
WP_ADMIN_PASS=your_admin_password
WP_ADMIN_EMAIL=admin@example.com
```

## 🎮 Usage

### Basic Commands

```bash
# Start the infrastructure
make

# Stop the infrastructure  
make down

# Clean containers and images
make clean

# Full cleanup (including data)
make fclean

# Rebuild everything
make re
```

### Access Your Site

Once running, access your WordPress site at:
- **HTTPS**: `https://your_domain_name`

## 🔧 Services

### NGINX
- **Port**: 443 (HTTPS only)
- **Protocols**: TLS 1.2 & 1.3
- **Function**: Reverse proxy, SSL termination
- **Base Image**: Debian 12

### WordPress
- **Port**: 9000 (PHP-FPM, internal)
- **Function**: Content management system
- **Features**: PHP-FPM, no built-in web server
- **Base Image**: Debian 12

### MariaDB
- **Port**: 3306 (internal only)
- **Function**: Database server
- **Features**: MySQL-compatible database
- **Base Image**: Debian 12

## 💾 Volumes

| Volume | Purpose | Host Path |
|--------|---------|-----------|
| `mariadb` | Database files | `~/data/mariadb` |
| `wordpress` | Website files | `~/data/wordpress` |

## 🌐 Network

- **Network Name**: `inception_net`
- **Type**: Bridge network
- **Purpose**: Secure inter-container communication
- **External Access**: Only through NGINX on port 443

## 🔒 Security Features

- ✅ HTTPS only (no HTTP)
- ✅ TLS 1.2/1.3 encryption
- ✅ Self-signed SSL certificates
- ✅ No hardcoded passwords in Dockerfiles
- ✅ Environment-based configuration
- ✅ Isolated container network
- ✅ Non-root WordPress admin user
- ✅ Database access restricted to containers

## Verification Commands

```bash
# Check containers status
docker ps

# Check networks
docker network ls

# Check volumes
docker volume ls

# Test HTTPS connection
curl -k https://your_domain_name
```

## 📁 Project Structure

```
inception/
├── Makefile
├── README.md
└── srcs/
    ├── docker-compose.yml
    ├── .env
    └── requirements/
        ├── mariadb/
        │   ├── Dockerfile
        │   ├── conf/
        │   └── tools/
        ├── nginx/
        │   ├── Dockerfile
        │   ├── conf/
        │   └── tools/
        └── wordpress/
            ├── Dockerfile
            ├── conf/
            └── tools/
```

## 📝 Notes

- All containers restart automatically on crash
- No `latest` tags used (custom versioning)
- Built from Alpine or Debian stable versions
- Follows Docker best practices for PID 1
- Complies with 42 School Inception project requirements

## 🤝 Contributing

This project follows the 42 School coding standards and Docker best practices. Feel free to submit issues and enhancement requests.

---

**Author**: [Abdellah Rekoune]  
**School**: 1337med/42 School  
**Project**: Inception  
