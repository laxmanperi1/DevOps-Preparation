# DevOps Preparation

A clean, focused repository for **DevOps interview preparation** — study guides, scenario-based Q&A, cheat sheets, and links to hands-on projects.

> No application code lives here. Projects are in separate repositories.

---

## Quick start

| I want to… | Go to |
|------------|-------|
| Study interview Q&A with diagrams | [docs/interview-qa.md](./docs/interview-qa.md) |
| Follow a 4-week study plan | [docs/learning-path.md](./docs/learning-path.md) |
| Quick command reference | [cheatsheets/commands.md](./cheatsheets/commands.md) |
| Clone hands-on projects | [projects/README.md](./projects/README.md) |

---

## Repository structure

```
devops-preparation/
├── README.md                 # You are here
├── docs/
│   ├── interview-qa.md       # Scenario-based Q&A + mermaid diagrams
│   └── learning-path.md      # Structured study plan
├── projects/
│   └── README.md             # Links to express-api & eks-terraform
├── cheatsheets/
│   └── commands.md           # kubectl, docker, git, terraform, argocd
└── scripts/
    └── push-to-github.sh     # Publish this repo to GitHub
```

---

## Topics covered

```mermaid
mindmap
  root((DevOps Preparation))
    CI/CD
      GitHub Actions
      Pipeline stages
      Immutable artifacts
    Containers
      Docker multi-stage
      Image scanning
      Security hardening
    Kubernetes
      Workloads & networking
      Probes & troubleshooting
      Kustomize overlays
    GitOps
      ArgoCD
      App-of-Apps
      Drift detection
    Cloud & IaC
      AWS EKS
      Terraform
      VPC & security
    Observability
      Prometheus
      Grafana
      Incident response
    DevSecOps
      Least privilege
      Secrets management
      NetworkPolicy
```

---

## Hands-on projects (external repos)

| Project | What it demonstrates | Repo |
|---------|---------------------|------|
| **express-api** | Node.js, Docker, K8s, ArgoCD, Prometheus, CI | [github.com/laxmanperi1/express-api](https://github.com/laxmanperi1/express-api) |
| **eks-terraform** | AWS EKS, VPC, KMS, Terraform | [github.com/laxmanperi1/eks-terraform](https://github.com/laxmanperi1/eks-terraform) |

---

## Author

**laxmanperi1** — [GitHub](https://github.com/laxmanperi1)
