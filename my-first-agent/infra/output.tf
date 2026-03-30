output "resource_group_name" {
  value = azurerm_resource_group.rg.name
}

output "azure_openai_endpoint" {
  value     = azurerm_cognitive_account.openai.endpoint
  sensitive = false
}

output "azure_search_endpoint" {
  value = "https://${azurerm_search_service.search.name}.search.windows.net"
}

output "cosmos_endpoint" {
  value = azurerm_cosmosdb_account.cosmos.endpoint
}

output "managed_identity_client_id" {
  description = "Use this in DefaultAzureCredential(client_id=...)"
  value       = azurerm_user_assigned_identity.agent_id.client_id
}

output "container_app_url" {
  value = azurerm_container_app.agent.latest_revision_fqdn
}