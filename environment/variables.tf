variable "rgs" {
  type = map(object({
    rg_name  = string
    location = string
  }))
}
variable "vnets" {
  type = map(object({
    vnet_name     = string
    address_space = list(string)
    location      = string
    rg_name       = string
  }))
}
variable "snets" {
  type = map(object({
    snet_name        = string
    rg_name          = string
    vnet_name        = string
    address_prefixes = list(string)
  }))
}
variable "pub_ips" {
  type = map(object({
    pip_name          = string
    rg_name           = string
    location          = string
    allocation_method = string
  }))
}
variable "vms" {
  type = map(object({
    nic_name       = string
    location       = string
    rg_name        = string
    ipconfig_name  = string
    ip_allocation  = string
    vm_name        = string
    size           = string
    admin_username = string
    admin_password = string
    snet_name      = string
    vnet_name      = string
    pip_name       = string
  }))
}
variable "nsgs" {
  type = map(object({
    nsg_name  = string
    location  = string
    rule_name = string
    rg_name   = string
    snet_name = string
    vnet_name = string
  }))
}
