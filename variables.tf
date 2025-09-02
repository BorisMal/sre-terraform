variable "flask_namespace" {
  description = "The name of the namespace for the Flask application"
  type        = string
  default     = "flask-app-namespace"
}

variable "resource_quota" {
  description = "Enable resource quotas for the namespace"
  type        = bool
  default     = false
}

variable "resource_limits" {
  description = "Resource limits for the namespace"
  type = object({
    limits_cpu      = string
    limits_memory   = string
    requests_cpu    = string
    requests_memory = string
  })
  default = {
    limits_cpu      = "2"
    limits_memory   = "2Gi"
    requests_cpu    = "1"
    requests_memory = "1Gi"
  }
}

variable "enable_rbac" {
  description = "Enable RBAC for the namespace"
  type        = bool
  default     = false
}

variable "rbac_role_name" {
  description = "Name of the RBAC role to create"
  type        = string
  default     = "flask-app-role"
}

variable "rbac_subjects" {
  description = "Subjects for the RBAC role binding"
  type = list(object({
    kind      = string
    name      = string
    api_group = string
  }))
  default = []
}