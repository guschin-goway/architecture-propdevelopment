## Запустить minikube и добавить RBAC
```bash
minikube start --cni=calico
kubectl create namespace app-space --dry-run=client -o yaml | kubectl apply -f -
kubectl create serviceaccount default -n app-space --dry-run=client -o yaml | kubectl apply -f -
kubectl run front-end-app --image=nginx --labels role=front-end -n app-space --expose --port 80 
kubectl run back-end-api-app --image=nginx --labels role=back-end-api -n app-space --expose --port 80
kubectl run admin-front-end-app --image=nginx --labels role=admin-front-end -n app-space --expose --port 80
kubectl run admin-back-end-api-app --image=nginx --labels role=admin-back-end-api -n app-space --expose --port 80 
kubectl apply -f https://docs.projectcalico.org/manifests/calico.yaml
kubectl apply -f non-admin-api-allow.yaml
```

## Удалить кластер minikube
```bash
minikube delete
```