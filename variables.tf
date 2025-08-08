variable "app_name" {
  type        = string
  description = "Display name for the App Registration"
}

variable "project_name" {
  type        = string
  description = "Terraform Cloud project name (used in subject)"
}

variable "terraform_organization" {
  type        = string
  description = "Terraform Cloud organization name (used in subject)"
}

variable "environments" {
  type        = list(string)
  description = "List of environments (e.g. [\"Development\", \"Production\"])"
}

variable "tenant_id" {
  type        = string
  description = "Azure Tenant ID where the app should be created"
}

variable "client_id" {
  type        = string
  description = "Client ID of the Azure service principal used to authenticate"
}

variable "client_secret" {
  type        = string
  description = "Client secret of the Azure service principal"
  sensitive   = true
}
