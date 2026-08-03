output "cluster_role_arn" {
  value = aws_iam_role.eks_cluster_role.arn
}

output "node_role_arn" {
  value = aws_iam_role.eks_node_role.arn
}

output "bedrock_irsa_role_arn" {
  value = aws_iam_role.bedrock_irsa_role.arn
}