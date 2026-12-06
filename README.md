# ReservaVuelos-Docker

Sistema de reserva de vuelos (interfaz "Quetzal"): backend Node/Express + Sequelize + MySQL y frontend Vue 3 + Vite.

## Pipeline CI/CD

Cada `git push` dispara un pipeline en Jenkins:

1. **CI:** escaneo de secretos (Gitleaks), instalación de dependencias, escaneo de dependencias (npm audit), pruebas y análisis de calidad (SonarQube).
2. **CD:** si el CI queda estable, entra por SSH a AWS EC2, construye las imágenes con el commit exacto y las despliega en Kubernetes (k3s); al final verifica `/api/health`.
3. **Avisos:** los resultados llegan a Slack.

Pipeline verificado desde la rama main.