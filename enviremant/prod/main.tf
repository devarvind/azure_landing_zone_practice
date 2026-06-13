module "azurerm_resource_group" {
  source  = "../../modules/azurerm_resource_group"
  rg_name = var.rg_name

}
module "azurerm_virtual_networks" {
  depends_on = [module.azurerm_resource_group]
  source     = "../../modules/azurerm_virtual_networks"
  vnet_name  = var.vnet_name
}
module "subnet" {
  depends_on  = [module.azurerm_virtual_networks]
  source      = "../../modules/azurerm_subnet"
  subnet_name = var.subnet_name


}
module "nsg" {
  depends_on = [module.azurerm_resource_group]
  source     = "../../modules/azurerm_nsg"
  nsg_name   = var.nsg_name

}
module "pip" {
  depends_on = [module.azurerm_resource_group]
  source     = "../../modules/azurerm_public_ip"
  pip_name   = var.pip_name
}
module "nic" {
  depends_on   = [module.subnet]
  source       = "../../modules/azurerm_network_interface"
  nic_name     = var.nic_name
  subnet_id    = module.subnet.subnet_id
  public_ip_id = module.pip.pip_id

  ip_configuration = {
    name = "internal"

    private_ip_address_allocation = "Dynamic"

  }
}
module "vm" {
  source  = "../../modules/azurerm_virtual_machine"
  vm_name = var.vm_name

  network_interface_ids = {
    for k, v in module.nic.nic_id :
    k => [v]
  }

}

module "bastion" {
  depends_on = [module.subnet, module.pip]
  source     = "../../modules/azurerm_bastion_host"

  bastion_name        = var.bastion_name
  location            = "centralindia"
  resource_group_name = "rg-pintu"
  subnet_id           = module.subnet.subnet_id
  public_ip_id        = module.pip.pip_id
}
module "azurerm_virtual_network_peering" {
  depends_on = [module.azurerm_virtual_networks]

  source = "../../modules/azurerm_vnet_peering"

  peering_name = var.peering_name
  vnet_id      = module.azurerm_virtual_networks.vnet_id
  vnet_name    = module.azurerm_virtual_networks.vnet_name
}
