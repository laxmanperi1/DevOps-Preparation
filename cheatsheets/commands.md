# DevOps Command Cheat Sheet

Quick reference for interviews and live troubleshooting.

---

## kubectl

```bash
# Get resources
kubectl get pods,svc,ingress,deploy -n <namespace>
kubectl get pods -o wide -n express-api
kubectl get events -n express-api --sort-by='.lastTimestamp'

# Debug
kubectl describe pod <name> -n <namespace>
kubectl logs <pod> -n <namespace> --previous
kubectl logs -f -l app=express-api -n express-api
kubectl exec -it <pod> -n <namespace> -- sh

# Deploy
kubectl apply -k deploy/overlays/dev
kubectl rollout status deployment/express-api -n express-api
kubectl rollout undo deployment/express-api -n express-api
kubectl rollout history deployment/express-api -n express-api

# Scale
kubectl scale deployment express-api --replicas=3 -n express-api
kubectl top pods -n express-api

# Port forward
kubectl port-forward svc/express-api -n express-api 8080:80
kubectl port-forward svc/argocd-server -n argocd 8080:443
```

---

## Docker

```bash
docker build -t express-api:1.0.0 .
docker run -p 3000:3000 express-api:1.0.0
docker ps / docker logs <container>
docker exec -it <container> sh

# Security scan
trivy image express-api:1.0.0 --severity CRITICAL,HIGH

# minikube
minikube image load express-api:1.0.0
```

---

## Git

```bash
git status / git log --oneline -10
git add . && git commit -m "message"
git push origin main
git revert <commit>          # GitOps rollback
git merge origin/main
git branch -M main
```

---

## Terraform

```bash
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
terraform destroy
terraform state list
terraform force-unlock <id>   # only if stale lock confirmed
```

---

## ArgoCD

```bash
kubectl get applications -n argocd
argocd app list
argocd app diff express-api-dev
argocd app sync express-api-dev --force
argocd app history express-api-dev

# UI
kubectl port-forward svc/argocd-server -n argocd 8080:443
# Password:
kubectl get secret argocd-initial-admin-secret -n argocd \
  -o jsonpath='{.data.password}' | base64 -d && echo
```

---

## Prometheus / Grafana

```bash
kubectl port-forward -n monitoring svc/kube-prometheus-stack-grafana 3000:80
kubectl port-forward -n monitoring svc/kube-prometheus-stack-prometheus 9090:9090
kubectl get servicemonitor -n express-api
kubectl get prometheusrule -n monitoring
```

---

## minikube

```bash
minikube start --driver=docker
minikube status
minikube addons enable ingress
minikube image load <image:tag>
minikube ip
minikube delete
```

---

## Troubleshooting flow (memorize)

```bash
# 1. What's broken?
kubectl get pods -n <ns>

# 2. Why?
kubectl describe pod <name> -n <ns>
kubectl logs <name> -n <ns> --previous

# 3. Network?
kubectl get endpoints -n <ns>
kubectl get ingress -n <ns>

# 4. Rollback?
kubectl rollout undo deployment/<name> -n <ns>
```
