variable "region" {
  description = "AWS region to deploy to"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "allowed_cidr" {
  description = "CIDR allowed to reach SSH (22) and the app (5001), e.g. my public IP as x.x.x.x/32"
  type        = string
}
