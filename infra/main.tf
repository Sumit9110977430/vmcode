
module"resource_group"{
    source = "../modules/rg"
    resource_group_name = "strg"
    resource_group_location = "centralindia"
}
module "virtual_network" {
    depends_on = [ module.resource_group ]
    source = "../modules/vnet"
    virtual_network_name = "stvnet"
    virtual_network_location = "centralindia"
    resource_group_name = "strg"
    address_space = ["10.0.0.0/16"]
}
module "subnet" {
  depends_on           = [module.virtual_network]
  source               = "../modules/subnet"
  resource_group_name  = "strg"
  virtual_network_name = "stvnet"
  subnet_name          = "frontendsubnet"
  address_prefixes     = ["10.0.1.0/24"]
}


module "public_ip" {
    source = "../modules/pip"
    public_ip_name = "stpip_ip"
    resource_group_name = "strg"
    location = "centralindia"
    allocation_method = "Static"

}
module "nic_name" {
    depends_on = [module.subnet]
    source = "../modules/nic"
    nic_name = "stnic"
    resource_group_name = "strg"
    location = "centralindia"
    subnet_name = "frontendsubnet"
    vnet_name = "stvnet"
    frontend_ip_name = "stpip_ip"
    
}
module "key_vault" {
    source = "../modules/keyvault"
    key_vault_name= "stkeyvault"
    location= "centralindia"
    resource_group_name = "strg"
}
module "vm_password" {
  source              = "../modules/azurerm_keyvault_secret"
  depends_on          = [module.key_vault]
  key_vault_name      = "stkeyvault"
  resource_group_name = "strg"
  secret_name         = "vm-password"
  secret_value        = "P@ssw01rd@123"
}
module "vm_username" {
  source              = "../modules/azurerm_keyvault_secret"
  depends_on          = [module.key_vault]
  key_vault_name      = "stkeyvault"
  resource_group_name = "strg"
  secret_name         = "vm-username"
  secret_value        = "devopsadmin"
}

module "virtual_machine" {
    depends_on = [module.nic_name, module.vm_password, module.vm_username]
    source = "../modules/vm"
    vm_name = "stvm"
    resource_group_name = "strg"
    location = "centralindia"
    vm_size = "Standard_B1s"
    admin_username = "devopsadmin"
    image_publisher = "Canonical"
    image_offer = "UbuntuServer"
    image_sku = "18.04-LTS"
    image_version = "latest"
    key_vault_name = "stkeyvault"
    username_secret_name = "vm-username"
    password_secret_name = "vm-password"
    frontend_subnet_name = "frontendsubnet"
    vnet_name = "stvnet"
    frontend_ip_name = "stpip_ip"
    nic_name = "stnic"
}





