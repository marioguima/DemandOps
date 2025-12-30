#!/bin/bash

REPO=$1
TARGET_USER=$2

source "$(dirname "$0")/colors.sh"

log_info "Forking $REPO to $TARGET_USER..."

# Check if fork already exists
if gh repo view "$TARGET_USER/$(basename $REPO)" &> /dev/null; then
    log_warning "Fork already exists at $TARGET_USER/$(basename $REPO)"
else
    gh repo fork "$REPO" --clone=false --remote=false
    log_success "Fork created: $TARGET_USER/$(basename $REPO)"
fi
