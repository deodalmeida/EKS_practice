aws_region   = "us-east-1"
environment  = "prod"

vpc_cidr = "10.2.0.0/16"
azs      = ["us-east-1a", "us-east-1b", "us-east-1c"]

cluster_name    = "eks-prod"
cluster_version = "1.31"

node_instance_type = "t3.large"
node_desired_size  = 3
node_min_size      = 2
node_max_size      = 5