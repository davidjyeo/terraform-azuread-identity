terraform {
  required_providers {
    azuread = {
      source = "hashicorp/azuread"
    }
  }
}

provider "azuread" {
  alias         = "target"
  tenant_id     = var.tenant_id
  client_id     = var.client_id
  client_secret = var.client_secret
}
