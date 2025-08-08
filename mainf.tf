# App registration
resource "azuread_application" "this" {
  provider     = azuread.target
  display_name = var.app_name
}

# Service principal
resource "azuread_service_principal" "this" {
  provider  = azuread.target
  client_id = azuread_application.this.client_id
}

# Federated Identity Credentials
resource "azuread_application_federated_identity_credential" "this" {
  provider = azuread.target

  for_each = {
    for pair in local.env_phase_pairs : pair.key => pair
  }

  application_id = azuread_application.this.id
  display_name   = "hcp-terraform-oidc-${each.key}"
  description    = "Terraform OIDC Credential for ${each.value.env} ${each.value.phase} Phase"
  audiences      = ["api://AzureADTokenExchange"]
  issuer         = "https://app.terraform.io"
  subject        = "organization:${var.terraform_organization}:project:${var.project_name}:workspace:${each.value.env}:run_phase:${each.value.phase}"
}
