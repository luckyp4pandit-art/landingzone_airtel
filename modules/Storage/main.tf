resource "azurerm_storage_account" "stblock" {
    for_each = var.envstore
    name = each.value.stname
    location = each.value.location
    resource_group_name = each.value.rgname
    account_replication_type = each.value.art
    account_tier = each.value.account_tier
}
   