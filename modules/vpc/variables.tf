variable "cluster_name" {
  description = "Name of the EKS cluster"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
}

variable "private_subnet_cidrs" {
  description = "List of CIDR blocks for private subnets"
}

variable "public_subnet_cidrs" {
  description = "List of CIDR blocks for public subnets"
}

variable "availability_zones" {
  description = "List of availability zones to use"
}

variable "enable_vpc_endpoints" {
  description = "Whether to create VPC endpoints for EKS"
}

variable "tags" {
  description = "Additional tags to apply to all resources"
}