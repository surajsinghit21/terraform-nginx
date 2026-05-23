module "ec2" {
  source = "./ec2"
  sg_id = module.sg.aws_sg_id
  instance_type = var.instance_type
  key_name = var.key_name
  subnetid = module.vpc.subnet_id
  depends_on = [ module.vpc, module.sg ]
}

module "vpc" {
  source = "./vpc"
}

module "sg" {
  source = "./security_group"
  name = var.sq_name
  vpcid = module.vpc.vpc_id
  depends_on = [ module.vpc ]
}