module "vpc" {
  source       = "./modules/vpc"
  network_name = var.network_name
  subnet_name  = var.subnet_name
  region       = var.region
}

module "firewall" {
  source  = "./modules/firewall"
  network = module.vpc.network_self_link
}

module "health_check" {
  source = "./modules/health_check"
  name   = "mig-hc"
}

module "instance_template" {
  source        = "./modules/instance_template"
  instance_name = var.instance_name
  machine_type  = var.machine_type
  image         = var.image
  network       = module.vpc.network_self_link
  subnetwork    = module.vpc.subnet_self_link
}

module "mig" {
  source            = "./modules/mig"
  mig_name          = var.mig_name
  region            = var.region
  instance_template = module.instance_template.self_link
  target_size       = 2
  health_check      = module.health_check.self_link
  min_replicas      = 2
  max_replicas      = 5
}

module "load_balancer" {
  source                  = "./modules/load_balancer"
  lb_name                 = var.lb_name
  region                  = var.region
  mig_self_link           = module.mig.instance_group
  health_check            = module.health_check.self_link
  network                 = module.vpc.network_self_link
  health_check_depends_on = module.health_check
  depends_on              = [module.health_check]
}

