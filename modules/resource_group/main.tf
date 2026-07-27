resource "azurerm_resource_group" "env_rg" {
    for_each = var.env_rg
    name = each.value.rgname
    location = each.value.location
tags = {
    Owner = var.owner
  }
}