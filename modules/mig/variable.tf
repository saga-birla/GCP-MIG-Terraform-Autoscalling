variable "mig_name" {}
variable "region" {}
variable "instance_template" {}
variable "target_size" { default = 2 }
variable "health_check" {}

variable "min_replicas" { default = 2 }
variable "max_replicas" { default = 5 }
