# Ejercicio 02 — Deployments, Pods y ReplicaSets

## 1. Objetivo

Desplegar una aplicación NGINX en Kubernetes utilizando un Deployment, comprender la relación entre Deployment, ReplicaSet y Pods, y comprobar el mecanismo de recuperación automática.

## 2. Contexto del laboratorio

| Parámetro | Valor |
|---|---|
| Cluster | sre-lab |
| Namespace | sre-lab |
| Deployment | nginx |
| Imagen | nginx:1.29 |
| Réplicas deseadas | 2 |
| CPU request | 100m |
| CPU limit | 250m |
| Memory request | 64Mi |
| Memory limit | 128Mi |

## 3. Arquitectura de los recursos

```text
Deployment: nginx
       |
       v
ReplicaSet
       |
       +------------------+
       |                  |
       v                  v
    Pod nginx-1        Pod nginx-2
       |                  |
       v                  v
    Container          Container
      NGINX               NGINX
```

### Responsabilidad de cada recurso

- **Deployment:** administra las actualizaciones y el estado deseado de la aplicación.
- **ReplicaSet:** mantiene la cantidad de Pods solicitada.
- **Pod:** unidad mínima desplegable de Kubernetes.
- **Container:** ejecuta la aplicación NGINX.

## 4. Manifiesto Kubernetes

Archivo: `workloads/nginx/deployment.yaml`

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: nginx
  namespace: sre-lab
spec:
  replicas: 2
  selector:
    matchLabels:
      app: nginx
  template:
    metadata:
      labels:
        app: nginx
    spec:
      containers:
        - name: nginx
          image: nginx:1.29
          ports:
            - containerPort: 80
          resources:
            requests:
              cpu: 100m
              memory: 64Mi
            limits:
              cpu: 250m
              memory: 128Mi
```

Nota: este es el fragmento de configuración centrado en Deployment y réplicas. Las probes se documentan en el ejercicio correspondiente.

## 5. Procedimiento práctico

### 5.1 Verificar el namespace

```bash
kubectl get namespace sre-lab
```

Comprueba que existe el namespace donde desplegaremos la aplicación.

### 5.2 Aplicar el Deployment

```bash
kubectl apply -f workloads/nginx/deployment.yaml
```

Crea o actualiza el Deployment según el manifiesto.

### 5.3 Verificar el Deployment

```bash
kubectl get deployments -n sre-lab
```

Permite comprobar las réplicas deseadas, disponibles y actualizadas.

### 5.4 Inspeccionar los Pods

```bash
kubectl get pods -n sre-lab -o wide
```

Muestra el estado de los Pods, sus IP y los nodos donde están ejecutándose.

### 5.5 Inspeccionar el ReplicaSet

```bash
kubectl get replicasets -n sre-lab
```

Muestra los ReplicaSets administrados por los Deployments.

### 5.6 Inspeccionar el Deployment

```bash
kubectl describe deployment nginx -n sre-lab
```

Permite revisar:
- Réplicas deseadas y disponibles.
- Selector de etiquetas.
- Imagen utilizada.
- Estrategia de actualización.
- Eventos asociados.

### 5.7 Verificar el rollout

```bash
kubectl rollout status deployment/nginx -n sre-lab
```

Espera hasta que el Deployment alcance el estado esperado.

## 6. Ejercicio práctico: Self-Healing

### Objetivo

Comprobar cómo Kubernetes recupera la cantidad deseada de Pods cuando uno es eliminado.

Primero identificamos los Pods:

```bash
kubectl get pods -n sre-lab -o wide
```

Seleccionamos uno de los Pods NGINX y lo eliminamos:

```bash
kubectl delete pod NOMBRE_DEL_POD -n sre-lab
```

Importante: sustituir `NOMBRE_DEL_POD` por el nombre real obtenido en la consulta anterior.

Volvemos a consultar:

```bash
kubectl get pods -n sre-lab -o wide
```

Verificamos el Deployment:

```bash
kubectl get deployment nginx -n sre-lab
```

### Resultado observado

- Se eliminó un Pod NGINX.
- El ReplicaSet detectó que faltaba una réplica.
- Kubernetes creó un nuevo Pod.
- El Deployment volvió a mantener dos réplicas disponibles.

Los nombres de los Pods son dinámicos y pueden cambiar durante las recreaciones.

## 7. Conceptos SRE

**Estado deseado:** configuración que Kubernetes intenta mantener continuamente.

**Control Loop:** mecanismo de reconciliación que compara el estado actual con el estado deseado.

**Self-Healing:** capacidad de recuperación automática ante determinados fallos.

**ReplicaSet:** controlador que garantiza la cantidad deseada de Pods.

**Deployment:** controlador que administra ReplicaSets y permite gestionar actualizaciones de aplicaciones.

**Declarative Configuration:** definimos cómo queremos que funcione el sistema y Kubernetes intenta alcanzar ese estado.

## 8. Preguntas de entrevista

**¿Cuál es la diferencia entre un Pod y un Deployment?**

Un Pod ejecuta uno o varios contenedores. Un Deployment administra la aplicación y mantiene sus Pods mediante ReplicaSets.

**¿Qué ocurre cuando eliminas un Pod administrado por un Deployment?**

El ReplicaSet detecta que hay menos Pods que los deseados y crea un reemplazo.

**¿Quién crea los Pods: Deployment o ReplicaSet?**

El Deployment administra el ReplicaSet, y el ReplicaSet crea y mantiene los Pods.

**¿Qué es el estado deseado?**

Es la configuración declarada que Kubernetes intenta mantener mediante sus controladores.

**¿El Self-Healing garantiza que una aplicación nunca tendrá interrupciones?**

No. La recuperación depende de la disponibilidad de nodos, recursos, réplicas, configuración y otros factores. Mantener réplicas ayuda a mejorar la resiliencia, pero no garantiza disponibilidad absoluta.

## 9. Estado del ejercicio

Ejercicio practicado y verificado.

- Deployment NGINX operativo.
- Dos réplicas disponibles.
- Pods distribuidos entre los Workers en la comprobación realizada.
- Eliminación controlada de un Pod.
- Recuperación automática mediante ReplicaSet.

## 10. Próximo ejercicio

Ejercicio 03 — Requests, Limits y administración de recursos CPU y memoria.
