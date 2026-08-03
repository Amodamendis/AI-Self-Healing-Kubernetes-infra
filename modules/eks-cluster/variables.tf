variable "cluster_name" {
  type    = string
  default = "ai-healing-eks"
}

variable "cluster_role_arn" {
  type        = string
  description = "ARN of the IAM role for the EKS Cluster"
}

variable "subnet_ids" {
  type        = list(string)
  description = "Subnet IDs for the EKS Cluster control plane"
}