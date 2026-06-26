# Hands-On Projects

These projects live in **separate GitHub repositories**. Clone them to practice commands referenced in the interview Q&A.

---

## 1. express-api

**Repo:** https://github.com/laxmanperi1/express-api

Full-stack DevOps demo — Node.js API with containerization, Kubernetes, GitOps, and monitoring.

```mermaid
flowchart LR
    Code[Node.js API] --> Docker[Docker]
    Docker --> K8s[Kubernetes]
    K8s --> Argo[ArgoCD GitOps]
    K8s --> Prom[Prometheus/Grafana]
    Code --> CI[GitHub Actions CI]
```

| Skill | Where in repo |
|-------|---------------|
| Application | `src/` |
| Docker | `Dockerfile` |
| K8s manifests | `deploy/base/`, `deploy/overlays/dev/` |
| GitOps | `argocd/` |
| Monitoring | `monitoring/` |
| CI pipeline | `.github/workflows/ci.yml` |

```bash
git clone https://github.com/laxmanperi1/express-api.git
cd express-api
npm install && npm test
kubectl apply -k deploy/overlays/dev
```

---

## 2. eks-terraform

**Repo:** https://github.com/laxmanperi1/eks-terraform

AWS EKS infrastructure with Terraform — VPC, managed node group, encryption, and logging.

```mermaid
flowchart TB
    TF[Terraform] --> VPC[VPC + Subnets]
    VPC --> EKS[EKS Cluster]
    EKS --> NG[Managed Node Group]
    TF --> KMS[KMS Encryption]
    TF --> Logs[Audit Logging]
```

| Skill | Where in repo |
|-------|---------------|
| VPC | `main.tf` — vpc module |
| EKS cluster | `main.tf` — eks module |
| KMS | `kms.tf` |
| Variables | `variables.tf` |

```bash
git clone https://github.com/laxmanperi1/eks-terraform.git
cd eks-terraform
terraform init
terraform plan
```

---

## How projects connect to interview prep

| Interview topic | Project | What to demo |
|-------------------|---------|--------------|
| CI/CD pipeline | express-api | GitHub Actions workflow |
| Docker security | express-api | Multi-stage Dockerfile, non-root |
| K8s troubleshooting | express-api | Probes, NetworkPolicy, overlays |
| GitOps | express-api | ArgoCD Application YAMLs |
| Monitoring | express-api | Prometheus rules, Grafana dashboard |
| AWS EKS | eks-terraform | `terraform plan` output, VPC diagram |
| IaC security | eks-terraform | KMS, IMDSv2, flow logs |

---

## Local setup (minikube)

```bash
minikube start --driver=docker
minikube addons enable ingress

# Deploy express-api
git clone https://github.com/laxmanperi1/express-api.git
cd express-api
docker build -t express-api:1.0.0 .
minikube image load express-api:1.0.0
kubectl apply -k deploy/overlays/dev
```
