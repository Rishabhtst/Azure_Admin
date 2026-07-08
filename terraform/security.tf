resource "azurerm_key_vault" "terrakv" {
  name                       = "terrakv886076"
  location                   = var.resource_group_location
  resource_group_name        = azurerm_resource_group.terrarg.name
  tenant_id                  = "047c0503-733d-435b-8cec-6a2671a535b2"
  sku_name                   = "premium"
  soft_delete_retention_days = 7
}

resource "azurerm_key_vault_secret" "vmpassword" {
  name         = "terrauser"
  value        = "Welcome@12345"
  key_vault_id = azurerm_key_vault.terrakv.id
}