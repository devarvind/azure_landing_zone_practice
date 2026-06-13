variable "rg_name" {}
variable "vnet_name" {}
variable "subnet_name" {}
variable "nsg_name" {}
variable "pip_name" {}
variable "nic_name" {}
variable "vm_name" {}
variable "bastion_name" {}
variable "peering_name" {
  type = map(any)
}

 