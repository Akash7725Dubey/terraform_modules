variable "cluster_name" {
  description = "Name of the EKS cluster"
}

variable "cluster_version" {
  description = "Kubernetes version for the EKS cluster"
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

variable "endpoint_private_access" {
  description = "Whether the Amazon EKS private API server endpoint is enabled"
}

variable "endpoint_public_access" {
  description = "Whether the Amazon EKS public API server endpoint is enabled"
}

variable "enabled_cluster_log_types" {
  description = "List of the desired control plane logging to enable"
}

variable "enable_vpc_endpoints" {
  description = "Whether to create VPC endpoints for EKS"
}

variable "tags" {
  description = "Additional tags to apply to all resources"
}

variable "aws_region" {
  description = "AWS region to deploy resources"
}