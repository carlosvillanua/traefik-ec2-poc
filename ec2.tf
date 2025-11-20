module "traefik_ec2" {
  source = "git::https://github.com/traefik-workshops/terraform-demo-modules.git//traefik/ec2?ref=v2"

  enable_api_gateway      = true
  traefik_hub_tag         = "v3.19.0-ea.8"
  enable_offline_mode     = false
  log_level               = "INFO"
  traefik_license         = var.traefik_license



  dashboard_match_rule  = "PathPrefix(`/dashboard`) || PathPrefix(`/api`)"
  dashboard_entrypoints = ["web", "websecure"]

  replicaCount         = 1
  instance_type        = var.instance_type
  create_vpc           = false
  vpc_id               = local.ec2_vpc_id
  subnet_ids           = local.ec2_traefik_subnet_ids
  security_group_ids   = local.ec2_security_group_ids

  count      = local.elastic_mode == "single-vpc" ? 1 : 0
  depends_on = [module.vpc]
}