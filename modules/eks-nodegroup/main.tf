resource "aws_eks_node_group" "this" {
  cluster_name    = var.cluster_name
  node_group_name = "ai-healing-nodes"
  node_role_arn   = var.node_role_arn
  subnet_ids      = var.subnet_ids

  instance_types = [var.instance_type]

  scaling_config {
    desired_size = 2 # 2 x t3.medium = 4 vCPUs (Well within 8 vCPU limit)
    max_size     = 2
    min_size     = 1
  }

  update_config {
    max_unavailable = 1
  }
}