variable "lb_name" {}
variable "region" {}
variable "mig_self_link" {}
variable "health_check" {}
variable "network" {}
variable "health_check_depends_on" {
  description = "Resource dependency to ensure health check is ready"
  type        = any
}
