variable "env" {
  description = "The environment name"
  type        = string

  validation {
    condition     = contains(["dev",  "prod"], var.env)
    error_message = "The environment must be one of 'dev',  or 'prod'."
  }
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
}


variable "subnet_cidrs" {
  description = "A list of CIDR blocks for the subnets"
  type        = list(string)
}

variable "region" {
  description = "The AWS region to deploy resources"
  type        = string
  default     = "ap-southeast-1"
}

variable "project" {
  description = "The project name"
  type        = string
  default     = "practice1-cicd"
}

variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
}

variable "photo_key" {
  description = "Photo file name in the S3 bucket"
  type        = string
  default     = "eliza.jpg"
}