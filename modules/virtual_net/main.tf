resource "azurerm_virtual_network" "env_vnet" {
    for_each = var.env_vnet
    name = each.value.vnet
    location = each.value.location
    resource_group_name = each.value.rgname
    address_space = each.value.address_space
    dynamic "subnet" {
    for_each = each.value.subnet
    content {
      name = subnet.value.subnet_name
      address_prefixes = subnet.value.address_prefixes
    }
  }

    tags = {
        owner = "var.owner"
    }
}