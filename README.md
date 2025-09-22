# POE2 Resists - Django + React Application

A full-stack application with Django backend and React TypeScript frontend, containerized with Docker and PostgreSQL.

## Project Structure

```
poe2_resists/
├── backend/                 # Django backend
│   ├── project/            # Django project settings
│   ├── reqs/               # Python requirements
│   └── Dockerfile          # Backend Docker image
├── frontend/               # React TypeScript frontend
│   ├── src/                # React source code
│   ├── Dockerfile          # Production frontend image
│   ├── Dockerfile.dev      # Development frontend image
│   └── nginx.conf          # Nginx configuration
├── docker-compose.yml      # Development environment
├── docker-compose.prod.yml # Production environment
├── docker-compose.override.yml # Development overrides
├── .env                    # Environment variables (development)
├── .env.example            # Environment variables template
├── .env.prod.example       # Production environment template
└── Makefile               # Convenient commands
```

## Quick Start

### Prerequisites
- Docker and Docker Compose
- Make (optional, for convenience commands)

### Development Setup

1. **Clone and setup environment:**
   ```bash
   git clone <your-repo>
   cd poe2_resists
   cp .env.example .env
   ```

2. **Start development environment:**
   ```bash
   make up
   # or
   docker-compose up -d
   ```

3. **Access the application:**
   - Backend API: http://localhost:8000
   - Frontend: http://localhost:3000
   - Database: localhost:5432

### Available Commands

```bash
# Development
make up              # Start development environment
make down            # Stop all services
make logs            # View logs
make logs-web        # View backend logs
make logs-frontend   # View frontend logs

# Database
make shell-db        # Access PostgreSQL shell
make migrate         # Run Django migrations

# Backend
make shell-web       # Access Django shell
make collectstatic   # Collect static files
make test            # Run tests

# Cleanup
make clean           # Clean up containers and volumes
```

### Production Setup

1. **Setup production environment:**
   ```bash
   cp .env.prod.example .env.prod
   # Edit .env.prod with your production values
   ```

2. **Start production environment:**
   ```bash
   make up-prod
   # or
   docker-compose -f docker-compose.prod.yml up -d
   ```

## Environment Variables

### Development (.env)
- `SECRET_KEY`: Django secret key
- `DEBUG`: Debug mode (True/False)
- `ALLOWED_HOSTS`: Comma-separated list of allowed hosts
- `DATABASE_URL`: PostgreSQL connection string
- `CORS_ALLOWED_ORIGINS`: Allowed CORS origins for frontend

### Production (.env.prod)
- Same as development but with production values
- `POSTGRES_DB`, `POSTGRES_USER`, `POSTGRES_PASSWORD`: Database credentials
- Use AWS RDS or other production database in `DATABASE_URL`

## Database

The application uses PostgreSQL with the following default configuration:
- Database: `poe2_resists`
- User: `poe2_user`
- Password: `poe2_password`
- Port: `5432`

For production, update the `DATABASE_URL` to point to your production database (e.g., AWS RDS).

## API Endpoints

The Django backend runs on port 8000 and includes:
- Admin interface: http://localhost:8000/admin/
- API endpoints: http://localhost:8000/api/
- Static files: http://localhost:8000/static/
- Media files: http://localhost:8000/media/

## Frontend

The React frontend runs on port 3000 in development and port 80 in production.
- Development: http://localhost:3000
- Production: http://localhost:80

## Deployment

### AWS Deployment

1. **Setup AWS RDS PostgreSQL instance**
2. **Update .env.prod with RDS connection details:**
   ```bash
   DATABASE_URL=postgres://username:password@your-rds-endpoint:5432/database_name
   ```
3. **Deploy using your preferred method (ECS, EC2, etc.)**

### Docker Swarm / Kubernetes

The production docker-compose.yml can be adapted for container orchestration platforms.

## Development Workflow

1. **Make changes to code**
2. **View logs:** `make logs-web` or `make logs-frontend`
3. **Run migrations:** `make migrate`
4. **Test changes:** `make test`
5. **Restart services if needed:** `make down && make up`

## Troubleshooting

- **Database connection issues:** Check if the database service is healthy with `docker-compose ps`
- **Frontend not loading:** Check if the backend is running and accessible
- **Permission issues:** Ensure proper file permissions for volumes
- **Port conflicts:** Check if ports 3000, 8000, or 5432 are already in use
