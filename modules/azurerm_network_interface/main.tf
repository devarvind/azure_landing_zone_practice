resource "azurerm_network_interface" "nic" {
 for_each = var.nic_name
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                          = var.ip_configuration.name
    subnet_id = var.subnet_id[each.value.subnet_key]
        private_ip_address_allocation = var.ip_configuration.private_ip_address_allocation
        public_ip_address_id = each.key == "vm1" ? var.public_ip_id["vm_pip"] : null
    
  }
}