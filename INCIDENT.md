# Architecture Overview

This environment represents a minimal production-style setup used for testing
infrastructure visibility and operational awareness.

## Components

- **Application**
  - Containerized service running on port 3000
  - Deployed to Kubernetes as a single Deployment

- **Kubernetes Cluster**
  - Local single-node cluster created using kind
  - Responsible for scheduling, networking, and container lifecycle

- **Container Registry**
  - Local registry used for storing application images

## Observability Characteristics

- No centralized logging stack is configured
- No metrics or dashboards are available by default
- Visibility relies on Kubernetes-native signals and tooling

This environment intentionally limits observability to simulate early-stage or
under-instrumented production systems.

