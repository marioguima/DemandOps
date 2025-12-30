#!/bin/bash

set -e

source "$(dirname "$0")/utils/colors.sh"
BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"

log_info "Setting up BMAD Method..."

# Fork repository if requested
if [[ $DO_FORK =~ ^[Yy]$ ]]; then
    log_info "Forking BMAD Method..."
    bash "$BASE_DIR/scripts/utils/fork-repo.sh" "bmad-code-org/BMAD-METHOD" "$GITHUB_USER"
    BMAD_REPO="$GITHUB_USER/BMAD-METHOD"
else
    BMAD_REPO="bmad-code-org/BMAD-METHOD"
fi

# Clone repository
if [ ! -d "BMAD-METHOD" ]; then
    log_info "Cloning BMAD Method from https://github.com/$BMAD_REPO..."
    git clone "https://github.com/$BMAD_REPO.git" BMAD-METHOD
    cd BMAD-METHOD
    
    # Use alpha branch if available (latest)
    if git branch -a | grep -q 'remotes/origin/alpha'; then
        git checkout alpha
        log_info "Switched to alpha branch."
    else
        log_warning "Alpha branch not found, staying on default branch."
    fi
else
    log_info "BMAD-METHOD directory exists. Updating..."
    cd BMAD-METHOD
    git pull
fi

# Install dependencies
log_info "Installing BMAD dependencies..."
npm install

cd ..

log_success "BMAD Method setup complete!"
