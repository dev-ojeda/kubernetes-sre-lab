# Ejercicio 00 — Gestión de Namespaces en Kubernetes

## 1. Objetivo

Crear un namespace dedicado para aislar y organizar los recursos Kubernetes del laboratorio SRE.

No utilizaremos el namespace `default` para desplegar nuestras aplicaciones.

## 2. Namespace del laboratorio

Nombre: `sre-lab`

Todos los recursos de nuestro laboratorio estarán asociados a este namespace, salvo los componentes propios del sistema Kubernetes.

## 3. Crear el namespace

```bash
kubectl create namespace sre-lab
```

**Explicación:**

- `kubectl create`: crea un recurso Kubernetes.
- `namespace`: indica el tipo de recurso.
- `sre-lab`: nombre del namespace.

## 4. Verificar el namespace

```bash
kubectl get namespaces
```

Lista todos los namespaces del clúster.

```bash
kubectl get namespace sre-lab
```

Consulta específicamente el namespace del laboratorio.

## 5. Configurar el contexto de kubectl

```bash
kubectl config set-context --current --namespace=sre-lab
```

Establece `sre-lab` como namespace predeterminado del contexto actual.

Esto permite ejecutar comandos sin repetir `-n sre-lab`.

**Importante:** la configuración afecta al contexto local de kubectl, no modifica el namespace de otros usuarios ni los recursos del clúster.

## 6. Verificar el contexto

```bash
kubectl config view --minify
```

Muestra la configuración del contexto activo, incluido el namespace predeterminado.

También podemos consultar:

```bash
kubectl config current-context
```

Muestra el contexto Kubernetes activo.

## 7. Trabajar explícitamente con el namespace

```bash
kubectl get pods -n sre-lab
kubectl get deployments -n sre-lab
kubectl get services -n sre-lab
```

El parámetro `-n` indica el namespace donde se realizará la consulta.

## 8. Namespace en manifiestos YAML

Todos nuestros recursos de aplicación declararán su namespace:

```yaml
metadata:
  name: nginx
  namespace: sre-lab
```

Esto mantiene la configuración declarativa alineada con la organización del laboratorio.

## 9. Conceptos importantes para SRE

- **Aislamiento lógico:** permite separar y organizar recursos.
- **Administración:** facilita aplicar políticas y cuotas por namespace.
- **RBAC:** permite controlar permisos dentro de un namespace.
- **ResourceQuota:** permite establecer límites de consumo de recursos.
- **NetworkPolicy:** permite controlar comunicaciones entre Pods, según el soporte de red del clúster.

Un namespace no representa por sí solo una frontera de seguridad completa.

## 10. Buenas prácticas adoptadas

1. No desplegar aplicaciones en `default`.
2. Utilizar un namespace dedicado por laboratorio.
3. Declarar `namespace` en los manifiestos.
4. Especificar `-n sre-lab` en los comandos.
5. Verificar el contexto antes de realizar operaciones.

El namespace se crea una sola vez y se reutiliza durante los ejercicios.

## 11. Preguntas de entrevista SRE

**¿Qué es un namespace?**

Es un mecanismo de Kubernetes para organizar y separar recursos dentro de un mismo clúster.

**¿Un namespace proporciona aislamiento de seguridad completo?**

No. Para reforzar la seguridad se necesitan controles adicionales como RBAC y NetworkPolicies.

**¿Qué diferencia existe entre `-n` y `set-context`?**

`-n` especifica el namespace para un comando. `set-context` establece el namespace predeterminado del contexto local.

**¿Se pueden tener varios namespaces en un mismo clúster?**

Sí. Permiten separar aplicaciones, equipos, ambientes y workloads.

## 12. Estado

Namespace `sre-lab` creado y utilizado en el laboratorio.

Política adoptada: utilizar namespaces dedicados para organizar los recursos Kubernetes.
