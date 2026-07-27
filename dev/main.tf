module "rg" {
  source = "../../modules/resource_group"
  env_rg = var.qa_rg
  owner  = var.owner
}
module "st" {
  depends_on = [module.rg]
  source     = "../../modules/storage"
  envstore   = var.envstore
  container  = var.container
}

module "vnet" {
  depends_on = [module.rg]
  source     = "../../modules/virtual_net"
  env_vnet   = var.env_vnet
  owner      = var.owner
}
module "pub_ip" {
 depends_on = [module.rg]
  source       = "../../modules/public_ip"
  qa_public_ip = var.qa_public_ip
}

module "vm" {
  depends_on = [module.rg, module.vnet, module.pub_ip]
  source     = "../../modules/virtual_machine"
  vms        = var.vms
}