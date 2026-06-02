<!-- BEGIN_TF_DOCS -->
# wanted-cloud/terraform-azure-api-management-workspace

Terraform building block module for an Azure API Management Workspace and its workspace-scoped sub-resources (policy, policy fragments, named values, certificates, API version sets) plus workspace-scoped RBAC role assignments. Instantiate per team or tenant alongside a parent `terraform-azure-api-management` service.

## Table of contents

- [Requirements](#requirements)
- [Providers](#providers)
- [Variables](#inputs)
- [Outputs](#outputs)
- [Resources](#resources)
- [Usage](#usage)
- [Contributing](#contributing)

## Requirements

The following requirements are needed by this module:

- <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) (>= 1.11)

- <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) (>=4.65.0)

## Providers

The following providers are used by this module:

- <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) (4.75.0)

## Required Inputs

The following input variables are required:

### <a name="input_api_management_id"></a> [api\_management\_id](#input\_api\_management\_id)

Description: The ID of the parent Azure API Management service (Classic Premium SKU) that hosts this workspace.

Type: `string`

### <a name="input_display_name"></a> [display\_name](#input\_display\_name)

Description: Human-readable display name of the API Management workspace.

Type: `string`

### <a name="input_name"></a> [name](#input\_name)

Description: Name of the API Management workspace. Used as the workspace identifier on the parent APIM service.

Type: `string`

## Optional Inputs

The following input variables are optional (have default values):

### <a name="input_api_version_sets"></a> [api\_version\_sets](#input\_api\_version\_sets)

Description: Map of workspace-scoped API version sets keyed by the resource name.

Type:

```hcl
map(object({
    display_name        = string
    versioning_scheme   = string
    description         = optional(string, "")
    version_header_name = optional(string, "")
    version_query_name  = optional(string, "")
  }))
```

Default: `{}`

### <a name="input_certificates"></a> [certificates](#input\_certificates)

Description: Map of workspace-scoped certificates keyed by the resource name. Each entry must set exactly one of `certificate_data_base64` (with optional `password`) or `key_vault_secret_id` (with optional `user_assigned_identity_client_id`).

Type:

```hcl
map(object({
    certificate_data_base64          = optional(string)
    password                         = optional(string)
    key_vault_secret_id              = optional(string)
    user_assigned_identity_client_id = optional(string)
  }))
```

Default: `{}`

### <a name="input_description"></a> [description](#input\_description)

Description: Description of the API Management workspace.

Type: `string`

Default: `""`

### <a name="input_metadata"></a> [metadata](#input\_metadata)

Description: Metadata definitions for the module, this is optional construct allowing override of the module defaults defintions of validation expressions, error messages, resource timeouts and default tags.

Type:

```hcl
object({
    resource_timeouts = optional(
      map(
        object({
          create = optional(string, "30m")
          read   = optional(string, "5m")
          update = optional(string, "30m")
          delete = optional(string, "30m")
        })
      ), {}
    )
    tags                     = optional(map(string), {})
    validator_error_messages = optional(map(string), {})
    validator_expressions    = optional(map(string), {})
  })
```

Default: `{}`

### <a name="input_named_values"></a> [named\_values](#input\_named\_values)

Description: Map of workspace-scoped named values keyed by the resource name. Each value supports either a literal `value` or a `value_from_key_vault` reference.

Type:

```hcl
map(object({
    display_name = string
    value        = optional(string)
    secret       = optional(bool, false)
    tags         = optional(list(string), [])
    value_from_key_vault = optional(object({
      secret_id          = string
      identity_client_id = optional(string)
    }))
  }))
```

Default: `{}`

### <a name="input_policy"></a> [policy](#input\_policy)

Description: Optional workspace-scoped policy. Exactly one of `xml_content` or `xml_link` must be set when this variable is not null.

Type:

```hcl
object({
    xml_content = optional(string)
    xml_link    = optional(string)
  })
```

Default: `null`

### <a name="input_policy_fragments"></a> [policy\_fragments](#input\_policy\_fragments)

Description: Map of workspace-scoped policy fragments keyed by the resource name.

Type:

```hcl
map(object({
    xml_content = string
    description = optional(string, "")
    xml_format  = optional(string, "")
  }))
```

Default: `{}`

### <a name="input_role_assignments"></a> [role\_assignments](#input\_role\_assignments)

Description: List of workspace-scoped role assignments. Each entry is forwarded to `azurerm_role_assignment` scoped at the workspace ID.

Type:

```hcl
list(object({
    role_definition_name = optional(string, "")
    role_definition_id   = optional(string, "")
    principal_id         = string
    principal_type       = optional(string, "")
    condition            = optional(string, "")
    condition_version    = optional(string, "")
    description          = optional(string, "")
    name                 = optional(string, "")
  }))
```

Default: `[]`

## Outputs

The following outputs are exported:

### <a name="output_api_management_id"></a> [api\_management\_id](#output\_api\_management\_id)

Description: Pass-through of the parent Azure API Management service ID.

### <a name="output_api_version_sets"></a> [api\_version\_sets](#output\_api\_version\_sets)

Description: Map of workspace-scoped API version set resources keyed by their resource name.

### <a name="output_certificates"></a> [certificates](#output\_certificates)

Description: Map of workspace-scoped certificate resources keyed by their resource name.

### <a name="output_named_values"></a> [named\_values](#output\_named\_values)

Description: Map of workspace-scoped named value resources keyed by their resource name.

### <a name="output_policy"></a> [policy](#output\_policy)

Description: The workspace-scoped policy resource, or null when no policy was supplied.

### <a name="output_policy_fragments"></a> [policy\_fragments](#output\_policy\_fragments)

Description: Map of workspace-scoped policy fragment resources keyed by their resource name.

### <a name="output_role_assignments"></a> [role\_assignments](#output\_role\_assignments)

Description: Map of workspace-scoped role assignments keyed by `<principal_id>|<role_definition_name_or_id>`.

### <a name="output_workspace"></a> [workspace](#output\_workspace)

Description: The full Azure API Management workspace resource.

### <a name="output_workspace_id"></a> [workspace\_id](#output\_workspace\_id)

Description: The ID of the Azure API Management workspace. Pass this to sibling API and gateway modules.

### <a name="output_workspace_name"></a> [workspace\_name](#output\_workspace\_name)

Description: The name of the Azure API Management workspace.

## Resources

The following resources are used by this module:

- [azurerm_api_management_workspace.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_workspace) (resource)
- [azurerm_api_management_workspace_api_version_set.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_workspace_api_version_set) (resource)
- [azurerm_api_management_workspace_certificate.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_workspace_certificate) (resource)
- [azurerm_api_management_workspace_named_value.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_workspace_named_value) (resource)
- [azurerm_api_management_workspace_policy.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_workspace_policy) (resource)
- [azurerm_api_management_workspace_policy_fragment.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_workspace_policy_fragment) (resource)
- [azurerm_role_assignment.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/role_assignment) (resource)

## Usage

> For more detailed examples navigate to `examples` folder of this repository.

This module provisions an Azure API Management **Workspace** and its workspace-scoped sub-resources on top of an existing parent Azure API Management service. Use it per team or per tenant to give independent groups their own isolated API catalog, policies, named values, certificates and API version sets while sharing a single APIM control plane.

### When to use this module

- You operate a multi-tenant or multi-team APIM platform and want catalog isolation without standing up a new APIM service per team.
- You want workspace-scoped RBAC so each team can self-serve APIs, named values and policy fragments without touching service-wide configuration.

### Requirements on the parent APIM service

Azure API Management Workspaces require the **Classic Premium** SKU on the parent `azurerm_api_management`. Workspaces are not supported on Consumption, Developer, Basic, Standard or the v2 SKUs. Pass the parent service ID via the `api_management_id` input.

### What lives here vs. what lives in the service module

This module wraps every workspace-scoped resource currently exposed by the azurerm provider:

- `azurerm_api_management_workspace` (the workspace itself)
- `azurerm_api_management_workspace_policy`
- `azurerm_api_management_workspace_policy_fragment`
- `azurerm_api_management_workspace_named_value`
- `azurerm_api_management_workspace_certificate`
- `azurerm_api_management_workspace_api_version_set`
- `azurerm_role_assignment` scoped at the workspace ID

The following resources do **not** have workspace-scoped variants in the azurerm provider yet and must be created in the parent **service** module (e.g. `terraform-azure-api-management`) against the parent APIM:

- Backends (`azurerm_api_management_backend`)
- Products (`azurerm_api_management_product`)
- Subscriptions, groups and tags

Track upstream additions via the [terraform-provider-azurerm issues list](https://github.com/hashicorp/terraform-provider-azurerm/issues).

### Workspace RBAC

Use the `role_assignments` input to grant teams workspace-scoped permissions. Built-in role names commonly used here include:

- `API Management Workspace Contributor`
- `API Management Workspace Reader`
- `API Management Workspace API Developer`
- `API Management Workspace API Product Manager`

See the [with-rbac example](./examples/with-rbac/main.tf) for the exact shape.

Module was also published via Terraform Registry and can be used as a module from the registry.

```hcl
module "example" {
  source  = "wanted-cloud/api-management-workspace/azure"
  version = "x.y.z"
}
```

### Basic usage example

The minimal usage for the module is as follows:

```hcl
module "example" {
  source = "../.."

  api_management_id = "/subscriptions/4c9233a8-b427-4590-8320-71830d3eac1f/resourceGroups/example-rg/providers/Microsoft.ApiManagement/service/example-apim"
  name              = "example"
  display_name      = "Example Workspace"
}
```

### RBAC usage example

Granting a team workspace-scoped permissions:

```hcl
// In real usage the principal_id would come from a data source such as:
//   data "azuread_group" "team_a" { display_name = "team-a" }
// and be referenced as data.azuread_group.team_a.object_id.
module "example" {
  source = "../.."

  api_management_id = "/subscriptions/4c9233a8-b427-4590-8320-71830d3eac1f/resourceGroups/example-rg/providers/Microsoft.ApiManagement/service/example-apim"
  name              = "team-a"
  display_name      = "Team A Workspace"

  role_assignments = [{
    role_definition_name = "API Management Workspace Contributor"
    principal_id         = "00000000-0000-0000-0000-000000000000"
  }]
}
```
## Contributing

_Contributions are welcomed and must follow [Code of Conduct](https://github.com/wanted-cloud/.github?tab=coc-ov-file) and common [Contributions guidelines](https://github.com/wanted-cloud/.github/blob/main/docs/CONTRIBUTING.md)._

> If you'd like to report security issue please follow [security guidelines](https://github.com/wanted-cloud/.github?tab=security-ov-file).
---
<sup><sub>_2025 &copy; All rights reserved - WANTED.solutions s.r.o._</sub></sup>
<!-- END_TF_DOCS -->