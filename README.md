# Kubernetes SRE Lab

Laboratorio práctico de Kubernetes orientado al desarrollo y fortalecimiento de habilidades **SRE, DevOps y Cloud Engineering**.

El proyecto utiliza un clúster local basado en [Kind](https://kind.sigs.k8s.io/) para practicar administración de Kubernetes, despliegues, networking, observabilidad y resolución de incidentes.

## Objetivos

- Administrar clústeres Kubernetes.
- Implementar Deployments, Services y probes.
- Comprender networking, Ingress y enrutamiento.
- Diagnosticar fallos de conectividad y disponibilidad.
- Implementar métricas y observabilidad.
- Practicar troubleshooting desde una perspectiva SRE.
- Documentar procedimientos y escenarios de incidentes.

## Arquitectura del laboratorio

- **Host:** Ubuntu 24.04
- **Container runtime:** Docker
- **Kubernetes:** Kind
- **Nodos:** 1 control-plane y 2 workers
- **Networking:** Services, Ingress y Traefik
- **Observabilidad:** Metrics Server
- **Namespace de trabajo:** `sre-lab`

## Estructura del repositorio

```text
kubernetes-sre-lab/
├── cluster/        # Configuración del clúster Kind
├── docs/           # Documentación y ejercicios
├── incidents/      # Escenarios de troubleshooting
├── networking/     # Services, Ingress y EndpointSlices
├── observability/  # Componentes de observabilidad
├── scripts/        # Automatización y diagnósticos
├── workloads/      # Aplicaciones y cargas de trabajo
└── .vscode/        # Configuración del editor
```

## Ejercicios

| Área | Contenido |
| --- | --- |
| Kubernetes fundamentals | Namespaces y configuración del clúster |
| Workloads | Deployments, réplicas y probes |
| Networking | Services, EndpointSlices e Ingress |
| Troubleshooting | Incidentes 502 y 503 |
| Observabilidad | Metrics Server y diagnósticos |
| SRE | Análisis de fallos y recuperación |

## Filosofía

Los ejercicios buscan reproducir situaciones operacionales reales, entender sus causas y aplicar soluciones sostenibles.

Se prioriza el diagnóstico basado en evidencias, la automatización, la separación de responsabilidades y la documentación técnica.

---

**Proyecto personal de aprendizaje y práctica SRE / DevOps.**
