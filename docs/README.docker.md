# Docker Development Setup

This guide will help you run the Smart JWT SSO project using Docker Compose for local development.

## Prerequisites

- Docker Desktop (or Docker Engine + Docker Compose)
- Git

## Quick Start

1. **Start the application:**

   ```bash
   docker compose up
   ```

   This will:
   - Start a PostgreSQL database container
   - Build and start the Rails application container
   - Expose the app at http://localhost:3000

2. **Setup the database** (first time only):

   In a separate terminal, run:

   ```bash
   docker compose exec web rails db:create db:migrate
   ```

3. **Access the application:**

   Open your browser and visit: http://localhost:3000

## Common Commands

### Start services in the background
```bash
docker compose up -d
```

### Stop services
```bash
docker compose down
```

### View logs
```bash
docker compose logs -f
docker compose logs -f web  # Only web service logs
docker compose logs -f db   # Only database logs
```

### Run Rails commands
```bash
# Rails console
docker compose exec web rails console

# Run migrations
docker compose exec web rails db:migrate

# Run seeds
docker compose exec web rails db:seed

# Run tests
docker compose exec web rails test

# Install new gems (after updating Gemfile)
docker compose exec web bundle install
docker compose restart web
```

### Database management
```bash
# Create database
docker compose exec web rails db:create

# Drop database
docker compose exec web rails db:drop

# Reset database
docker compose exec web rails db:reset

# Access PostgreSQL directly
docker compose exec db psql -U postgres -d smart_jwt_sso_development
```

### Rebuild containers (after Dockerfile changes)
```bash
docker compose build
docker compose up
```

### Clean up everything (including volumes)
```bash
docker compose down -v
```

## Development Workflow

1. **Code changes**: Edit files on your host machine - changes are automatically synced to the container
2. **Rails auto-reload**: The Rails server automatically reloads when you change Ruby files
3. **Bundle changes**: If you add gems to the Gemfile:
   ```bash
   docker compose exec web bundle install
   docker compose restart web
   ```

## Troubleshooting

### Port already in use
If port 3000 or 5432 is already in use, you can modify the ports in `docker-compose.yml`:
```yaml
ports:
  - "3001:3000"  # Change 3001 to any available port
```

### Database connection issues
```bash
# Check if database is running
docker compose ps

# Restart database
docker compose restart db

# View database logs
docker compose logs db
```

### Permission issues
```bash
# Fix file permissions
sudo chown -R $USER:$USER .
```

### Clear all Docker resources
```bash
docker compose down -v
docker system prune -a
docker volume prune
```

## File Structure

- `docker-compose.yml`: Docker Compose configuration for development
- `Dockerfile.dev`: Development Docker image configuration
- `Dockerfile`: Production Docker image (used by Kamal)
- `init-databases.sh`: Script to create test database
- `.env.example`: Example environment variables

## Running Without Docker

If you prefer to run without Docker:

1. Install PostgreSQL locally
2. Set environment variables or update `config/database.yml`
3. Run `bundle install`
4. Run `rails db:setup`
5. Run `rails server`

## Production Deployment

This Docker setup is for **development only**. For production deployment, use the main `Dockerfile` with Kamal:

```bash
kamal deploy
```

Refer to the main `README.md` for production deployment instructions.
