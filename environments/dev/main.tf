terraform {
  required_version = ">= 1.3.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.0"
    }
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Environment = "dev"
      Project     = "AI-Self-Healing-Kubernetes"
      ManagedBy   = "Terraform"
    }
  }
}

# 1. Network Foundation
module "vpc" {
  source       = "../../modules/vpc"
  cluster_name = var.cluster_name
}

# 2. Container Repositories
module "ecr" {
  source = "../../modules/ecr"
}

# 3. EKS Control Plane
module "eks_cluster" {
  source           = "../../modules/eks-cluster"
  cluster_name     = var.cluster_name
  cluster_role_arn = module.iam_roles.cluster_role_arn
  subnet_ids       = module.vpc.public_subnet_ids
}

# 4. IAM Roles (Cluster, Worker Nodes, and IRSA for Bedrock)
module "iam_roles" {
  source            = "../../modules/iam-roles"
  oidc_provider_arn = module.eks_cluster.oidc_provider_arn
  oidc_provider_url = module.eks_cluster.oidc_provider_url
}

# 5. Compute Node Group
module "eks_nodegroup" {
  source        = "../../modules/eks-nodegroup"
  cluster_name  = module.eks_cluster.cluster_name
  node_role_arn = module.iam_roles.node_role_arn
  subnet_ids    = module.vpc.public_subnet_ids
  instance_type = "t3.medium"
}