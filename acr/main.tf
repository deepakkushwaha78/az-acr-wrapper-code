module "acr" {
  #source = "../../../../azure-modules/newgen_terraform/modules/terraform-azure-acr"
  source = "git::https://github.com/ot-client/newgen_terraform.git//modules/terraform-azure-acr?ref=azure-modules-change"
  for_each = var.acr_configs

  acr_name                      = each.value.acr_name
  resource_group_name           = var.resource_group_name
  location                      = var.location
  sku                           = each.value.sku
  admin_enabled                 = each.value.admin_enabled
  public_network_access_enabled = each.value.public_network_access_enabled
  tags                          = merge(var.common_tags, each.value.tags)
  georeplications               = [for gr in each.value.georeplications : {
    location                  = gr.location
    zone_redundancy_enabled   = gr.zone_redundancy_enabled
    regional_endpoint_enabled = gr.regional_endpoint_enabled
  }]
}
