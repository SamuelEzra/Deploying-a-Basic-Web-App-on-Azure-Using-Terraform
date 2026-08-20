output "webserver_ip" {
  value = module.compute.public_ip
}

output "webserver_url" {
  value = "http://${module.compute.public_ip}"
}