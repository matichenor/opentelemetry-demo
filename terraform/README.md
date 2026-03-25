# OpenTelemetry Demo - AWS EKS Deployment

Terraform configuration to deploy the [OpenTelemetry Astronomy Shop](https://opentelemetry.io/docs/demo/) to AWS EKS using the default VPC.

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/install) >= 1.3
- [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) configured with appropriate credentials
- [kubectl](https://kubernetes.io/docs/tasks/tools/)

## Architecture

- **EKS Cluster** (Kubernetes 1.31) in the default VPC
- **Managed Node Group**: 3x `t3.xlarge` (4 vCPU, 16GB RAM each) — enough for the ~6.5GB demo app
- **Add-ons**: ADOT (AWS Distro for OpenTelemetry), EBS CSI Driver
- **Helm Chart**: Official `opentelemetry-demo` chart with frontend exposed via LoadBalancer

## Deployment

```bash
# 1. Navigate to the terraform directory
cd terraform

# 2. Initialize Terraform
terraform init

# 3. Review the plan
terraform plan

# 4. Deploy (takes ~15-20 minutes)
terraform apply

# 5. Configure kubectl
aws eks update-kubeconfig --region us-east-1 --name otel-demo

# 6. Verify pods are running
kubectl get pods -n otel-demo
```

## Accessing the Frontend

Once all pods are running, get the frontend URL:

```bash
kubectl get svc -n otel-demo otel-demo-frontendproxy -o jsonpath='{.status.loadBalancer.ingress[0].hostname}'
```

Open the hostname in your browser on port `8080`.

## Customization

Override defaults by creating a `terraform.tfvars` file:

```hcl
cluster_name = "my-otel-demo"
region       = "us-west-2"
```

## Cleanup

```bash
terraform destroy
```
