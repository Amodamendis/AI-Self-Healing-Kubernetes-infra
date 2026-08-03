variable "oidc_provider_arn" {
  type        = string
  description = "ARN of the EKS OIDC Provider"
}

variable "oidc_provider_url" {
  type        = string
  description = "URL of the EKS OIDC Provider without https://"
}

variable "service_account_name" {
  type        = string
  description = "Kubernetes Service Account name for IRSA"
  default     = "ai-healer-sa"
}

variable "namespace" {
  type        = string
  description = "Kubernetes namespace for the agent"
  default     = "default"
}