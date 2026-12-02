# ReservaVuelos-Docker

Sistema de reserva de vuelos (interfaz "Quetzal"): backend Node/Express + Sequelize + MySQL y frontend Vue 3 + Vite.

## Pipeline CI/CD

Cada `git push` dispara un pipeline en Jenkins:

1. **CI:** escaneo de secretos (Gitleaks), instalación de dependencias, escaneo de dependencias (npm audit), pruebas y análisis de calidad (SonarQube).
2. **CD:** si el CI queda estable, despliega por SSH en AWS EC2 con Docker Compose y verifica `/api/health`.
3. **Avisos:** los resultados llegan a Slack.

Pipeline verificado desde la rama main.