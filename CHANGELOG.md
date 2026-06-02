# Changelog

All notable changes to this module will be documented in this file.

## [Unreleased]

### Added
- Initial implementation of `terraform-azure-api-management-workspace` building block.
- `azurerm_api_management_workspace` resource as the primary resource.
- Workspace-scoped sub-resources: policy, policy fragments, named values, certificates, API version sets.
- Workspace-scoped RBAC via `azurerm_role_assignment`.
- Examples: `examples/base/`, `examples/with-rbac/`.
- Provider pin: `azurerm >= 4.65.0`, Terraform `>= 1.11`.

### Notes
- Example directory naming follows the repository template convention (`examples/base/`) rather than `examples/basic/`; the RBAC example lives under `examples/with-rbac/`.
- Workspace-scoped backends, products, subscriptions, groups, and tags are NOT yet exposed by the azurerm provider — these must be managed by the parent `terraform-azure-api-management` service module against the workspace's parent APIM. See provider tracking issues at https://github.com/hashicorp/terraform-provider-azurerm/issues.
- Azure API Management Workspaces require the Classic Premium SKU on the parent APIM service.
