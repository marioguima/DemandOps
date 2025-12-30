#!/bin/bash

set -e

source "$(dirname "$0")/utils/colors.sh"

log_info "Creating Wiki structure..."

# Check Node.js
if ! command -v node &> /dev/null; then
    log_error "Node.js not found. Install Node.js >= 20.0"
    exit 1
fi

# Create Node.js script to populate Wiki
cat > create-wiki-structure.js <<'EOF'
const axios = require('axios');
const fs = require('fs');

// Configuration
const PLANE_URL = process.env.PLANE_API_HOST_URL || 'http://localhost:8000';
const API_KEY = process.env.PLANE_API_KEY;
const WORKSPACE_SLUG = process.env.PLANE_WORKSPACE_SLUG;

// Load structure
const wikiStructure = JSON.parse(fs.readFileSync('$(dirname "$0")/../config/wiki-structure.json', 'utf-8'));

// Axios client
const client = axios.create({
  baseURL: PLANE_URL,
  headers: {
    'X-API-Key': API_KEY,
    'Content-Type': 'application/json'
  }
});

async function createPage(page, parentId = null) {
  console.log(`Creating page: ${page.name}`);
  
  try {
    const response = await client.post(
      `/api/v1/workspaces/${WORKSPACE_SLUG}/pages/`,
      {
        name: page.name,
        description_html: page.content,
        parent: parentId
      }
    );
    
    console.log(`✅ Page created: ${page.name}`);
    
    // Create children recursively
    if (page.children && page.children.length > 0) {
      for (const child of page.children) {
        await createPage(child, response.data.id);
      }
    }
    
    return response.data;
  } catch (error) {
    console.error(`❌ Error creating page ${page.name}:`, error.message);
    throw error;
  }
}

async function main() {
  console.log('Starting Wiki structure creation...\n');
  
  for (const rootPage of wikiStructure.pages) {
    await createPage(rootPage);
  }
  
  console.log('\n✅ Wiki structure created successfully!');
}

main().catch(error => {
  console.error('Fatal error:', error);
  process.exit(1);
});
EOF

# Install axios if needed
if [ ! -d "node_modules/axios" ]; then
    log_info "Installing axios..."
    npm install axios
fi

# Execute script
log_info "Executing Wiki creation script..."
node create-wiki-structure.js

# Cleanup
rm create-wiki-structure.js

log_success "Wiki structure created successfully!"
log_info "Access Wiki at: http://localhost:3000/workspace/wiki"
