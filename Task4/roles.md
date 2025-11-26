| Роль | Права роли | Группы пользователей |
| --- | --- | --- |
| secret-admin | ClusterRole: полный доступ к секретам во всех namespace, чтение всех основных ресурсов (pods, deployments, services, configmaps, events) | Специалист по ИБ |
| namespace-admin | Role: полное управление ресурсами (pods, deployments, services, configmaps, secrets, events) в рамках namespace своего домена | DevOps-инженеры |
| namespace-viewer | Role: только чтение ресурсов (pods, deployments, services, events) и просмотр логов в рамках namespace своего домена. Без доступа к secrets | Разработчики |
