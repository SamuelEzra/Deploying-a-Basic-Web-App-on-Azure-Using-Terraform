output "vnet_name" {
  value = azurerm_virtual_network.vnet.name
}

output "subnet_id" {
  value = azurerm_subnet.subnet.id
}

output "route_table_id" {
  value = azurerm_route_table.route_table.id
}