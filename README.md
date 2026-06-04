# coolify-odoo-azure-deploy

> Enterprise workforce management system deployed on **Microsoft Azure VM** via **Coolify**. Built on Odoo 18 with PostgreSQL 16, supporting multi-company, multi-warehouse, and multi-currency operations. Infrastructure sized from dev to production with 99% uptime SLA.

![Azure](https://img.shields.io/badge/Azure-VM_Hosting-0078D4?logo=microsoftazure&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Containerized-2496ED?logo=docker&logoColor=white)
![Coolify](https://img.shields.io/badge/Coolify-CI/CD-6C3BF5)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL_16-Database-4169E1?logo=postgresql&logoColor=white)
![Python](https://img.shields.io/badge/Python-Odoo_18-3776AB?logo=python&logoColor=white)
![Traefik](https://img.shields.io/badge/Traefik-Reverse_Proxy-24A1C1?logo=traefikproxy&logoColor=white)

---

## Architecture

```
Internet ──▶ Coolify / Traefik (Let's Encrypt SSL)
                │
                └── Odoo 18 (:8069)
                       │
                 PostgreSQL 16
                (Docker Container)
                       │
              ┌────────┴────────┐
              │  Named Volumes   │
              │  postgres_data   │
              │  odoo_filestore  │
              │  odoo_logs       │
              └─────────────────┘
```

---

## Infrastructure Highlights

### Azure VM Setup

- Microsoft Azure VM provisioned for production workloads
- Ed25519 SSH keys generated for Coolify integration
- Coolify installed as container orchestration platform
- Traefik reverse proxy with automatic Let's Encrypt SSL

### Container Stack (Docker Compose v3.9)

```yaml
version: "3.9"
services:
  odoo:
    build: .
    restart: unless-stopped
    depends_on:
      - db
    volumes:
      - odoo_filestore:/var/lib/odoo
      - odoo_logs:/var/log/odoo
    environment:
      - ODOO_RC=/etc/odoo/odoo.conf

  db:
    image: postgres:16
    restart: unless-stopped
    volumes:
      - postgres_data:/var/lib/postgresql/data

volumes:
  postgres_data:
  odoo_filestore:
  odoo_logs:
```

- Odoo 18 with custom Dockerfile and addon paths
- PostgreSQL 16 in dedicated container
- Named volumes for all persistent data
- Environment-driven configuration via `.env`

### Infrastructure Sizing

| Environment | vCPU | RAM | Storage | Monthly Cost |
|-------------|------|-----|---------|-------------|
| **Development** | 2 | 8 GB | 80 GB SSD | ~$40-70 |
| **Staging/UAT** | 2-4 | 8-16 GB | 100 GB SSD | ~$70-120 |
| **Production** | 4-8 | 16-32 GB | 200+ GB SSD | ~$180-350 |

- 99% uptime SLA on managed Azure hosting
- Daily automated backups in production
- Multi-company, multi-warehouse, multi-currency native support

### Deployment Pipeline

```
Git Push → Coolify detects → Docker Build → Health Check → Deploy
```

- Coolify GitHub integration for automatic deployments
- Traefik handles SSL certificate renewal
- Zero-downtime deployment via container replacement

---

## Tech Stack

| Layer | Technology |
|-------|-----------|
| **Cloud** | Microsoft Azure VM |
| **CI/CD** | Coolify (git-push deployments) |
| **Proxy** | Traefik (Let's Encrypt auto-SSL) |
| **Backend** | Odoo 18 (Python 3) |
| **Database** | PostgreSQL 16 (containerized) |
| **Containers** | Docker Compose v3.9 |
| **SSH** | Ed25519 key authentication |

## Quick Start

```bash
cp .env.example .env   # Configure credentials
docker-compose up -d --build
# Access at http://localhost:8069
```

## DevOps Highlights

- **Azure VM** provisioned with proper SSH key management (Ed25519)
- **Coolify PaaS** for automated container orchestration and git-push CI/CD
- **Traefik** reverse proxy with auto-SSL (Let's Encrypt)
- **Docker Compose v3.9** with named volumes for all persistent data
- **PostgreSQL 16** with dedicated container and volume persistence
- **Infrastructure planning** with tiered sizing (dev → staging → production)
- **99% uptime SLA** with daily automated backups
