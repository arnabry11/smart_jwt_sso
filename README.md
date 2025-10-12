# Smart JWT SSO

A Rails 8 application for JWT-based Single Sign-On functionality.

## Quick Start with Docker (Recommended)

The easiest way to get started is using Docker:

```bash
./docker-setup.sh
```

This will:
- Build Docker images
- Start PostgreSQL database
- Start Rails application
- Setup the database
- Make the app available at http://localhost:3000

For detailed Docker instructions, see [docs/README.docker.md](docs/README.docker.md)

## Manual Setup (Without Docker)

If you prefer to run the application locally without Docker:

### Requirements
- Ruby 3.4.5
- PostgreSQL 16+
- Bundler

### Installation

1. Install dependencies:
   ```bash
   bundle install
   ```

2. Setup database:
   ```bash
   rails db:create db:migrate
   ```

3. Start the server:
   ```bash
   rails server
   ```

4. Visit http://localhost:3000

## Running Tests

```bash
# With Docker
docker compose exec web rails test

# Without Docker
rails test
```

## Deployment

This application is configured for deployment with Kamal. See `config/deploy.yml` for configuration.

```bash
kamal deploy
```

## Technology Stack

- Ruby 3.4.5
- Rails 8.0.3
- PostgreSQL
- Hotwire (Turbo + Stimulus)
- Solid Queue (background jobs)
- Solid Cache (database-backed cache)

## Development

The application uses:
- Propshaft for asset pipeline
- Importmap for JavaScript
- Thruster for production HTTP server
- Kamal for deployment
