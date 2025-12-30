# DemandOps Architecture

## Overview

DemandOps is an intelligent demand management system that transforms unstructured requests into structured work items using AI agents and company context.

## System Components

### 1. Plane (Project Management + Wiki)

- **Purpose**: Central hub for documentation and task management
- **Wiki**: Stores company knowledge (Confluence-like)
- **Issues**: Manages work items (Jira-like)
- **API**: RESTful API for programmatic access

### 2. Plane MCP Server

- **Purpose**: Provides Model Context Protocol interface to Plane
- **Features**:
  - 18 Pages/Wiki tools
  - Issue management tools
  - Authentication
- **Implementation**: Node.js server using @modelcontextprotocol/sdk

### 3. BMAD Method

- **Purpose**: AI agent framework for collaborative workflows
- **Features**:
  - Modular agent system
  - Workflow engine
  - Custom module support
- **Integration**: Hosts DemandOps module

### 4. DemandOps Module

- **Purpose**: Specialized agents for demand management
- **Agents**:
  - **Analyzer**: Extracts intent and context
  - **Classifier**: Maps to company areas
  - **Validator**: Checks alignment with vision
  - **Structurer**: Generates work items

## Data Flow

```
1. User Input (Demand)
   ↓
2. Context Loader
   - Loads company docs from Wiki
   - Loads product vision
   - Loads area definitions
   ↓
3. Analyzer Agent
   - Extracts intent
   - Identifies stakeholders
   - Determines impact/urgency
   ↓
4. Classifier Agent
   - Maps to company areas
   - Calculates relevance
   - Identifies cross-functional needs
   ↓
5. Validator Agent
   - Checks product alignment
   - Validates against vision
   - Identifies concerns
   ↓
6. Structurer Agent
   - Creates epics
   - Generates stories
   - Defines tasks
   ↓
7. Plane Integration
   - Creates issues
   - Links relationships
   - Assigns to teams
```

## Technology Stack

### Backend
- **Plane**: Python (Django)
- **Plane MCP**: Node.js + TypeScript
- **BMAD**: Node.js + TypeScript

### Storage
- **PostgreSQL**: Plane database
- **Redis**: Caching and sessions
- **MinIO**: File storage

### AI/ML
- **LLM**: Client's active LLM (via MCP)
- **Context**: Wiki-based RAG

### Deployment
- **Docker**: Containerization
- **Docker Compose**: Orchestration

## Security

- API key authentication
- Session-based auth for MCP
- Role-based access control (Plane)
- Encrypted connections

## Scalability

- Horizontal scaling via Docker
- Caching layer (Redis)
- Async processing (BullMQ)
- Database connection pooling

## Extension Points

1. **Custom Agents**: Add new specialized agents
2. **Custom Workflows**: Define new processing flows
3. **Custom Integrations**: Connect to other tools
4. **Custom Validators**: Add domain-specific validation

---

For implementation details, see the [source code](https://github.com/demandops/demandops).
