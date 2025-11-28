Запуск Minikube с поддержкой Network Policies

```bash
minikube start --cni=calico
```

Создание сервисов с метками
```bash
kubectl run front-end-app --image=nginx --labels role=front-end --expose --port 80
kubectl run back-end-api-app --image=nginx --labels role=back-end-api --expose --port 80
kubectl run admin-front-end-app --image=nginx --labels role=admin-front-end --expose --port 80
kubectl run admin-back-end-api-app --image=nginx --labels role=admin-back-end-api --expose --port 80
```

Проверка подов
```bash
kubectl get pods --show-labels
kubectl get services
```

Применение сетевых политик
```bash
kubectl apply -f non-admin-api-allow.yaml
```

Проверка сетевых политик

```bash
kubectl get networkpolicies
kubectl describe networkpolicy default-deny-all
```

Тестирование

frontend -> backend (разрешено)
```bash
kubectl run test-frontend --rm -i -t --image=alpine --labels role=front-end -- sh
wget -qO- --timeout=2 http://back-end-api-app
```

admin-front-end -> admin-back-end-api (разрешено)

```bash
kubectl run test-admin-frontend --rm -i -t --image=alpine --labels role=admin-front-end -- sh
wget -qO- --timeout=2 http://admin-back-end-api-app
```

front-end -> admin-back-end-api (запрещено)

```bash
kubectl run test-frontend-blocked --rm -i -t --image=alpine --labels role=front-end -- sh
wget -qO- --timeout=2 http://admin-back-end-api-app
```

admin-front-end -> back-end-api (запрещено)

```bash
kubectl run test-admin-blocked --rm -i -t --image=alpine --labels role=admin-front-end -- sh
wget -qO- --timeout=2 http://back-end-api-app
```
