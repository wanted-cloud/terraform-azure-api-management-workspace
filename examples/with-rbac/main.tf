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
