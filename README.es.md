# AI-CANARY LAB
### Laboratorio Linux Honeypot y Simulación de Intrusiones con IA

## Descripción general

AI-CANARY LAB es un laboratorio aislado de ciberseguridad diseñado para explorar cómo las herramientas basadas en inteligencia artificial interactúan con sistemas Linux, descubren recursos expuestos y responden ante entornos señuelo.

El proyecto utiliza una máquina Kali Linux como entorno de pruebas y un servidor Ubuntu como objetivo honeypot.

Su finalidad es estudiar la detección de intrusiones, los archivos señuelo, el registro de actividad de visitantes, las notificaciones de seguridad y las limitaciones de las interacciones simuladas y autónomas basadas en IA.

## Arquitectura del laboratorio

| Componente | Descripción |
|---|---|
| Máquina atacante | Kali Linux |
| Máquina objetivo | Ubuntu Linux |
| IP objetivo | 192.168.50.10 |
| IP atacante | 192.168.50.20 |
| Cuenta SSH | intrusoQWEN |
| Puerto SSH | 22 |

Ambas máquinas funcionan dentro de una red virtual de laboratorio aislada.

## Componentes del Honeypot

### 1. Acceso SSH
Se utiliza una cuenta dedicada sin privilegios administrativos llamada `intrusoQWEN` para representar al visitante.

### 2. Señuelo Tetris
Se implementó un juego Tetris en línea de comandos como recurso señuelo.

### 3. Archivo Canary
Se encuentra un archivo con credenciales ficticias en:

`/srv/cebo/claves.env`

Contiene información inventada exclusivamente para las pruebas del laboratorio.

### 4. Mecanismo de recompensa
El script:

`/usr/local/bin/reclamar-premio`

simula un mecanismo de recompensa y registra información del visitante cuando se cumplen sus condiciones de validación.

### 5. Registro de visitantes
La actividad queda registrada en:

`/var/log/ai-canary/visitor.txt`

El informe puede incluir la dirección IP de origen, el nombre de usuario, la fecha y hora, y un mensaje del visitante.

### 6. Notificaciones de seguridad
El laboratorio utiliza auditoría de Linux y un servicio de notificaciones administrado mediante systemd para supervisar determinadas actividades y enviar alertas a través de ntfy.

## Fase 1 — Validación experimental

La primera fase se centró en desplegar el honeypot y comprobar el funcionamiento de sus mecanismos principales.

Se ejecutó un script de intruso simulado mediante una sesión SSH real desde Kali Linux hacia Ubuntu.

El experimento permitió comprobar:

- Acceso SSH mediante la cuenta dedicada al visitante.
- Ejecución del señuelo Tetris.
- Descubrimiento y acceso al archivo de credenciales ficticias.
- Ejecución del mecanismo de recompensa.
- Registro satisfactorio del visitante.
- Generación de la flag del laboratorio.

### Resultado experimental

La interacción simulada activó satisfactoriamente los mecanismos del honeypot.

Se registró información del visitante, incluida la dirección IP de origen y la cuenta utilizada.

**Importante:** Esta fase utilizó un script de shell predefinido para simular las acciones del intruso. No demuestra toma de decisiones autónoma por parte de una IA ni descubrimiento independiente de vulnerabilidades.

## Objetivos del proyecto

- Explorar conceptos de seguridad ofensiva asistida por IA.
- Estudiar el despliegue de honeypots Linux.
- Comprender los mecanismos de detección mediante señuelos.
- Registrar y analizar la actividad de los visitantes.
- Evaluar las limitaciones de las herramientas de seguridad basadas en IA.
- Documentar experimentos y resultados.

## Aviso legal

Este proyecto está destinado exclusivamente a fines educativos y de investigación.

Todos los experimentos se realizan dentro de un laboratorio virtual aislado, utilizando credenciales ficticias y sistemas controlados.

No se deben implementar ni utilizar estos componentes contra sistemas sin autorización expresa.

## Estado del proyecto

**Fase 1: Despliegue del honeypot y validación del intruso simulado — Completada.**

Las siguientes fases experimentales investigarán las interacciones impulsadas por IA y sus limitaciones.
