variable "region" {
  description = "AWS region for EKS cluster"
  type        = string
  default     = "ap-south-1"
}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
  default     = "cluster"
}

variable "cluster_role_name" {
  description = "IAM role name for EKS cluster"
  type        = string
  default     = "eks-cluster-example"
}

variable "node_role_name" {
  description = "IAM role name for EKS worker nodes"
  type        = string
  default     = "eks-node-role"
}

variable "node_group_name" {
  description = "Managed node group name"
  type        = string
  default     = "worker-nodes"
}

variable "instance_type" {
  description = "EC2 instance type for EKS nodes"
  type        = string
  default     = "c7i-flex.large"
}

variable "desired_size" {
  description = "Desired number of worker nodes"
  type        = number
  default     = 2
}

variable "max_size" {
  description = "Maximum number of worker nodes"
  type        = number
  default     = 3
}

variable "min_size" {
  description = "Minimum number of worker nodes"
  type        = number
  default     = 1
}

variable "disk_size" {
  description = "Disk size for worker nodes"
  type        = number
  default     = 20
}