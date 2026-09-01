# Entregables por etapa — Seguridad × Calidad

Matriz que indica qué **deliverable (entregable)** se produce en cada etapa del
ciclo de desarrollo, en sus dos dimensiones: **seguridad** y **calidad**.

> Doc de trabajo para revisar antes de integrarlo a `guia.md`.

---

## Tabla: entregables por etapa

| Etapa | Entregable de **Seguridad** | Entregable de **Calidad** |
|---|---|---|
| **1. Requerimientos** | Modelo de amenazas (STRIDE) · matriz de roles/permisos (quién accede y a qué) · requisitos de seguridad (auth, autorización, cifrado) · requisitos de cumplimiento (Ley 19.628 / RGPD) | PRD / especificación funcional · criterios de aceptación por requisito · requisitos no funcionales · Definition of Done (DoD) · user stories |
| **2. Diseño** | Diagrama de arquitectura de seguridad (authN/authZ) · diseño de control de acceso (RBAC/ABAC) · plan de protección de datos (PII, cifrado) · flujo de autenticación | Diagrama de arquitectura de componentes · modelo de datos · contratos de API (OpenAPI) · ADRs (registro de decisiones) · matriz de riesgo |
| **3. Desarrollo** | Código con validación de entradas y manejo seguro de errores · secretos en variables de entorno (sin claves hardcodeadas) · mínimo privilegio / default-deny · librerías seguras | Código que cumple estándares (clean code) · CONSTRAINTS.md (barra de calidad) · commits atómicos · revisión intermedia · feature flags opcionales |
| **4. Testing** | Casos de prueba de seguridad (authz, inyección, XSS, CSRF) · pruebas de permisos/roles (usuario sin acceso) · prueba de manejo de secretos | Tests unitarios, de integración y funcionales (happy path + negativos) · casos de prueba documentados (ID, entrada, resultado esperado) · reporte de ejecución · trazabilidad requisito↔test · cobertura |
| **5. Build** | SCA (escaneo de dependencias vulnerables) → reporte · SBOM (inventario + licencias) · secret scan en pre-commit | Compilación/build en verde · análisis estático (lint) → reporte · artefacto compilado (jar/imagen/paquete) |
| **6. CI/CD** | Pipeline con SAST · SCA · secret scanning · DAST · políticas que bloquean merge si hay hallazgos críticos | Pipeline con tests automáticos · umbral de cobertura mínima · quality gates (DoD) · artefacto versionado (imagen/tag) |
| **7. Deploy** | Configuración segura de infra (secretos en gestor, ImagePullSecrets) · hardening (headers, TLS, CORS) · IAM / mínimo privilegio | IaC reproducible (Terraform/Helm/Dockerfile) · automatización de deploy · release notes + tagging · plan de rollback |
| **8. Operación** | Logs de auditoría · monitoreo de seguridad · alertas de anomalías/incidentes · plan de respuesta a incidentes | Observabilidad (métricas, logs estructurados, tracing) · dashboards de rendimiento/disponibilidad · alertas · SLO/SLI · runbooks |
| **9. Mejora continua** | Backlog de vulnerabilidades + plan de remediación · calendario de patch management · retesting | Backlog de deuda técnica/defectos · refactorizaciones · métricas de tendencia de calidad · retrospectiva |

---

## Listado de entregables

### Entregables de seguridad
- Modelo de amenazas (STRIDE)
- Matriz de roles y permisos
- Requisitos de seguridad y de cumplimiento (Ley 19.628 / RGPD)
- Diagrama de arquitectura de seguridad + diseño de autenticación/autorización
- Plan de protección de datos (PII, cifrado)
- Código con validación de entradas, errores seguros y secretos gestionados (`.env` + `.gitignore`)
- Casos de prueba de seguridad (authz, inyección, XSS, CSRF) y de permisos
- Reporte SCA + SBOM
- Pipeline con SAST / SCA / secret-scanning / DAST
- Configuración segura de despliegue (secretos, hardening, IAM)
- Logs de auditoría, monitoreo de seguridad, alertas y plan de respuesta a incidentes
- Backlog de vulnerabilidades + plan de remediación / patch management

