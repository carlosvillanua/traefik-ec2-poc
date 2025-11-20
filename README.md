# Traefik EC2 Deployment

Simplified Traefik deployment on AWS EC2 with proper secrets management.

## Prerequisites

- AWS CLI configured with appropriate credentials
- Terraform installed
- Traefik Hub license token

## Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/carlosvillanua/traefik-ec2-poc.git
   cd traefik-ec2-poc
   ```

2. **Configure secrets**
   ```bash
   cp secrets.tfvars.example secrets.tfvars
   ```
   Edit `secrets.tfvars` and add your Traefik Hub license token.

3. **Deploy infrastructure**
   ```bash
   terraform init -upgrade
   terraform apply -var-file="secrets.tfvars" -auto-approve
   ```

4. **Access Traefik Dashboard**
   After deployment, get the public IP:
   ```bash
   terraform output traefik_public_ip
   ```
   
   Access the dashboard at: `http://[PUBLIC_IP]:8080/dashboard/`

## Cleanup

To destroy all resources:
```bash
terraform destroy -var-file="secrets.tfvars" -auto-approve
```

## Architecture

- **VPC**: Single VPC with public/private subnets
- **EC2**: Single t3.micro instance running Traefik
- **Elastic IP**: Static public IP for external access
- **Security Groups**: Ports 22, 80, 443, 8080 open
