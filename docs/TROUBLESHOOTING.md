# Troubleshooting Guide

## Common Issues

### Installation Issues

#### "Docker not found"

**Problem**: Docker is not installed or not in PATH

**Solution**:
```bash
# Install Docker Desktop (Windows/Mac)
# Or Docker Engine (Linux)
# Verify: docker --version
```

#### "Permission denied" on scripts

**Problem**: Scripts don't have execute permission

**Solution**:
```bash
chmod +x install.sh
chmod +x scripts/*.sh
chmod +x scripts/utils/*.sh
```

#### "GitHub CLI not found"

**Problem**: `gh` command not available

**Solution**:
```bash
# Install GitHub CLI
# Windows: winget install GitHub.cli
# Mac: brew install gh
# Linux: See https://cli.github.com/

# Authenticate
gh auth login
```

---

### Plane Issues

#### "Plane not starting"

**Problem**: Docker containers fail to start

**Solution**:
```bash
# Check logs
cd plane
docker compose logs

# Common fixes:
# 1. Port already in use
docker compose down
# Change ports in docker-compose.yml

# 2. Not enough resources
# Increase Docker memory/CPU limits

# 3. Database issues
docker compose down -v  # WARNING: Deletes data
docker compose up -d
```

#### "Can't access Plane UI"

**Problem**: http://localhost:3000 not responding

**Solution**:
```bash
# Check if containers are running
docker ps | grep plane

# Check specific container logs
docker logs plane-web
docker logs plane-api

# Restart containers
docker compose restart
```

#### "API key not working"

**Problem**: Authentication fails with API key

**Solution**:
1. Generate new API key in Plane: Settings > API Tokens
2. Copy the full key
3. Update `~/.gemini/mcp_config.json`
4. Restart your IDE

---

### MCP Issues

#### "MCP server not found"

**Problem**: Antigravity/IDE can't find MCP server

**Solution**:
```bash
# Verify MCP config exists
cat ~/.gemini/mcp_config.json

# Check path to server
ls -la /path/to/plane-mcp-server/dist/index.js

# Update config with correct path
```

#### "Context not loading"

**Problem**: Wiki context not being loaded

**Solution**:
1. Verify Plane is running
2. Check API key is correct
3. Verify workspace slug
4. Test MCP manually:
```bash
node /path/to/plane-mcp-server/dist/index.js
```

---

### BMAD Issues

#### "Module not found"

**Problem**: DemandOps module not installed

**Solution**:
```bash
# In your project
npx bmad-method@alpha install

# Select custom module
# Point to: /path/to/DemandOps/modules/demandops-module
```

#### "Workflow not working"

**Problem**: `*processar-demanda` not found

**Solution**:
1. Verify module is installed in `.bmad/modules/`
2. Check workflow files exist
3. Reload IDE window
4. Try: `*workflow-init` first

---

### Wiki Issues

#### "Pages not created"

**Problem**: Wiki structure script fails

**Solution**:
```bash
# Check Plane API is accessible
curl http://localhost:8000/api/health

# Verify API key
export PLANE_API_KEY="your-key"
export PLANE_WORKSPACE_SLUG="your-workspace"

# Run script manually
cd DemandOps
node scripts/04-create-wiki.sh
```

#### "Can't find pages"

**Problem**: Context loader can't find Wiki pages

**Solution**:
1. Check pages exist in Plane Wiki
2. Verify page names match expected structure
3. Check MCP Pages tools are working:
```javascript
// Test in IDE
call_tool("list_pages", {})
```

---

### Performance Issues

#### "Slow context loading"

**Problem**: Takes too long to load Wiki context

**Solution**:
1. Reduce number of pages loaded
2. Implement caching (already in code)
3. Use more specific searches
4. Consider local index

#### "High memory usage"

**Problem**: System uses too much RAM

**Solution**:
1. Limit Docker container memory
2. Reduce concurrent processes
3. Clear Docker cache:
```bash
docker system prune
```

---

### Network Issues

#### "Can't connect to Plane"

**Problem**: Connection refused or timeout

**Solution**:
```bash
# Check if Plane is listening
netstat -an | grep 3000
netstat -an | grep 8000

# Check firewall
# Windows: Allow Docker in Windows Firewall
# Linux: sudo ufw allow 3000,8000/tcp

# Check Docker network
docker network ls
docker network inspect plane_default
```

---

## Getting More Help

### Logs to Check

1. **Plane logs**:
```bash
docker compose logs -f
```

2. **MCP logs**:
Check IDE console/output

3. **BMAD logs**:
Check `.bmad/logs/`

### Information to Provide

When asking for help, include:

1. Operating System and version
2. Docker version
3. Node.js version
4. Error messages (full text)
5. Relevant logs
6. Steps to reproduce

### Support Channels

- [GitHub Issues](https://github.com/demandops/demandops/issues)
- [GitHub Discussions](https://github.com/demandops/demandops/discussions)
- [Discord](https://discord.gg/demandops)

---

## Known Issues

### Windows-Specific

- **Line endings**: Scripts may need CRLF → LF conversion
  ```bash
  dos2unix scripts/*.sh
  ```

- **Path separators**: Use forward slashes in configs

### Mac-Specific

- **Docker Desktop**: Needs to be running before installation
- **Rosetta**: M1/M2 Macs may need Rosetta for some containers

### Linux-Specific

- **Docker permissions**: User needs to be in `docker` group
  ```bash
  sudo usermod -aG docker $USER
  # Log out and back in
  ```

---

**Still having issues?** Open an issue on GitHub with details!
