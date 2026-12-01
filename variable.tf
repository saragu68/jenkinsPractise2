variable "ami" {
  type        = string
  default     = "ami-0aacbf72109c53c0c"
  description = "ami id of instance"
}

variable "instance_type" {
  type        = string
  default     = "t3.small"
  description = "instance_type  of instance"
}
