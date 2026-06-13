resource "azurerm_bastion_host" "bastion" {
  for_each = var.bastion_name

  name                = each.value.name
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                 = "configuration"
    subnet_id            = var.subnet_id["azurebastion"]
    public_ip_address_id = var.public_ip_id["bastion_pip"]
  }
}