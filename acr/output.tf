output "acr_registries" {
  description = "Map of all created ACR registries"
  value = {
    for key, acr in module.acr : key => {
      id           = acr.acr_id
      name         = acr.acr_name
      login_server = acr.login_server
      sku          = acr.sku
      admin_enabled = acr.admin_enabled
      public_access = acr.public_network_access_enabled
    }
  }
}

output "acr_login_servers" {
  description = "List of ACR login servers"
  value       = [for acr in module.acr : acr.login_server]
}

output "acr_names" {
  description = "List of ACR names created"
  value       = [for acr in module.acr : acr.acr_name]
}
