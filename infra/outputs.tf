output "report_url" {
  description = "URL to access the report container"
  value       = "http://localhost:${var.report_port}"
}

output "student_id_last4" {
  description = "Student ID last four digits"
  value       = var.student_id_last4
}
