#!/bin/bash

set -e

source "$(dirname "$0")/utils/colors.sh"

log_info "Setting up Plane MCP Server..."

# Install Plane MCP with Pages support (PR #43)
log_info "Installing Plane MCP Server with Pages support..."

# Create MCP directory
mkdir -p mcp-servers
cd mcp-servers

# Clone PR #43 branch
if [ ! -d "plane-mcp-server" ]; then
    log_info "Cloning Plane MCP Server (feat/pages-api branch)..."
    git clone https://github.com/koke1997/plane-mcp-server.git
    cd plane-mcp-server
    git checkout feat/pages-api
else
    log_info "Plane MCP Server exists. Updating..."
    cd plane-mcp-server
    git pull
fi

# Install dependencies
log_info "Installing dependencies..."
npm install

# Build
log_info "Building..."
npm run build

cd ../..

# Configure MCP
MCP_CONFIG_DIR="$HOME/.gemini"
mkdir -p "$MCP_CONFIG_DIR"

log_info "Configuring MCP..."

# Get Plane information
read -p "Plane API Key (generate in Settings > API Tokens): " PLANE_API_KEY
read -p "Workspace Slug: " WORKSPACE_SLUG
read -p "Plane URL [http://localhost:8000]: " PLANE_URL
PLANE_URL=${PLANE_URL:-http://localhost:8000}

# Create mcp_config.json
cat > "$MCP_CONFIG_DIR/mcp_config.json" <<EOF
{
  "mcpServers": {
    "plane": {
      "command": "node",
      "args": ["$(pwd)/mcp-servers/plane-mcp-server/dist/index.js"],
      "env": {
        "PLANE_API_KEY": "$PLANE_API_KEY",
        "PLANE_WORKSPACE_SLUG": "$WORKSPACE_SLUG",
        "PLANE_API_HOST_URL": "$PLANE_URL"
      }
    }
  }
}
EOF

log_success "Plane MCP Server configured!"
log_info "Configuration saved in: $MCP_CONFIG_DIR/mcp_config.json"
