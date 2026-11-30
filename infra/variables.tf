variable "report_port" {
  description = "Host port used to access the report container"
  type        = number
  default     = 8800
}

variable "student_id_last4" {
  description = "Last four digits of student ID"
  type        = string
}
