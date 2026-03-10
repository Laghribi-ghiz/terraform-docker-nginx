module "nginx" {
  source    = "./modules/nginx"
  instances = var.instances
}
