variable "resource_group_name" {
    description = "name of resource group"
    type = string  
}
variable "resource_group_location" {
    description = "location name "
    type = string
}
variable "azurerm_network_security_group" {
    description = "name of nsg group"
    type = string
}