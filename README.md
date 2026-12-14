# ПЗ 13 — Terraform и GitHub

Конфигурация создаёт один публичный учебный репозиторий и защиту ветки main.
Скопируйте terraform.tfvars.example в terraform.tfvars и задайте владельца.
Токен задаётся через GITHUB_TOKEN. Выполните terraform init и terraform plan.
Применяйте только проверенный план. Для уже созданных ресурсов используйте
исходный state или импорт. Ревьюер и webhook в действующий HCL не добавлены.
