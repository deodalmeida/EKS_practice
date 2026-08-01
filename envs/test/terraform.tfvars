aws_region   = "us-east-1"
environment  = "test"

vpc_cidr = "10.1.0.0/16"
azs      = ["us-east-1a", "us-east-1b"]

cluster_name    = "eks-test"
cluster_version = "1.31"

node_instance_type = "t3.medium"
node_desired_size  = 2
node_min_size      = 1
node_max_size      = 3