### Entregables de calidad
- PRD / especificación funcional y criterios de aceptación
- Definition of Done (DoD)
- Diagrama de arquitectura, modelo de datos, contratos OpenAPI, ADRs
- CONSTRAINTS.md + código conforme a estándares + commits atómicos
- Tests unitarios / integración / funcionales + casos documentados + reporte + cobertura
- Build en verde + reporte de análisis estático (lint)
- Pipeline con tests, umbral de cobertura y quality gates
- Despliegue reproducible (IaC), release notes, plan de rollback
- Observabilidad (logs, métricas, tracing), dashboards, SLO/SLI, runbooks
- Backlog de deuda técnica, refactorizaciones, métricas de tendencia

---

## Glosario de siglas

| Sigla | Explicación | Ejemplo | Herramientas más usadas |
|---|---|---|---|
| **STRIDE** | Metodología de **threat modeling**: Spoofing, Tampering, Repudiation, Information disclosure, Denial of service, Elevation of privilege | Modelo de amenazas de una API con login (¿alguien suplanta al usuario?) | Microsoft Threat Modeling Tool, OWASP Threat Dragon |
| **PRD** | Product Requirements Document — documento de requisitos del producto | Define funcionalidad, alcance y criterios de aceptación de `GET /alumnos` | Notion, Google Docs |
| **DoD** | Definition of Done — criterios para dar por terminada una tarea | "Hecho = pasa tests + revisión + sin vulnerabilidades críticas" | Jira, Notion |
| **RBAC** | Role-Based Access Control — permisos por rol | "Solo el rol `admin` puede borrar alumnos" | Spring Security, Express (middleware) |
| **ABAC** | Attribute-Based Access Control — permisos por atributos | "Un usuario ve solo los alumnos de su sección" | OPA, Auth0 |
| **PII** | Personally Identifiable Information — datos personales | Nombre, correo, RUN | Cifrado (KMS), AWS Macie |
| **authN** | Authentication — comprobar quién es el usuario | Login con JWT/credenciales | Auth0, Keycloak |
| **authZ** | Authorization — comprobar qué puede hacer | Verificar permisos antes de borrar | Spring Security, Casbin |
| **ADR** | Architecture Decision Record — registro de decisiones | "ADR-001: usar Express en vez de NestJS" | adr-tools (Markdown en repo) |
| **SCA** | Software Composition Analysis — análisis de dependencias | Escanear librerías de `npm`/`Maven` y sus vulnerabilidades | OWASP Dependency-Check, Snyk |
| **SBOM** | Software Bill of Materials — inventario de dependencias | Lista SPDX/CycloneDX de todos los paquetes | Syft, CycloneDX |
| **SAST** | Static Application Security Testing — análisis del código estático | Analizar el código fuente sin ejecutarlo (buscar inyección) | SonarQube, Semgrep |
| **DAST** | Dynamic Application Security Testing — prueba la app corriendo | Pentest automatizado contra la API desplegada | OWASP ZAP, Burp Suite |
| **CI/CD** | Continuous Integration / Continuous Delivery — integración y entrega continua | Pipeline que testea y despliega al hacer push | GitHub Actions, GitLab CI |
| **IAM** | Identity and Access Management — gestión de identidad y accesos | Usuarios, roles y políticas de acceso en la nube | AWS IAM, Okta |
| **TLS** | Transport Layer Security — cifra la comunicación | Acceso por `https://` (certificados) | Let's Encrypt, cert-manager |
| **CORS** | Cross-Origin Resource Sharing — permite llamadas entre orígenes | El frontend en :5173 llama a la API en :3000 | middleware `cors` (Express), Spring CORS |
| **SLO** | Service Level Objective — objetivo de nivel de servicio | "99.9% de disponibilidad" | Prometheus + Alertmanager, Grafana |
| **SLI** | Service Level Indicator — indicador medible | Tiempo de respuesta p95, % de éxito | Prometheus, New Relic |
| **XSS** | Cross-Site Scripting — inyección de script en el navegador | Insertar `<script>` en un formulario no validado | OWASP ZAP, SonarQube |
| **CSRF** | Cross-Site Request Forgery — forzar peticiones desde otro sitio | Enviar una petición maliciosa con sesión activa | OWASP ZAP (tokens CSRF) |
| **IaC** | Infrastructure as Code — infraestructura definida en código | Definir servidores/redes con Terraform o Helm | Terraform, Helm |

