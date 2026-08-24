module "rg" {
  source = "../modules/azure_resource_group"
  rg     = var.rgs
}

module "vnet" {
  depends_on = [module.rg]
  source     = "../modules/azure_virtual_network"
  vnet       = var.vnets
}


module "snet" {
  depends_on = [module.vnet]
  source     = "../modules/azure_subnet"
  snet       = var.snets

}

module "pub_ip" {
  depends_on = [module.rg]
  source     = "../modules/azure_public_ip"
  pub_ip     = var.pub_ips
}

module "linux_vm" {
  depends_on = [module.snet, module.pub_ip]
  source     = "../modules/azure_linux_vm"
  vm         = var.vms
}

module "nsg" {
  depends_on = [module.snet]
  source     = "../modules/azure_nsg"
  nsg        = var.nsgs
}