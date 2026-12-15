variable "env" {
  description = "The environment name"
  type        = string
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "subnet_cidrs" {
  description = "A list of CIDR blocks for the subnets"
  type        = list(string)
}   

variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
}

variable "project" {
  description = "The project name"
  type        = string

}

variable "s3_prefix_list_id" {
  description = "The prefix list ID of the S3 VPC endpoint"
  type        = string

}