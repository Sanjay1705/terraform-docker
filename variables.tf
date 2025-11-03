variable "project_name" {
  type    = string
  default = "terraform-docker"
}

variable "region" {
  type    = string
  default = "us-east-2"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  default = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  default = "10.0.2.0/24"
}

variable "az" {
  type    = string
  default = "us-east-2a"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "docker_username" {
  type      = string
  sensitive = true
}

variable "docker_password" {
  type      = string
  sensitive = true
}
