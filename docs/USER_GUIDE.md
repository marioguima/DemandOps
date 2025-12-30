# DemandOps User Guide

## Getting Started

### Prerequisites

- DemandOps installed (see [INSTALL.md](INSTALL.md))
- Plane workspace created
- API key generated
- Wiki structure populated

### First Steps

1. **Access Plane**: http://localhost:3000
2. **Create Workspace**: Follow Plane's setup wizard
3. **Populate Wiki**: Add your company documentation
4. **Generate API Key**: Settings > API Tokens

---

## Using DemandOps

### In Your IDE (Antigravity, Cursor, etc.)

#### 1. Install DemandOps Module

```bash
cd your-project
npx bmad-method@alpha install
# Select "demandops-module" during installation
```

#### 2. Process a Demand

In your IDE:

```
*processar-demanda
```

Or:

```
@analisador
```

Then describe your demand.

### Example Session

```
You: *processar-demanda

DemandOps: ⏳ Loading company context from Wiki...

✅ Context loaded:
- 15 pages from Company Structure
- 8 pages from Products
- Total: 23 pages

What is your demand?

You: "PDF generation is slow, takes 10s for 50 pages"

DemandOps: [Processing with full context]

📊 ANALYSIS:
- Type: Performance
- Impact: High (product and business)
- Urgency: High

🎯 CLASSIFICATION:
- Primary Area: Software Engineering (95%)
- Secondary: SRE (70%)

✅ VALIDATION:
- Status: Aligned (88/100)
- Reinforces product vision

📦 STRUCTURE:
- 1 epic
- 4 stories
- 12 tasks

🚀 PUBLISHING TO PLANE...

✅ COMPLETE!
- 17 issues created
- Epic: CONT-234
```

---

## Workflows

### `*processar-demanda`

Full pipeline:
1. Load context from Wiki
2. Analyze demand
3. Classify into areas
4. Validate alignment
5. Generate structure
6. Publish to Plane

### `*analisar-ideia`

Exploratory analysis without creating tasks:
1. Load context
2. Analyze
3. Classify
4. Validate
5. Report (no tasks created)

### `*validar-alinhamento`

Quick validation:
1. Load product vision
2. Validate demand
3. Report alignment score

---

## Wiki Structure

### Recommended Organization

```
Wiki/
├── Company Structure/
│   ├── Vision
│   ├── Organization Chart
│   └── Areas/
│       ├── Product
│       ├── Engineering
│       └── ...
├── Products/
│   ├── Product A/
│   │   ├── Vision
│   │   └── Capabilities
│   └── Product B/
└── Platform/
    └── Technical Vision
```

### Best Practices

1. **Keep docs updated**: Wiki is the source of truth
2. **Use clear titles**: Helps with search
3. **Link related pages**: Create connections
4. **Version important docs**: Use Plane's version history

---

## Tips

### For Better Results

1. **Be specific**: "PDF slow" → "PDF generation takes 10s for 50 pages"
2. **Provide context**: Mention affected users, frequency, impact
3. **Include examples**: Screenshots, error messages, etc.

### Customization

Edit agent configurations in:
```
.bmad/modules/demandops-module/agents/
```

---

## Troubleshooting

### Common Issues

**"Context not loading"**
- Check Plane is running
- Verify API key
- Check MCP configuration

**"Wrong area classification"**
- Update Wiki documentation
- Add more details to area pages
- Refine area responsibilities

**"Validation fails"**
- Check product vision is in Wiki
- Ensure vision is up to date
- Review validation criteria

For more help, see [TROUBLESHOOTING.md](TROUBLESHOOTING.md).

---

## Advanced Usage

### Custom Agents

Create your own agents for specific domains:

```yaml
# .bmad/modules/demandops-module/agents/custom.agent.yaml
name: "Custom Agent"
role: "Your specific role"
expertise:
  - "Domain knowledge 1"
  - "Domain knowledge 2"
```

### Custom Workflows

Define new workflows:

```yaml
# .bmad/modules/demandops-module/workflows/custom/workflow.yaml
name: "Custom Workflow"
steps:
  - step: 1
    agent: "custom"
    # ...
```

---

## Support

- [GitHub Discussions](https://github.com/demandops/demandops/discussions)
- [Discord](https://discord.gg/demandops)
- [Documentation](https://demandops.org/docs)
