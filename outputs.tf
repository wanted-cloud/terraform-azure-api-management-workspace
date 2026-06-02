output "workspace" {
  description = "The full Azure API Management workspace resource."
  value       = azurerm_api_management_workspace.this
}

output "workspace_id" {
  description = "The ID of the Azure API Management workspace. Pass this to sibling API and gateway modules."
  value       = azurerm_api_management_workspace.this.id
}

output "workspace_name" {
  description = "The name of the Azure API Management workspace."
  value       = azurerm_api_management_workspace.this.name
}

output "api_management_id" {
  description = "Pass-through of the parent Azure API Management service ID."
  value       = var.api_management_id
}

output "named_values" {
  description = "Map of workspace-scoped named value resources keyed by their resource name."
  value       = azurerm_api_management_workspace_named_value.this
}

output "certificates" {
  description = "Map of workspace-scoped certificate resources keyed by their resource name."
  value       = azurerm_api_management_workspace_certificate.this
}

output "policy_fragments" {
  description = "Map of workspace-scoped policy fragment resources keyed by their resource name."
  value       = azurerm_api_management_workspace_policy_fragment.this
}

output "api_version_sets" {
  description = "Map of workspace-scoped API version set resources keyed by their resource name."
  value       = azurerm_api_management_workspace_api_version_set.this
}

output "policy" {
  description = "The workspace-scoped policy resource, or null when no policy was supplied."
  value       = try(azurerm_api_management_workspace_policy.this[0], null)
}

output "role_assignments" {
  description = "Map of workspace-scoped role assignments keyed by `<principal_id>|<role_definition_name_or_id>`."
  value       = azurerm_role_assignment.this
}
