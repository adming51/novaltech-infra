rgs = {
  rg1 = {
    rg_name  = "test-rg"
    location = "centralindia"
  }
  rg2 = {
    rg_name  = "test-rg2"
    location = "centralindia"
  }

}

vnets = {
  vnet1 = {
    vnet_name     = "test-vnet"
    address_space = ["172.50.0.0/16"]
    location      = "centralindia"
    rg_name       = "test-rg"
  }
}

snets = {
  snet1 = {
    snet_name        = "test-frontend-snet"
    rg_name          = "test-rg"
    vnet_name        = "test-vnet"
    address_prefixes = ["172.50.10.0/24"]
  }
  snet2 = {
    snet_name        = "test-backend-snet"
    rg_name          = "test-rg"
    vnet_name        = "test-vnet"
    address_prefixes = ["172.50.20.0/24"]
  }
}

pub_ips = {
  pip1 = {
    pip_name          = "test-frontend-pip"
    rg_name           = "test-rg"
    location          = "centralindia"
    allocation_method = "Static"
  }
  pip2 = {
    pip_name          = "test-backend-pip"
    rg_name           = "test-rg"
    location          = "centralindia"
    allocation_method = "Static"
  }
}


vms = {
  vm1 = {
    nic_name       = "test-frontend-nic"
    location       = "centralindia"
    rg_name        = "test-rg"
    ipconfig_name  = "internal"
    ip_allocation  = "Dynamic"
    vm_name        = "test-frontend-vm"
    size           = "Standard_D2s_v3"
    admin_username = "devopsadmin"
    admin_password = "Mock229@see212"
    snet_name      = "test-frontend-snet"
    vnet_name      = "test-vnet"
    rg_name        = "test-rg"
    pip_name       = "test-frontend-pip"
  }
  vm2 = {
    nic_name       = "test-backend-nic"
    location       = "centralindia"
    rg_name        = "test-rg"
    ipconfig_name  = "internal"
    ip_allocation  = "Dynamic"
    vm_name        = "test-backend-vm"
    size           = "Standard_D2s_v3"
    admin_username = "devopsadmin"
    admin_password = "Mock229@see212"
    snet_name      = "test-backend-snet"
    vnet_name      = "test-vnet"
    rg_name        = "test-rg"
    pip_name       = "test-backend-pip"
  }
}

nsgs = {
  nsg1 = {
    nsg_name  = "test-frontend-nsg"
    location  = "centralindia"
    rule_name = "test-frontendrule1"
    rg_name   = "test-rg"
    snet_name = "test-frontend-snet"
    vnet_name = "test-vnet"
  }
  nsg2 = {
    nsg_name  = "test-backend-nsg"
    location  = "centralindia"
    rule_name = "test-backendrule1"
    rg_name   = "test-rg"
    snet_name = "test-backend-snet"
    vnet_name = "test-vnet"
  }
}
