# Ejercicio 01 — Creación e inspección del clúster Kubernetes con Kind

## 1. Objetivo

Construir un clúster Kubernetes local mediante Kind (Kubernetes IN Docker), comprender su arquitectura y verificar la disponibilidad de sus nodos.

## 2. Arquitectura del laboratorio

Clúster: `sre-lab`

Versión Kubernetes: `v1.37.0`

| Nodo | Rol |
|---|---|
| sre-lab-control-plane | Control Plane |
| sre-lab-worker | Worker |
| sre-lab-worker2 | Worker |

**Infraestructura:** Ubuntu 24.04.5 LTS, Docker y Kind.

Los nodos de Kind son contenedores Docker, no máquinas virtuales independientes.

## 3. Configuración del clúster

Archivo: `cluster/kind-config.yaml`

```yaml
kind: Cluster
apiVersion: kind.x-k8s.io/v1alpha4

name: sre-lab

nodes:
  - role: control-plane
  - role: worker
  - role: worker
```

### Explicación

- `kind`: tipo de recurso que define la configuración del clúster.
- `apiVersion`: versión del esquema de configuración de Kind.
- `name`: nombre del clúster.
- `nodes`: define los nodos que se crearán.
- `control-plane`: nodo que aloja los componentes de control de Kubernetes.
- `worker`: nodo destinado a ejecutar workloads.

## 4. Comandos utilizados

### 4.1 Consultar clústeres Kind

```bash
kind get clusters
```

Lista los clústeres Kind existentes en el entorno.

### 4.2 Consultar contexto Kubernetes

```bash
kubectl config current-context
```

Muestra el contexto activo de kubectl.

Contexto esperado: `kind-sre-lab`.

### 4.3 Consultar nodos

```bash
kubectl get nodes
```

Lista los nodos y muestra su estado, roles, versión y antigüedad.

Resultado esperado: tres nodos en estado `Ready`.

### 4.4 Consultar información ampliada

```bash
kubectl get nodes -o wide
```

Muestra información adicional como direcciones IP, sistema operativo y runtime de contenedores.

### 4.5 Inspeccionar los nodos

```bash
kubectl describe nodes
```

Permite analizar:
- Capacidad y recursos disponibles.
- Condiciones del nodo.
- Versiones de Kubernetes y runtime.
- Pods asignados.
- Eventos del nodo.

### 4.6 Consultar consumo de recursos

```bash
kubectl top nodes
```

Muestra el consumo actual de CPU y memoria de los nodos.

Requiere que Metrics Server esté disponible.

### 4.7 Consultar Pods del sistema

```bash
kubectl get pods -A
```

Lista los Pods de todos los namespaces, incluidos los componentes de `kube-system`.

## 5. Conceptos SRE

**Control Plane:** administra el estado del clúster y coordina las operaciones de Kubernetes.

**Worker:** ejecuta las aplicaciones desplegadas.

**Scheduler:** selecciona el nodo donde se ejecutará cada Pod.

**Kubelet:** agente que administra los Pods en cada nodo.

**Container Runtime:** ejecuta los contenedores; en nuestro laboratorio utilizamos containerd.

**Estado Ready:** indica que el nodo está preparado para aceptar Pods según las condiciones de Kubernetes.

## 6. Resultado del ejercicio

- Clúster `sre-lab` creado.
- Un nodo Control Plane.
- Dos nodos Worker.
- Tres nodos en estado `Ready`.
- Contexto Kubernetes `kind-sre-lab`.
- Runtime containerd operativo.

## 7. Preguntas de entrevista SRE

**¿Qué diferencia existe entre Control Plane y Worker?**

El Control Plane administra el clúster y toma decisiones de control. Los Workers ejecutan los workloads.

**¿Qué significa que un nodo esté Ready?**

Que sus condiciones indican que está disponible para recibir Pods y que el kubelet está operativo.

**¿Qué es Kind?**

Es una herramienta que permite ejecutar clústeres Kubernetes utilizando contenedores Docker como nodos.

**¿Los nodos Kind son máquinas virtuales?**

No. Son contenedores Docker que simulan los nodos del clúster.

**¿Qué ocurre si un Worker deja de estar disponible?**

El Control Plane detecta el cambio de condiciones. Los Pods afectados pueden necesitar ser reprogramados en otros nodos, dependiendo de sus controladores y de las condiciones del clúster.

## 8. Estado

Ejercicio completado y verificado en el laboratorio.

Próximo ejercicio: despliegue de aplicaciones mediante Deployments y administración de Pods.
