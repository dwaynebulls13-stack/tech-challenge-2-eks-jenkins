variable "aws_region" {
  description = "AWS Region for our EKS infrastructure"
  type        = string
  default     = "us-east-2"
}

variable "cluster_name" {
  description = "Name of our Amazon EKS cluster"
  type        = string
  default     = "flask-eks-cluster"
}