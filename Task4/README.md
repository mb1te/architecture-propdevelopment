Запуск кластера: 
```bash
minikube start
```

Создание namespace 
```bash
kubectl create namespace sales
```

Создание пользователей:
```bash
chmod +x create-users.sh
./create-users.sh
```

Применение ролей:
```bash
kubectl apply -f roles.yaml
kubectl apply -f bindings.yaml
```

Проверка созданных ролей:
```bash
kubectl get clusterroles | grep -E "secret-admin|namespace-admin|namespace-viewer"
```

Проверка биндингов:

```bash
kubectl get clusterrolebindings | grep secret-admin
kubectl get rolebindings -n sales
```
