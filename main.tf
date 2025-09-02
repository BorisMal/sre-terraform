terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "2.24.0"
    }
  }
}

provider "kubernetes" {
  config_path = "~/.kube/config"
}

resource "kubernetes_namespace" "flask_app" {
  metadata {
    name = var.flask_namespace
  }
}

resource "kubernetes_resource_quota" "flask_app_quota" {
  count = var.resource_quota ? 1 : 0

  metadata {
    name      = "${var.flask_namespace}-quota"
    namespace = kubernetes_namespace.flask_app.metadata[0].name
  }

  spec {
    hard = {
      "limits.cpu"      = var.resource_limits.limits_cpu
      "limits.memory"   = var.resource_limits.limits_memory
      "requests.cpu"    = var.resource_limits.requests_cpu
      "requests.memory" = var.resource_limits.requests_memory
    }
  }
}

resource "kubernetes_role" "flask_app_role" {
  count = var.enable_rbac ? 1 : 0

  metadata {
    name      = var.rbac_role_name
    namespace = kubernetes_namespace.flask_app.metadata[0].name
  }

  rule {
    api_groups = [""]
    resources  = ["pods", "services", "configmaps", "secrets"]
    verbs      = ["get", "list", "create", "update", "delete"]
  }

  rule {
    api_groups = ["apps"]
    resources  = ["deployments", "replicasets"]
    verbs      = ["get", "list", "create", "update", "delete"]
  }
}

resource "kubernetes_role_binding" "flask_app_role_binding" {
  count = var.enable_rbac && length(var.rbac_subjects) > 0 ? 1 : 0

  metadata {
    name      = "${var.rbac_role_name}-binding"
    namespace = kubernetes_namespace.flask_app.metadata[0].name
  }

  role_ref {
    api_group = "rbac.authorization.k8s.io"
    kind      = "Role"
    name      = kubernetes_role.flask_app_role[0].metadata[0].name
  }

  dynamic "subject" {
    for_each = var.rbac_subjects
    content {
      kind      = subject.value.kind
      name      = subject.value.name
      api_group = subject.value.api_group
    }
  }
}