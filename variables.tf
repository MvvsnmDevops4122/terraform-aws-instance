variable "instance_type" {
   default = "t3.micro"
}

variable "sg_ids" {
   type = list
}

variable "ec2_tags" {
  default = {} 
}

variable "environment" {
  type = string
}

variable "project" {
  type = string
}

variable "component" {
  type = string
}