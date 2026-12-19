aws_region      = "ap-south-1"
environment     = "dev"
project_name    = "devops-eks"
vpc_cidr        = "10.0.0.0/16"

kubernetes_version = "1.37"

# Replace with your actual public IPv4 address.
# Example format: 203.0.113.10/32
cluster_endpoint_public_access_cidrs = [
  "YOUR_PUBLIC_IP/32"
]

node_instance_types = ["t3.medium"]

desired_size = 2
min_size     = 1
max_size     = 3
