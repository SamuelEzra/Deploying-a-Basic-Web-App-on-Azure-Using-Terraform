output "webserver_ip" {
  value = azurerm_public_ip.public_ip.ip_address
}

output "webserver_url" {
  value = "http://${azurerm_public_ip.public_ip.ip_address}"
}