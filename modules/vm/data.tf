data "azurerm_public_ip" "pip" {
  name                = var.frontend_ip_name
  resource_group_name = var.resource_group_name
}

data "azurerm_subnet" "frontend_subnet" {
  name                 = var.frontend_subnet_name
  virtual_network_name = var.vnet_name
  resource_group_name  = var.resource_group_name
}


data "azurerm_key_vault" "kv" {
  name                = var.key_vault_name
  resource_group_name = var.resource_group_name
}


data "azurerm_key_vault_secret" "vm_username" {
  name         = var.username_secret_name
  key_vault_id = data.azurerm_key_vault.kv.id
}


data "azurerm_key_vault_secret" "vm_password" {
  name         = var.password_secret_name
  key_vault_id = data.azurerm_key_vault.kv.id
}
data "azurerm_network_interface" "nic" {
  name                = var.nic_name
  resource_group_name = var.resource_group_name
}

