variable "image" {
  type    = string
  default = "devops-app:local"
}

variable "environment" {
  type    = string
  default = "staging"
}

variable "external_port" {
  type    = number
  default = 8080
}