---

## ¿Qué es y cómo hacer Threat Modeling (STRIDE)?

**Threat modeling** es pensar **como un atacante, ANTES de construir** el
sistema, para descubrir qué podría salir mal y decidir cómo defenderlo. En vez
de "agregar seguridad al final", se hace explícita desde el diseño.

**STRIDE** es la lupa con **6 categorías de amenaza**. Se aplica por cada
funcionalidad/endpoint: te preguntas, para cada letra, ¿cómo lo rompería?

| Letra | Amenaza | Pregunta guía | Ejemplo en la API de alumnos |
|---|---|---|---|
| **S**poofing | Suplantación | ¿Puedo hacerme pasar por otro? | Un atacante se hace pasar por un alumno o por `admin` (login falso, token robado) |
| **T**ampering | Alteración | ¿Puedo modificar datos que no debo? | Cambiar el `email` o la `nota` de otro alumno en la petición |
| **R**epudiation | Repudio | ¿Puede negar que hizo algo? | Un usuario ejecuta una acción y dice "yo no fui" (no hay logs/auditoría) |
| **I**nformation disclosure | Fuga de información | ¿Se filtran datos que no tocan? | El endpoint devuelve datos de todos, o el CSV con RUN/emails queda expuesto |
| **D**enial of service | Denegación de servicio | ¿Puedo tumbar/saturar el sistema? | Un bot lanza miles de peticiones y la API se cae (sin rate limit) |
| **E**levation of privilege | Escalada de privilegios | ¿Puedo obtener más permisos? | Un usuario normal logra ejecutar algo de `admin` u otro rol |

### Mini-ejemplo aplicado (preguntas de referencia)

Para el endpoint `GET /alumnos` (o cualquier funcionalidad), responde estas 6:

1. **¿Cómo entro sin ser alumno?** → Spoofing (login/contraseña débil, token sin validar).
2. **¿Puedo borrar un alumno de otra sección?** → Escalada (no se verifica rol/permiso).
3. **¿El endpoint filtra mis datos o devuelve todo?** → Fuga de información.
4. **¿Hay registro de quién hizo qué?** → Repudio (falta log de auditoría).
5. **¿Puedo inundarla de peticiones?** → Denegación de servicio (sin rate limit).
6. **¿Puedo alterar mi nota en el CSV?** → Alteración (no se valida el input).

### Cómo transformarlo en entregable

Cada amenaza detectada se convierte en un **requisito de seguridad**:

```text
Threat (S) → "El endpoint debe autenticar antes de responder."
Threat (E) → "Solo el rol admin/mod puede modificar alumnos."
Threat (I) → "El endpoint solo devuelve los datos del usuario logueado."
Threat (R) → "Cada acción queda registrada en un log de auditoría."
Threat (D) → "Aplicar rate-limiting / límite de peticiones."
Threat (T) → "Validar y sanear todos los inputs antes de usarlos."
```

> **Entregable:** el **modelo de amenazas** (matriz STRIDE) + esta lista de
> requisitos de seguridad. Es el entregable de la etapa **1. Requerimientos**
> (y alimenta la etapa **2. Diseño**).
