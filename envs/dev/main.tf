provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Project   = var.project
      Env       = var.env
      ManagedBy = "terraform"
    }
  }
}

locals {
  azs = ["${var.region}a", "${var.region}b"]
}

module "vpc" {
  source = "../../modules/vpc"

  env          = var.env
  vpc_cidr     = var.vpc_cidr
  subnet_cidrs = var.subnet_cidrs
  azs          = local.azs
  region       = var.region
  project      = var.project
}

module "security" {
  env               = var.env
  source            = "../../modules/security"
  project           = var.project
  vpc_id            = module.vpc.vpc_id
  vpc_cidr          = var.vpc_cidr
  subnet_cidrs      = var.subnet_cidrs
  s3_prefix_list_id = module.vpc.s3_prefix_list_id
}

module "lambda" {
env                = var.env
  source             = "../../modules/lambda"
  project            = var.project
  source_dir         = "${path.root}/../../app"
  bucket_name        = module.s3.bucket_name
  bucket_arn         = module.s3.bucket_arn
  photo_key          = var.photo_key
  subnet_ids         = module.vpc.subnet_ids
  security_group_ids = [module.security.lambda_sg_id]
}

module "s3" {
  env     = var.env
  source  = "../../modules/s3"
  project = var.project

}