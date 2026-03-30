# 1. Provider & Versioning
terraform {
  required_version = ">= 1.5.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.90.0"
    }
  }
}

provider "azurerm" {
  features {}
}

# 2. Variables for Consistency
variable "prefix" {
  default     = "ai-agent-framework"
  description = "Prefix for all resource names"
}

variable "location" {
  default = "eastus"
}

# 3. Core Resource Group
resource "azurerm_resource_group" "rg" {
  name     = "${var.prefix}-rg"
  location = var.location
}

# 4. THE IDENTITY (The most important piece)
# This identity will be assumed by the Agent code.
resource "azurerm_user_assigned_identity" "agent_id" {
  name                = "${var.prefix}-identity"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
}

# 5. AZURE OPENAI (The Brain)
resource "azurerm_cognitive_account" "openai" {
  name                = "${var.prefix}-openai"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  kind                = "OpenAI"
  sku_name            = "S0"
}

# Deploy GPT-4o model
resource "azurerm_cognitive_deployment" "gpt4o" {
  name                 = "gpt-4o"
  cognitive_account_id = azurerm_cognitive_account.openai.id
  model {
    format  = "OpenAI"
    name    = "gpt-4o"
    version = "2024-05-13" # Or latest available
  }
  sku {
    name     = "Standard"
    capacity = 10 # 10k TPM for dev
  }
}

# 6. AZURE AI SEARCH (The Memory)
resource "azurerm_search_service" "search" {
  name                = "${var.prefix}-search"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  sku                 = "basic" # Basic supports vector search
}

# 7. THE WIRING (RBAC Assignments)
# Grant the Agent Identity permission to use OpenAI
resource "azurerm_role_assignment" "openai_user" {
  scope                = azurerm_cognitive_account.openai.id
  role_definition_name = "Cognitive Services OpenAI User"
  principal_id         = azurerm_user_assigned_identity.agent_id.principal_id
}

# Grant the Agent Identity permission to query Search indexes
resource "azurerm_role_assignment" "search_contributor" {
  scope                = azurerm_search_service.search.id
  role_definition_name = "Search Index Data Contributor"
  principal_id         = azurerm_user_assigned_identity.agent_id.principal_id
}

# 8. OUTPUTS
output "openai_endpoint" {
  value = azurerm_cognitive_account.openai.endpoint
}

output "search_endpoint" {
  value = "https://${azurerm_search_service.search.name}.search.windows.net"
}

output "client_id" {
  value = azurerm_user_assigned_identity.agent_id.client_id
}