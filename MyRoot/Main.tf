provider "aws" {
  region = "eu-north-1"
}

module "network" {
  source = "../VPC"
}

module "server" {
  source   = "../EC2"
  vpc_id   = module.network.vpc_id
  subnet_id = module.network.subnet_id
}

output "server_ip" {
  value = module.server.ec2_public_ip
}
