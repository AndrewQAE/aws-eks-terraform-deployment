variable "vpc_id" {
  type    = string
  default = "vpc-0021093bed929b9bd"
}

variable "subnet_ranges" {
  type    = list(string)
  default = ["subnet-05f806379727510a1", "subnet-0cad5914a26b35df6", "subnet-006f580470672aa42", "subnet-090120cf05d0a6b73"]
}

variable "availability_zones" {
  description = "The availability zones for the subnets"
  default     = ["eu-west-2a", "eu-west-2b", "eu-west-2c", "eu-west-2d"]
}
