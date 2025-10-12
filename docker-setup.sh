#!/bin/bash

# Docker Development Setup Script for Smart JWT SSO

set -e

echo "🚀 Setting up Smart JWT SSO for development with Docker..."

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
  echo "❌ Docker is not running. Please start Docker and try again."
  exit 1
fi

# Check if docker compose is available
if ! docker compose version &> /dev/null; then
  echo "❌ docker compose is not available. Please install Docker Compose V2 and try again."
  exit 1
fi

echo "✅ Docker is running"

# Create .env file if it doesn't exist
if [ ! -f .env ]; then
  echo "📝 Creating .env file from .env.example..."
  cp .env.example .env
  echo "✅ .env file created"
else
  echo "ℹ️  .env file already exists"
fi

# Stop any existing containers
echo "🛑 Stopping any existing containers..."
docker compose down 2>/dev/null || true

# Build and start containers
echo "🏗️  Building Docker images (this may take a few minutes)..."
docker compose build

echo "🚀 Starting containers..."
docker compose up -d

echo "⏳ Waiting for services to be ready..."
echo "   This may take a minute on first run while gems are installed..."
sleep 10

# Wait for web container to be healthy
echo "⏳ Checking if web container is ready..."
for i in {1..30}; do
  if docker compose exec -T web bundle exec rails runner "puts 'Ready'" 2>/dev/null | grep -q "Ready"; then
    echo "✅ Web container is ready"
    break
  fi
  if [ $i -eq 30 ]; then
    echo "⚠️  Web container took too long to start. Check logs with: docker compose logs web"
    exit 1
  fi
  echo "   Still waiting... ($i/30)"
  sleep 2
done

# Setup database
echo "🗄️  Setting up database..."
docker compose exec -T web bundle exec rails db:create db:migrate 2>/dev/null || {
  echo "⚠️  Database might already exist, trying migration only..."
  docker compose exec -T web bundle exec rails db:migrate
}

echo ""
echo "✅ Setup complete!"
echo ""
echo "📊 Your application is running at: http://localhost:3000"
echo ""
echo "📝 Useful commands:"
echo "  • View logs:         docker compose logs -f"
echo "  • Stop services:     docker compose down"
echo "  • Rails console:     docker compose exec web rails console"
echo "  • Run migrations:    docker compose exec web rails db:migrate"
echo "  • Run tests:         docker compose exec web rails test"
echo ""
echo "📖 For more information, see README.docker.md"
echo ""
