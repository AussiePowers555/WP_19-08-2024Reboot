#!/bin/bash

# Fly.io deployment script for WhitePointer Rental Management App

echo "🚀 Starting Fly.io deployment for WhitePointer..."

# Check if flyctl is installed
if ! command -v flyctl &> /dev/null; then
    echo "❌ flyctl is not installed. Please install it first:"
    echo "   https://fly.io/docs/hands-on/install-flyctl/"
    exit 1
fi

# Login to Fly.io (if not already logged in)
echo "🔐 Checking Fly.io authentication..."
flyctl auth whoami || {
    echo "Please login to Fly.io:"
    flyctl auth login
}

# Launch the app (creates it if it doesn't exist)
echo "📦 Launching app on Fly.io..."
flyctl launch --copy-config --no-deploy

# Create persistent volume for SQLite database
echo "💾 Creating persistent volume for SQLite database..."
flyctl volumes create whitepointer_data --region syd --size 1

# Set environment variables
echo "⚙️  Setting environment variables..."
flyctl secrets set NODE_ENV=production

# Deploy the application
echo "🚀 Deploying application..."
flyctl deploy

# Show app status
echo "✅ Deployment complete! Checking app status..."
flyctl status

echo "🎉 WhitePointer is now live on Fly.io!"
echo "   App URL: https://whitepointer-rental.fly.dev"
echo "   Dashboard: https://fly.io/apps/whitepointer-rental"