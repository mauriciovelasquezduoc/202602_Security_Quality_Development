# Guía: Desarrollo Node.js asistido por IA con agent-skills

Guía práctica para lanzar un **microservicio Node.js simple** (leer `alumnos.csv`
y exponer `GET /alumnos`) usando **opencode** + **addyosmani/agent-skills**, de
manera que el desarrollo sea **asistido por IA y de calidad**, etapa por etapa.

> Este archivo vive dentro del laboratorio `ia-lab`. La secuencia está corregida
> para usar los **nombres reales** de las skills (ver nota al final).

---

## 1. ¿Qué es agent-skills?

`addyosmani/agent-skills` es una colección de **~25 skills** (workflows) que
enseñan a un agente de IA a trabajar como un equipo de ingeniería senior. No son
prompts genéricos: son **procesos con pasos, puertas de calidad y evidencia
obligatoria**.

Cada skill cubre una fase del desarrollo y termina exigiendo **verificación**
("parece bien" no basta). Eso convierte el desarrollo asistido por IA en un
proceso **disciplinado**, en el que la calidad se define y se comprueba, no se
asume.

## 2. Relación skill ↔ calidad

| Skill (real) | Fase | Qué asegura en calidad |
|---|---|---|
| `spec-driven-development` | Definir | Requisitos claros y alcance cerrado → menos re-trabajo/defectos |
| `context-engineering` | Contexto | Entender el dato real (CSV) → evita suposiciones y errores de parseo |
| `api-and-interface-design` | Diseño | Contrato definido **antes** del código (*contract-first*) → API estable y documentada |
| `planning-and-task-breakdown` | Plan | Tareas pequeñas verificables → cada pieza se puede comprobar |
| `incremental-implementation` | Construir | Cambios pequeños y reversibles → bugs localizables y rollback fácil |
| `test-driven-development` | Probar | El código nace probado → la prueba es la evidencia de calidad |
| `doubt-driven-development` | Revisar supuestos | Atrapa casos borde y riesgos **antes** de que lleguen a producción |
| `code-review-and-quality` | Revisar | Gate de calidad en 5 ejes antes de fusionar |
| `constraint-driven-development` | Verificar | Fija la **barra de calidad** y detecta si el agente silencia checks |
| `shipping-and-launch` + `ci-cd-and-automation` | Desplegar | Despliegue con gates automáticos y rollback |
| `observability-and-instrumentation` | Operar | Calidad medible y diagnosticable en producción |

**En una frase:** la calidad no es un paso final; es un **gate que se define y se
verifica en cada etapa** del pipeline.

---

## 3. Flujo de 12 etapas para el microservicio Node.js

Data: `alumnos.csv` · Objetivo: API `GET /alumnos` (Swagger/ReDoc/OpenAPI).

| # | Etapa | Skill de Addy (real) | Objetivo | Invocación recomendada |
|---|---|---|---|---|
| 1 | Entender el problema | `spec-driven-development` (`/spec`) | Alcance, restricciones y criterios de éxito | "Invoca `spec-driven-development` (/spec). Tengo `alumnos.csv` y necesito una API Node.js que exponga `GET /alumnos`. Define objetivo, alcance, restricciones y criterios de aceptación." |
| 2 | Construir contexto | `context-engineering` | Comprender la estructura del CSV | "Invoca `context-engineering`. Analiza `alumnos.csv`: columnas, tipos de datos, volumen esperado y validaciones necesarias." |
| 3 | Diseñar la solución | `api-and-interface-design` | Diseñar el **contrato** de la API (*contract-first*) | "Invoca `api-and-interface-design`. Diseña el contrato OpenAPI de una API Node.js + Express que exponga `GET /alumnos`: esquema de respuesta y códigos 200/400/500." |
| 4 | Planificar trabajo | `planning-and-task-breakdown` (`/plan`) | Generar roadmap | "Invoca `planning-and-task-breakdown` (/plan). Genera el plan de implementación completo para construir la API." |
| 5 | Dividir tareas | `planning-and-task-breakdown` (o `incremental-implementation`) | Crear backlog técnico en slices | "Divide la implementación en tareas pequeñas y ejecutables con `incremental-implementation`." |
| 6 | Construir código | `incremental-implementation` (`/build`) | Implementar por slices probando | "Invoca `incremental-implementation` (/build). Genera la implementación Node.js que lee `alumnos.csv` y expone `GET /alumnos`." |
| 7 | Desafiar supuestos | `doubt-driven-development` | Identificar riesgos y casos borde | "Invoca `doubt-driven-development`. Evalúa fallas posibles: archivo inexistente, columnas faltantes, CSV vacío o registros corruptos." |
| 8 | Crear pruebas | `test-driven-development` (`/test`) | Construir los tests del endpoint | "Invoca `test-driven-development` (/test). Genera pruebas para `GET /alumnos` (happy path + CSV vacío + malformado)." |
| 9 | Revisar calidad | `code-review-and-quality` (`/review`) | Revisar la implementación | "Invoca `code-review-and-quality` (/review). Revisa calidad, legibilidad, mantenibilidad y posibles defectos." |
| 10 | Verificar resultado | `constraint-driven-development` (`/constraints`) | Validar cumplimiento | "Invoca `constraint-driven-development` (/constraints). Confirma que `GET /alumnos` cumple la barra de calidad y que no se silencian checks ni se saltan tests." |
| 11 | Preparar despliegue | `shipping-and-launch` + `ci-cd-and-automation` | Preparar la entrega | "Invoca `shipping-and-launch` + `ci-cd-and-automation`. Genera plan de despliegue, gates y rollback." |
| 12 | Operación | `observability-and-instrumentation` | Definir observabilidad | "Invoca `observability-and-instrumentation`. Define métricas, logs estructurados y alertas para la API." |

