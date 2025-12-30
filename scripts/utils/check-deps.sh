#!/bin/bash

DEPS_OK=true

check_command() {
    if ! command -v $1 &> /dev/null; then
        log_error "$1 not found. Install $1 $2"
        DEPS_OK=false
    else
        log_success "$1 found: $($1 --version | head -n1)"
    fi
}

source scripts/utils/colors.sh

log_info "Checking dependencies..."

check_command "git" ">= 2.30"
check_command "docker" ">= 20.0"
check_command "node" ">= 20.0"
check_command "npm" ">= 10.0"
check_command "gh" "(GitHub CLI)"

if [ "$DEPS_OK" = false ]; then
    log_error "Missing dependencies. Install them and try again."
    exit 1
fi

log_success "All dependencies are installed!"
