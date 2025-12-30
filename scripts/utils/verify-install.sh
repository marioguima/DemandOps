#!/bin/bash

source "$(dirname "$0")/colors.sh"

log_info "Verifying installation..."

# Check Plane
if curl -f http://localhost:3000/api/health > /dev/null 2>&1; then
    log_success "✅ Plane is running"
else
    log_error "❌ Plane is not responding"
fi

# Check BMAD
if [ -d "BMAD-METHOD" ]; then
    log_success "✅ BMAD Method installed"
else
    log_error "❌ BMAD Method not found"
fi

# Check MCP
if [ -f "$HOME/.gemini/mcp_config.json" ]; then
    log_success "✅ Plane MCP configured"
else
    log_error "❌ Plane MCP not configured"
fi

# Check Docker containers
if docker ps | grep -q "plane"; then
    log_success "✅ Plane containers running"
else
    log_error "❌ Plane containers not running"
fi

log_info "Verification complete!"
