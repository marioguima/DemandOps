#!/bin/bash

# DemandOps - Plane Setup Script
# Handles cloning, forking, env configuration, and patching bugs.

set -e

source "$(dirname "$0")/utils/colors.sh"
BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"

log_info "Setting up Plane..."

# Fork repository if requested
if [[ $DO_FORK =~ ^[Yy]$ ]]; then
    log_info "Forking Plane repository..."
    bash "$BASE_DIR/scripts/utils/fork-repo.sh" "makeplane/plane" "$GITHUB_USER"
    PLANE_REPO="$GITHUB_USER/plane"
else
    PLANE_REPO="makeplane/plane"
fi

# Clone repository
if [ ! -d "plane" ]; then
    log_info "Cloning Plane from https://github.com/$PLANE_REPO..."
    git clone "https://github.com/$PLANE_REPO.git" plane
    cd plane
else
    log_info "Plane directory exists. Updating..."
    cd plane
    git pull
fi

# Function to patch Caddyfile (Plane CE bug: global options must be first)
apply_caddy_patch() {
    if [ -f "apps/proxy/Caddyfile.ce" ]; then
        # Check if already patched (global block starts with '{')
        if head -n 1 apps/proxy/Caddyfile.ce | grep -q "^("; then
            log_info "Patching apps/proxy/Caddyfile.ce..."
            # Extract blocks
            sed -n '1,24p' apps/proxy/Caddyfile.ce > /tmp/plane_snippet.txt
            sed -n '26,35p' apps/proxy/Caddyfile.ce > /tmp/plane_global.txt
            sed -n '37,39p' apps/proxy/Caddyfile.ce > /tmp/plane_site.txt
            
            # Re-assemble: Global -> Snippet -> Site
            cat /tmp/plane_global.txt > apps/proxy/Caddyfile.ce
            echo "" >> apps/proxy/Caddyfile.ce
            cat /tmp/plane_snippet.txt >> apps/proxy/Caddyfile.ce
            echo "" >> apps/proxy/Caddyfile.ce
            cat /tmp/plane_site.txt >> apps/proxy/Caddyfile.ce
            
            # Cleanup
            rm /tmp/plane_snippet.txt /tmp/plane_global.txt /tmp/plane_site.txt
            log_success "Caddyfile patched."
            
            # Force rebuild of proxy to apply patch if containers exist
            if docker ps -a | grep -q "proxy"; then
                log_info "Rebuilding proxy container to apply Caddyfile patch..."
                docker compose build proxy
                docker compose up -d proxy
            fi
            return 0
        fi
    fi
    return 1
}

# 1. Configure Environment Files
log_info "Configuring .env files..."
if [ ! -f ".env" ]; then
    cp .env.example .env
    log_info "Root .env created."
fi

for app in admin api live space web; do
    if [ -f "apps/$app/.env.example" ] && [ ! -f "apps/$app/.env" ]; then
        cp "apps/$app/.env.example" "apps/$app/.env"
        log_info "apps/$app/.env created."
    fi
done

# 2. Apply Patches
apply_caddy_patch || log_info "Caddyfile already patched or not found."

# 3. Interactive Admin Configuration
if [ ! -f ".env_configured" ]; then
    read -p "Admin email: " ADMIN_EMAIL
    read -sp "Admin password: " ADMIN_PASSWORD
    echo ""
    
    if [[ ! -z "$ADMIN_EMAIL" ]]; then
        log_info "Applying administrative configurations..."
        for env_file in ".env" "apps/api/.env"; do
            if [ -f "$env_file" ]; then
                if grep -q "ADMIN_EMAIL=" "$env_file"; then
                    sed -i "s/ADMIN_EMAIL=.*/ADMIN_EMAIL=$ADMIN_EMAIL/" "$env_file"
                else
                    echo "ADMIN_EMAIL=$ADMIN_EMAIL" >> "$env_file"
                fi
                
                if grep -q "ADMIN_PASSWORD=" "$env_file"; then
                    sed -i "s/ADMIN_PASSWORD=.*/ADMIN_PASSWORD=$ADMIN_PASSWORD/" "$env_file"
                else
                    echo "ADMIN_PASSWORD=$ADMIN_PASSWORD" >> "$env_file"
                fi
            fi
        done
        touch ".env_configured"
    fi
fi

# 4. Start/Update Containers
if docker ps | grep -q "plane"; then
    log_warning "Plane is already running."
    read -p "Update/Restart all containers? (y/N): " UPDATE
    if [[ $UPDATE =~ ^[Yy]$ ]]; then
        log_info "Updating Plane containers..."
        docker compose up -d
        log_success "Plane updated!"
    else
        log_info "Skipping full update (individual proxy patch might have already run)."
    fi
else
    log_info "Starting Plane containers..."
    docker compose up -d
fi

# 5. Health Check
log_info "Waiting for Plane to start (this may take a few minutes)..."
MAX_RETRIES=30
RETRY=0
while [ $RETRY -lt $MAX_RETRIES ]; do
    if curl -s -f http://localhost:3000/api/health > /dev/null 2>&1 || curl -s -f http://localhost/api/health > /dev/null 2>&1; then
        log_success "Plane is running!"
        break
    fi
    RETRY=$((RETRY+1))
    echo -n "."
    sleep 5
done

if [ $RETRY -eq $MAX_RETRIES ]; then
    log_error "Plane did not start correctly. Check logs with 'docker compose logs'"
    exit 1
fi

cd ..
log_success "Plane setup complete!"
log_info "Access: http://localhost:3000"