---

## 4. Cómo invocarlas (en el laboratorio `ia-lab`)

```bash
cd 00Real/salida/ia-lab
docker compose up -d --build      # levanta la máquina (la app ya cubre :3000)
docker compose exec ia-lab bash   # entras al contenedor
opencode                          # abres el agente (detecta las 25 skills)
```

Luego pegas la **invocación** de la etapa correspondiente (columna derecha de la
tabla). El flujo se recorre de la etapa 1 a la 12; al final tenés una API con
contrato, pruebas, revisión de calidad y plan de despliegue/operación.

---

## 5. Nota — correcciones aplicadas

En tu versión original varios nombres **no existen** en `addyosmani/agent-skills`.
Aquí están reemplazados por los reales:

| Nombre original (no existe) | Nombre real |
|---|---|
| `define` | `spec-driven-development` (comando `/spec`) |
| `architecture-planning` | `api-and-interface-design` |
| `plan` | `planning-and-task-breakdown` (comando `/plan`) |
| `task-decomposition` | `planning-and-task-breakdown` / `incremental-implementation` |
| `test-generation` | `test-driven-development` |
| `code-review` | `code-review-and-quality` (comando `/review`) |
| `verification` | `constraint-driven-development` (verificar la "barra") |
| `release-planning` | `shipping-and-launch` + `ci-cd-and-automation` |
| `monitoring` | `observability-and-instrumentation` |

Además, el paso 6 (`source-driven-development` para "leer el CSV") se cambió por
`incremental-implementation`, porque `source-driven-development` sirve para
fundamentar decisiones en **documentación oficial**, no para leer un archivo de datos.

---

## 6. Matriz Seguridad × Calidad × Skills

Además de las fases, a cada etapa del desarrollo le corresponde una **dimensión
de seguridad** y una de **calidad**, con sus **entregables** y la **skill de
`agent-skills`** que la sostiene. Es la visión DevSecOps: la calidad y la
seguridad se definen y se verifican en cada etapa, no al final.

| Etapa | Seguridad | Calidad | Entregable de seguridad | Entregable de calidad | Skill de Addy |
|---|---|---|---|---|---|
| 1. Requerimientos | Quién accede y manipula qué · threat modeling (STRIDE) · normativa (Ley 19.628 / RGPD) | Funcionalidad, alcance y criterios de aceptación | Modelo de amenazas · matriz de roles/permisos · requisitos de seguridad y cumplimiento | PRD/especificación · criterios de aceptación · Definition of Done | `spec-driven-development` (`/spec`) |
| 2. Diseño | Autenticación, autorización (RBAC), protección de datos | Arquitectura, mantenibilidad, escalabilidad | Diagrama de arquitectura de seguridad · diseño de acceso (RBAC/ABAC) · plan de cifrado | Diagrama de componentes · contrato OpenAPI · ADRs | `api-and-interface-design` |
| 3. Desarrollo | Validación de entradas · errores seguros · secretos (`.env`) · mínimo privilegio | Estándares de código, clean code, testabilidad | Código seguro · secretos gestionados · validación de inputs | `CONSTRAINTS.md` · commits atómicos · código conforme a estándares | `incremental-implementation` (`/build`) + `test-driven-development` |
| 4. Testing | Pruebas de vulnerabilidades y permisos (authz, inyección, XSS, CSRF) | Unitarias, integración, funcionales | Casos de prueba de seguridad · pruebas de roles/permisos | Casos de prueba documentados · reporte · trazabilidad · cobertura | `browser-testing-with-devtools` + `debugging-and-error-recovery` |
| 5. Build | SCA (dependencias vulnerables) · SBOM · secret scan | Compilación y análisis estático | Reporte SCA · SBOM · secret scan en pre-commit | Build en verde · reporte de lint · artefacto compilado | `test-driven-development` (`/test`) |
| 6. CI/CD | SAST · SCA · secret scanning · DAST · bloqueo de merge | Tests automáticos, cobertura, quality gates | Pipeline con escaneos · políticas de bloqueo | Pipeline con tests · umbral de cobertura · quality gates | `ci-cd-and-automation` |
| 7. Deploy | Configuración segura de infra (secretos, hardening, IAM) | Automatización y reproducibilidad | Configuración segura · hardening (TLS, headers, CORS) · IAM | IaC reproducible · release notes · plan de rollback | `shipping-and-launch` + `ci-cd-and-automation` |
| 8. Operación | Logs, monitoreo, alertas, respuesta a incidentes | Performance, disponibilidad, observabilidad | Logs de auditoría · alertas de seguridad · plan de incidentes | Observabilidad (log/métrica/trace) · SLO · runbooks | `observability-and-instrumentation` |
| 9. Mejora continua | Corregir vulnerabilidades, patch management | Corregir defectos y deuda técnica | Backlog de vulnerabilidades · plan de remediación · retesting | Backlog de deuda técnica · métricas de tendencia · retrospectiva | `code-review-and-quality` + `deprecation-and-migration` |

> El detalle completo de entregables (con listados) está en
> `entregables_seguridad_calidad.md`.
