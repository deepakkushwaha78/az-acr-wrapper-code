customer_code       = "BP"
environment         = "DEV"
project_name        = "ClientProject"
resource_group_name = "buildpiper"

location            = "Central India"

common_tags = {
  CC-Project    = "BP_DEV"
  Customer-Code = "BP"
  Environment   = "DEV"
  Project       = "ClientProject"
}

# Current client requirement: Single ACR
acr_configs = {
  "" = {
    acr_name                      = "bpacrdevng02"
    sku                           = "Premium"
    admin_enabled                 = false  # RBAC Registry Permissions (no admin user)
    public_network_access_enabled = false  # Private connectivity
    tags = {
      Name = "BP_ACR_DEV"
      CC   = "BP_DEV_ACR"
    }
    # georeplications = []  # No geo-replication as per client requirement
    georeplications = [
      {
        location                  = "South India"
        zone_redundancy_enabled   = false
        regional_endpoint_enabled = true  # Global endpoint routing: false = disabled, true = enabled
      },
      {
        location                  = "East US"
        zone_redundancy_enabled   = false
        regional_endpoint_enabled = true  # Global endpoint routing: false = disabled, true = enabled
        
      },
      {
        location                  = "Japan East"
        zone_redundancy_enabled   = false
        regional_endpoint_enabled = false
      }
    ]
  }
}

# FUTURE: To create multiple ACRs, uncomment and modify below:
# acr_configs = {
#   "" = {
#     sku                           = "Premium"
#     admin_enabled                 = false
#     public_network_access_enabled = false
#     tags = {
#       Name = "BP_ACR_DEV_PRIMARY"
#       CC   = "BP_DEV_ACR"
#       Type = "Primary"
#     }
#     georeplications = [
#       {
#         location                = "South India"
#         zone_redundancy_enabled = false
#       }
#     ]
#   }
#   
#   "test" = {
#     sku                           = "Standard"
#     admin_enabled                 = true
#     public_network_access_enabled = true
#     tags = {
#       Name = "BP_ACR_DEV_TESTING"
#       CC   = "BP_DEV_ACR_TEST"
#       Type = "Testing"
#     }
#     georeplications = []
#   }
#   
#   "backup" = {
#     sku                           = "Basic"
#     admin_enabled                 = false
#     public_network_access_enabled = false
#     tags = {
#       Name = "BP_ACR_DEV_BACKUP"
#       CC   = "BP_DEV_ACR_BAK"
#       Type = "Backup"
#     }
#     georeplications = []
#   }
# }
