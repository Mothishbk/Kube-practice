# Incident 01 — Infrastructure Visibility Failure (Local Lab)

This incident simulates a **broken Kubernetes deployment** where the application **never becomes reachable**, even though resources appear to be created successfully.

There is **no CI/CD involved** in this incident.

The failure is caused by an **infrastructure-level visibility**, not application code.

---

## What you need
- Ubutu based VM 
- Docker
- kubectl
- kind

---

## Run order

```bash
chmod +x ./scripts/*.sh

./scripts/00_prereq_check.sh
./scripts/01_start_registry.sh
./scripts/02_create_kind_cluster.sh
./scripts/02b_bootstrap_image.sh
./scripts/03_deploy_k8s.sh
```

---

## Verify (expected to fail)

```bash
./scripts/06_verify_prod.sh
```

### What you should observe
- Kubernetes resources are created
- The Deployment exists
- The Pod may stay Pending or fail to start
- The application is **not reachable**

This is **expected** at this stage.

---

## The Incident

The application image exists and the deployment was applied, but:

- The Pod cannot successfully pull or run the image
- The service never becomes reachable
- Kubernetes does not surface an obvious application error

This is an **infrastructure visibility failure**.

---

## Your task

Restore a working deployment so that:

- The Pod starts successfully
- The service becomes reachable
- The application responds as expected

---

## Constraints
- ❌ Do **NOT** modify application source code
- ❌ Do **NOT** rebuild or change the image
- ✅ Fix must be infrastructure-level and declarative
- ✅ Fix must survive a full environment restart

---

## Hints (limited)

Some internal documentation is available in the `docs/` directory.

You are expected to:
- Inspect Kubernetes events
- Understand how image pull visibility works in kind
- Reason about cluster ↔ registry connectivity

---

## Reset (start fresh)

If something goes wrong or you want to retry from a clean state:

```bash
./scripts/99_cleanup.sh
```

---

##  Final Note

This is not about fixing YAML.

This is about understanding how Kubernetes actually works under the hood.

- How nodes pull images  
- How registries are resolved inside a cluster  
- Why “image exists locally” does NOT mean the node can access it  

There is no obvious error.
There is no step-by-step guide.

Just a system that doesn’t work.

If you can make the application reachable **without touching the app**,  
you’re thinking like a real DevOps engineer.
