resource "azurerm_virtual_network_peering" "peer" {

    for_each = var.peering_name
    
  name                      = each.value.name
  resource_group_name       = each.value.resource_group_name
    virtual_network_name =    var.vnet_name[each.value.local_vnet]

  remote_virtual_network_id =    var.vnet_id[each.value.remote_vnet]
}


