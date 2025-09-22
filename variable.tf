variable "project_id" {}
variable "region" { default = "us-central1" }
variable "zone" { default = "us-central1-a" }
variable "network_name" { default = "mig-vpc" }
variable "subnet_name" { default = "mig-subnet" }
variable "instance_name" { default = "mig-template" }
variable "machine_type" { default = "e2-medium" }
variable "image" { default = "projects/debian-cloud/global/images/family/debian-11" }
variable "mig_name" { default = "my-mig" }
variable "lb_name" { default = "my-lb" }
variable "credentials_file" {
  description = "Path to the Google Cloud service account credentials file"
  type        = string
  default     = "path/to/your/credentials.json"
}
