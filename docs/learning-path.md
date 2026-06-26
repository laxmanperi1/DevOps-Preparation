# 4-Week DevOps Interview Study Plan

Structured path from fundamentals to mock interviews. Pair each week with hands-on practice in the [project repos](../projects/README.md).

---

## Week 1 — Foundations & Docker

| Day | Topic | Read | Practice |
|-----|-------|------|----------|
| 1 | DevOps culture, CI/CD concepts | [interview-qa.md §1](./interview-qa.md#1-general-devops--cicd) | Draw CI/CD pipeline from memory |
| 2 | Linux & Git | [interview-qa.md](./interview-qa.md) + [commands.md](../cheatsheets/commands.md) | `git branch`, merge conflict exercise |
| 3 | Docker basics | [interview-qa.md §2](./interview-qa.md#2-docker-scenarios) | `docker build`, `docker run` |
| 4 | Multi-stage builds & security | Q4, Q5, Q6 in interview-qa | Build express-api Dockerfile |
| 5 | Image scanning | Q22 DevSecOps | Run `trivy image` locally |
| 6–7 | Review + flashcards | [commands.md](../cheatsheets/commands.md) | Explain CrashLoopBackOff scenario out loud |

**Goal:** Can explain Dockerfile layers and debug a crashing container.

---

## Week 2 — Kubernetes

| Day | Topic | Read | Practice |
|-----|-------|------|----------|
| 1 | K8s architecture | [interview-qa.md §3 Q7](./interview-qa.md#3-kubernetes-scenarios) | Draw control plane diagram |
| 2 | Pod, Deployment, Service, Ingress | Q7, Q8 | `kubectl apply -k deploy/overlays/dev` |
| 3 | Probes — liveness vs readiness | Q9 | Test `/health/live` and `/health/ready` |
| 4 | Troubleshooting 502 / CrashLoop | Q5, Q8 | Break a deployment and fix it |
| 5 | Kustomize overlays | Q10 | Compare dev vs prod overlays |
| 6 | NetworkPolicy & PDB | Q11, Q21 | Explain metrics exposure fix |
| 7 | Review | Mock scenario: "Pods Running, no endpoints" | |

**Goal:** Can debug a failed deployment in under 10 minutes.

---

## Week 3 — GitOps, Terraform & AWS

| Day | Topic | Read | Practice |
|-----|-------|------|----------|
| 1 | GitOps & ArgoCD | [interview-qa.md §4](./interview-qa.md#4-gitops--argocd-scenarios) | Open ArgoCD UI, sync an app |
| 2 | App-of-Apps, OutOfSync | Q12–Q14 | `argocd app diff` |
| 3 | Terraform workflow | [interview-qa.md §5 Q15–Q17](./interview-qa.md#5-terraform--aws-eks-scenarios) | `terraform plan` on eks-terraform |
| 4 | EKS architecture | Q15 diagram | Explain public vs private subnets |
| 5 | EKS security | Q17 | List 5 EKS hardening steps |
| 6 | CI/CD integration with GitOps | Q2 diagram | Trace git push → ArgoCD sync |
| 7 | Review | Draw EKS + GitOps flow on whiteboard | |

**Goal:** Can whiteboard GitOps flow and EKS VPC architecture.

---

## Week 4 — Monitoring, Incidents & Mock Interviews

| Day | Topic | Read | Practice |
|-----|-------|------|----------|
| 1 | Prometheus & Grafana | [interview-qa.md §6](./interview-qa.md#6-monitoring--incident-response) | Port-forward Grafana, check dashboards |
| 2 | Alerting & incident response | Q18, Q20 | Walk through 3 AM outage scenario (STAR) |
| 3 | DevSecOps scenarios | [interview-qa.md §7](./interview-qa.md#7-devsecops-scenarios) | Explain Trivy + NetworkPolicy fix |
| 4 | System design | [interview-qa.md §8](./interview-qa.md#8-system-design-scenarios) | Design CI/CD for 10 microservices |
| 5 | Mock interview round 1 | [interview-qa.md §9](./interview-qa.md#9-mock-interview--full-scenario-round) | "Tell me about a project" — 2 min answer |
| 6 | Mock interview round 2 | Live troubleshooting | Pods Running, Service has no endpoints |
| 7 | Mock interview round 3 | Whiteboard | HTTP request flow: user → ingress → pod |

**Goal:** Deliver confident STAR answers and live troubleshooting.

---

## Daily routine (30–60 min)

1. **Read** one scenario section (10 min)
2. **Draw** the diagram without looking (10 min)
3. **Practice** commands on minikube (20 min)
4. **Say aloud** the interview answer (5 min)

---

## Interview day checklist

- [ ] Can draw CI/CD pipeline from memory
- [ ] Can explain liveness vs readiness with DB failure scenario
- [ ] Can debug CrashLoopBackOff and 502 step-by-step
- [ ] Can explain GitOps + App-of-Apps
- [ ] Can walk through EKS VPC architecture
- [ ] Can describe one incident with STAR method
- [ ] Can explain express-api project end-to-end in 2 minutes

---

## Resources

- [Scenario Q&A with diagrams](./interview-qa.md)
- [Command cheat sheet](../cheatsheets/commands.md)
- [Hands-on projects](../projects/README.md)
