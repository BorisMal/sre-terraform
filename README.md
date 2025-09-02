# Terraform Configuration for Flask Application Namespace

This Terraform configuration sets up a Kubernetes namespace for deploying a Flask application on Minikube with support for multitenancy and RBAC.

## Prerequisites

- Terraform installed
- Minikube cluster running
- kubectl configured to interact with Minikube

## Configuration

The configuration uses the HashiCorp Kubernetes provider (version 2.24.0) with the default kubeconfig path (`~/.kube/config`).

## Multitenant Cloud (RBAC) Considerations

When deploying in a multitenant environment, consider the following:

1. **Namespace Isolation**: Each tenant should have their own namespace to ensure resource isolation.
2. **Resource Quotas**: Limit the amount of resources (CPU, memory) each tenant can consume.
3. **RBAC Roles**: Create specific roles and role bindings for each tenant to limit their access to only their own resources.
4. **Network Policies**: Implement network policies to control traffic flow between tenants and within a tenant's resources.
5. **Secrets Management**: Ensure tenant secrets are properly isolated and encrypted.

## Resources

- Creates a Kubernetes namespace for the Flask application
- Optionally creates resource quotas and limits
- Optionally creates RBAC roles and role bindings

## Parameters

The configuration is highly parameterized. You can customize:

- Namespace name
- Resource limits and requests
- RBAC settings
- Labels and annotations

## Usage

1. Initialize Terraform:
   ```
   terraform init
   ```

2. Review the execution plan:
   ```
   terraform plan
   ```

3. Apply the configuration:
   ```
   terraform apply
   ```

## Customization

You can customize the namespace name and other settings by modifying the variables in [variables.tf](variables.tf).