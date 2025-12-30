# DemandOps Installation Guide

## Prerequisites

### Required Software

- **Git** (>= 2.30)
- **Docker** and **Docker Compose** (>= 2.0)
- **Node.js** (>= 20.0)
- **npm** (>= 10.0)
- **GitHub CLI** (`gh`) - for automatic forks

### Verify Installation

```bash
git --version
docker --version
docker compose version
node --version
npm --version
gh --version
```

---

## Quick Install

```bash
curl -fsSL https://raw.githubusercontent.com/demandops/demandops/main/install.sh | bash
```

---

## Manual Installation

### 1. Clone Repository

```bash
git clone https://github.com/demandops/demandops.git
cd demandops
```

### 2. Run Installer

```bash
chmod +x install.sh
./install.sh
```

The installer will:
1. Fork and install Plane
2. Fork and install BMAD Method
3. Install Plane MCP Server with Pages support
4. Create Wiki structure
5. Configure everything

### 3. Access Plane

Open http://localhost:3000 and:
1. Create your workspace
2. Generate API key (Settings > API Tokens)
3. Configure the Wiki

---

## Configuration

### Plane MCP Server

Edit `~/.gemini/mcp_config.json`:

```json
{
  "mcpServers": {
    "plane": {
      "command": "node",
      "args": ["/path/to/plane-mcp-server/dist/index.js"],
      "env": {
        "PLANE_API_KEY": "your-api-key",
        "PLANE_WORKSPACE_SLUG": "your-workspace",
        "PLANE_API_HOST_URL": "http://localhost:8000"
      }
    }
  }
}
```

### DemandOps Module

Install in your projects:

```bash
npx bmad-method@alpha install
# Include demandops-module during installation
```

---

## Verification

```bash
# Check Plane
curl http://localhost:3000/api/health

# Check if containers are running
docker ps | grep plane
```

---

## Next Steps

1. ✅ Create workspace in Plane
2. ✅ Generate API key
3. ✅ Configure Wiki structure
4. ✅ Install DemandOps module in projects
5. ✅ Test demand processing

---

## Troubleshooting

See [TROUBLESHOOTING.md](TROUBLESHOOTING.md) for common issues and solutions.
