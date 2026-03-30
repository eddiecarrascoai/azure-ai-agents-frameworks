# Azure AI Agent Framework 🤖

This repository provides a standardized architecture and set of templates for building, deploying, and scaling AI Agents on Azure. Our goal is to move from experimental scripts to production-ready, consistent agentic workflows.

## 🛠 Tech Stack Overlap (The Core)

All examples in this repo leverage the following core technologies to ensure consistency:

| Layer | Technology | Azure Implementation |
| :--- | :--- | :--- |
| **Intelligence** | Python 3.10+ | Azure OpenAI Service |
| **Orchestration** | Semantic Kernel / AutoGen | Azure AI Foundry |
| **Compute** | Docker | Azure Container Apps (ACA) |
| **Memory** | Vector Embeddings | Azure AI Search |
| **Persistence** | JSON / NoSQL | Azure Cosmos DB |
| **Observability** | OpenTelemetry | Azure Monitor / Application Insights |

## 🏗 Common Agent Patterns

1. **The Specialist (Tool-User):** An agent focused on executing specific Python functions or API calls.
2. **The Researcher (RAG-Agent):** An agent optimized for searching deep documentation and synthesizing answers.
3. **The Multi-Agent Team:** A "Manager" agent coordinating "Worker" agents to solve multi-faceted problems.

## 🚀 Getting Started

### Prerequisites
- [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/)
- [Docker Desktop](https://www.docker.com/products/docker-desktop/)
- [Python 3.10+](https://www.python.org/)
- An active Azure Subscription with **Azure OpenAI** access.

### Quick Start
1. **Clone the repo:**
   ```bash
   git clone [https://github.com/your-org/azure-ai-agents-framework.git](https://github.com/your-org/azure-ai-agents-framework.git)