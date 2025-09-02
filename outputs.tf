output "flask_namespace_name" {
  description = "The name of the created namespace for the Flask application"
  value       = kubernetes_namespace.flask_app.metadata[0].name
}

output "flask_namespace_uid" {
  description = "The UID of the created namespace"
  value       = kubernetes_namespace.flask_app.metadata[0].uid
}

output "resource_quota_name" {
  description = "The name of the created resource quota"
  value       = try(kubernetes_resource_quota.flask_app_quota[0].metadata[0].name, null)
}

output "rbac_role_name" {
  description = "The name of the created RBAC role"
  value       = try(kubernetes_role.flask_app_role[0].metadata[0].name, null)
}

output "rbac_role_binding_name" {
  description = "The name of the created RBAC role binding"
  value       = try(kubernetes_role_binding.flask_app_role_binding[0].metadata[0].name, null)
}