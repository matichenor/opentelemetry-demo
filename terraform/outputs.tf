output "cluster_name" {
  description = "EKS cluster name"
  value       = module.eks.cluster_name
}

output "cluster_endpoint" {
  description = "EKS cluster endpoint"
  value       = module.eks.cluster_endpoint
}

output "configure_kubectl" {
  description = "Command to configure kubectl"
  value       = "aws eks update-kubeconfig --region ${var.region} --name ${module.eks.cluster_name}"
}

output "frontend_url" {
  description = "How to get the frontend URL"
  value       = "Run: kubectl get svc -n otel-demo otel-demo-frontendproxy -o jsonpath='{.status.loadBalancer.ingress[0].hostname}'"
}
