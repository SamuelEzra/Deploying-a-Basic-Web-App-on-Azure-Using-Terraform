module "resource_group" {
  source   = "./modules/resource_group"
  rg       = var.rg_name
  location = var.rg_location
}

module "network" {
  source      = "./modules/network"
  rg          = module.resource_group.rg_name
  location    = module.resource_group.location
  vnet_name   = var.vnet
  subnet_name = var.subnet
}

module "security" {
  source   = "./modules/security"
  rg       = module.resource_group.rg_name
  location = module.resource_group.location
  nsg      = var.nsg_name
}

module "compute" {
  source     = "./modules/compute"
  rg         = module.resource_group.rg_name
  location   = module.resource_group.location
  public_ip  = var.ip_name
  nic_name   = var.nic
  subnet_id  = module.network.subnet_id
  nsg_id     = module.security.nsg_id
  vm         = var.vm_name
  vm_size    = var.vm_capacity
  admin_name = var.admin_name
  my_name    = var.my_name
}