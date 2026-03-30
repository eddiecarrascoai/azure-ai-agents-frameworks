# "Zero to Agent" in minutes.

## 📘 Azure AI Agent Framework: End-to-End Guide
This guide covers the three pillars of our framework: Provisioning the cloud, Connecting the code, and Running the agent.

### Phase 1: Infrastructure (The Foundation)
Before writing code, we must deploy the "Agent Backbone" using Terraform.
```bash
Initialize: terraform init

Deploy: terraform apply -auto-approve

Capture Outputs: Run terraform output to get your AZURE_OPENAI_ENDPOINT and AZURE_CLIENT_ID. You will need these for your environment variables.
```

### Phase 2: The Code (The Brain)
We use a System-Message-Driven approach. The agent's "personality" and "capabilities" are defined by its prompt and the tools we give it.

1. Secure Connection (Identity-Based)
Instead of API keys, we use the azure-identity library. This is the most secure way to connect in a corporate environment.

```python
import os
from azure.identity import DefaultAzureCredential, get_bearer_token_provider
from openai import AzureOpenAI

# Initialize Identity
# Locally: Uses your 'az login' credentials
# In Azure: Uses the Managed Identity from compute.tf
credential = DefaultAzureCredential()
token_provider = get_bearer_token_provider(credential, "https://cognitiveservices.azure.com/.default")

client = AzureOpenAI(
    azure_ad_token_provider=token_provider,
    azure_endpoint=os.getenv("AZURE_OPENAI_ENDPOINT"),
    api_version="2024-08-01-preview"
)
```
### 2. The Agent Implementation
Our agent follows the ReAct (Reason + Act) loop. We provide it a "System Prompt" that tells it how to behave.

```python
SYSTEM_PROMPT = """
You are a 'Wild at Heart' Investment Assistant. 
You have access to real-time tools. 
If you don't know an answer, use a tool. Do not hallucinate.
Always explain your reasoning before taking an action.
"""


def run_agent(user_query):
    # This is a simplified representation of the agent loop
    response = client.chat.completions.create(
        model="gpt-4o",
        messages=[
            {"role": "system", "content": SYSTEM_PROMPT},
            {"role": "user", "content": user_query}
        ],
        tools=[{ "type": "function", "function": { "name": "get_stock_price", ... } }]
    )
    return response.choices[0].message.content
```

### Phase 3: Deployment (The Host)
Once your code is ready, we package it as a Docker container and push it to the Azure Container App we provisioned in compute.tf.

Build the Image:

``bash
docker build -t my-agent:v1 .
docker build -t my-agent:v1 .
```

Push to Registry:
```bash
docker push myregistry.azurecr.io/my-agent:v1
```
Update Container App:

Update Container App:

```bash
az containerapp update -n ai-agent-app -g ai-agent-framework-rg --image myregistry.azurecr.io/my-agent:v1
```
Once deployed, the agent is accessible via an HTTPS endpoint.

#### Interaction Patterns
##### Via API
Send a POST request with a JSON body: {"query": "Should I buy more MSFT?"}.

Via Web Interface: You can wrap the agent in a simple Streamlit UI for stakeholders to test.

Via Logic Apps: Trigger the agent based on an email or a message in Microsoft Teams.