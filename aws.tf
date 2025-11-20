
# VPC
module "vpc" {
  source = "git::https://github.com/traefik-workshops/terraform-demo-modules.git//compute/aws/vpc?ref=v2"

  name            = "elastic-traefik-vpc"
  cidr            = "10.0.0.0/16"
  private_subnets = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
  public_subnets  = ["10.0.4.0/24", "10.0.5.0/24", "10.0.6.0/24"]

  count = local.elastic_mode == "single-vpc" ? 1 : 0
}

# Elastic IP for Traefik instance
resource "aws_eip" "traefik_eip" {
  domain = "vpc"
  
  tags = {
    Name = "traefik-elastic-ip"
  }
}

# Data source to get the Traefik instance ID
data "aws_instances" "traefik_instances" {
  filter {
    name   = "tag:Name"
    values = ["traefik-1"]
  }
  
  filter {
    name   = "instance-state-name"
    values = ["running", "pending"]
  }
  
  depends_on = [module.traefik_ec2]
}

# Associate Elastic IP with Traefik instance (after it's created)
resource "aws_eip_association" "traefik_eip_assoc" {
  instance_id   = data.aws_instances.traefik_instances.ids[0]
  allocation_id = aws_eip.traefik_eip.id
  
  depends_on = [module.traefik_ec2, aws_eip.traefik_eip, data.aws_instances.traefik_instances]
}

# Output the public IP
output "traefik_public_ip" {
  value = aws_eip.traefik_eip.public_ip
  description = "Public IP address for Traefik dashboard"
}