locals {
  aws_region = "us-east-1"

  # Single VPC mode for EC2-only deployment  
  elastic_mode = "single-vpc"

  # VPC references for EC2 deployment
  ec2_vpc_id             = module.vpc[0].vpc_id
  ec2_security_group_ids = module.vpc[0].security_group_ids
  ec2_public_subnet_ids  = module.vpc[0].public_subnet_ids
  ec2_traefik_subnet_ids = [local.ec2_public_subnet_ids[0]]
}
