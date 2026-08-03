output "aws_region" {
  value = var.aws_region
}

output "eks_cluster_name" {
  value = module.eks_cluster.cluster_name
}

output "eks_cluster_endpoint" {
  value = module.eks_cluster.cluster_endpoint
}

output "spiker_app_ecr_url" {
  value = module.ecr.spiker_app_repository_url
}

output "agent_ecr_url" {
  value = module.ecr.agent_repository_url
}

output "bedrock_irsa_role_arn" {
  value = module.iam_roles.bedrock_irsa_role_arn
}