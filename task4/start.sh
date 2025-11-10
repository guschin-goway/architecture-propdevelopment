#!/bin/bash

minikube start
minikube status
kubectl create namespace team-space
kubectl apply -f assets/users.yaml
kubectl get sa -n kube-system | grep -E 'test'
kubectl apply -f assets/roles.yaml
kubectl get clusterrole
kubectl get role -n team-space
kubectl apply -f assets/bindings.yaml
kubectl get clusterrolebinding | grep -E 'test'
kubectl get rolebinding -n team-space