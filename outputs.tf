output "application_id" {
  value       = azuread_application.this.id
  description = "The ID of the created Entra ID application"
}

output "client_id" {
  value       = azuread_application.this.client_id
  description = "Client ID of the App Registration"
}

output "federated_identities" {
  value = {
    for k, v in azuread_application_federated_identity_credential.this :
    k => v.subject
  }
  description = "Map of federated identity subjects by env+phase key"
}
