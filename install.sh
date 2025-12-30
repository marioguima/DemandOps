#!/bin/bash

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Functions
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Banner
echo "╔════════════════════════════════════════════════════════════╗"
echo "║  DemandOps™ - Intelligent Demand Management               ║"
echo "║  Automated Installer v1.0.0                               ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Capture absolute path of the script directory
BASE_DIR="$(cd "$(dirname "$0")" && pwd)"

# Create project directory
read -p "Installation directory [demandops]: " PROJECT_DIR
PROJECT_DIR=${PROJECT_DIR:-demandops}

if [ -d "$PROJECT_DIR" ]; then
    log_warning "Directory $PROJECT_DIR already exists."
    read -p "Continue? (y/N): " CONTINUE
    if [[ ! $CONTINUE =~ ^[Yy]$ ]]; then
        log_info "Installation cancelled."
        exit 0
    fi
else
    mkdir -p "$PROJECT_DIR"
    log_success "Directory $PROJECT_DIR created."
fi

# Use absolute path for dependency check
log_info "Checking dependencies..."
bash "$BASE_DIR/scripts/utils/check-deps.sh"

cd "$PROJECT_DIR"

# GitHub configuration
log_info "GitHub Configuration"
read -p "GitHub username or organization: " GITHUB_USER
read -p "Fork repositories? (Y/n): " DO_FORK
DO_FORK=${DO_FORK:-Y}

# Export variables
export GITHUB_USER
export DO_FORK
export PROJECT_DIR

# Installation steps
log_info "=== Step 1/4: Installing Plane ==="
bash "$BASE_DIR/scripts/01-setup-plane.sh"

log_info "=== Step 2/4: Installing BMAD Method ==="
bash "$BASE_DIR/scripts/02-setup-bmad.sh"

log_info "=== Step 3/4: Installing Plane MCP Server ==="
bash "$BASE_DIR/scripts/03-setup-mcp.sh"

log_info "=== Step 4/4: Creating Wiki Structure ==="
bash "$BASE_DIR/scripts/04-create-wiki.sh"

# Verify installation
log_info "Verifying installation..."
bash "$BASE_DIR/scripts/utils/verify-install.sh"

# Summary
echo ""
echo "╔════════════════════════════════════════════════════════════╗"
echo "║  ✅ Installation Complete!                                ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""
log_success "Plane: http://localhost:3000"
log_success "Plane API: http://localhost:8000"
echo ""
log_info "Next steps:"
log_info "  1. Access Plane and create your workspace"
log_info "  2. Generate API key in Settings > API Tokens"
log_info "  3. Configure MCP: ~/.gemini/mcp_config.json"
log_info "  4. Install DemandOps module in your projects"
echo ""
log_info "Documentation: $PROJECT_DIR/docs/README.md"
