output "report_url" {
  description = "URL for accessing the report"
  value       = "http://localhost:${var.report_port}"
}

output "student_id_last4" {
  description = "Output the last 4 digit of student ID"
  value       = var.student_id_last4
}
