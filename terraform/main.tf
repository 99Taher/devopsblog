# terraform/main.tf
provider "aws" {
  region = "eu-west-3"
}

resource "aws_eks_cluster" "blog_cluster" {
  name     = "blog-devops-cluster"
  role_arn = aws_iam_role.eks_cluster.arn
  vpc_config {
    subnet_ids = aws_subnet.eks_subnets[*].id
  }
}

resource "aws_ecr_repository" "backend_repo" {
  name = "backend-repo"
}

resource "aws_ecr_repository" "frontend_repo" {
  name = "frontend-repo"
}