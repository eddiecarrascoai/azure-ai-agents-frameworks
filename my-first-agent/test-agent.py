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