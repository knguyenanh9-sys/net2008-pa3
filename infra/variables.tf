variable "report_port" {
  type        = number
  description = "Host port mapped to port 80"
  default     = 8800
}

variable "student_id_last4" {
  type        = string
  description = "Last 4 digit of student ID"
}
