output "cluster_name" {
  description = "EKS cluster name"
  value       = aws_eks_cluster.cluster.name
}

output "node_group_name" {
  description = "EKS managed node group name"
  value       = aws_eks_node_group.node_ec2.node_group_name
}

output "region" {
  description = "AWS region"
  value       = var.region
}

output "vpc_id" {
  description = "Default VPC ID used by the cluster"
  value       = data.aws_vpc.default.id
}

output "subnet_ids" {
  description = "Subnet IDs used by the cluster"
  value       = data.aws_subnets.default.ids
}