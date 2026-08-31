# ia-lab — Linux + opencode + agent-skills

Imagen **Ubuntu 24.04** con **opencode** y **addyosmani/agent-skills**
preinstalados, más un `workspace/` con una **app simple** para arrancar.

Es una máquina Linux liviana pensada para que los alumnos **entren desde
Windows** (Docker Desktop + WSL2), vean cómo se usa opencode con las skills de
calidad, y puedan correr una aplicación sencilla.

---

## 1. Requisitos en el equipo (Windows)

1. **Docker Desktop** instalado.
2. **WSL 2** habilitado (Docker Desktop normalmente lo pide al instalarse).
   Si no: `wsl --install` desde PowerShell como administrador.
3. **Git** (opcional, para clonar) o simplemente descargar la carpeta.

---

## 2. Armar y levantar la máquina

Abrí una terminal (PowerShell o cmd) en la carpeta `ia-lab` y ejecutá:

```bash
docker compose up -d --build
```

- La primera vez **compila la imagen** (descarga Ubuntu, Node, opencode y las
  skills). Tarda unos minutos.
- Al terminar, el contenedor `ia-lab` queda corriendo en segundo plano y la
  **app simple ya está levantada** en `http://localhost:3000` (se inicia sola).

**Comandos útiles:**

| Comando | Qué hace |
|---|---|
| `docker compose up -d --build` | Compila y levanta la máquina |
| `docker compose ps` | Ver que está corriendo |
| `docker compose logs -f` | Ver logs |
| `docker compose down` | Apagar la máquina |

---

## 3. Entrar a la máquina desde Windows

```bash
docker compose exec ia-lab bash
```

Verás un prompt dentro de Linux. Para comprobar que está todo:

```bash
cat /etc/os-release | grep PRETTY_NAME   # Ubuntu 24.04
opencode --version                        # CLI de opencode
ls ~/.config/opencode/skills | grep addyosmani   # ~24 skills cableadas
```

Para salir de la máquina: `exit`.

> **Tip:** con `docker compose exec ia-lab bash` entrás a la misma máquina;
> con `docker compose run --rm ia-lab bash` creás una instancia de un solo uso.

---

## 4. La aplicación simple

La app **ya se inicia sola** al levantar el contenedor. Abrí en tu navegador:

```
http://localhost:3000
```

Vas a ver "Hola desde ia-lab - ISY1102".

Si la detuviste o querés relanzarla a mano (ya estás dentro de la máquina):

```bash
cd /workspace && node app.js
```

---

## 5. Usar opencode dentro de la máquina

Parado en `/workspace`:

```bash
opencode
```

opencode detecta las skills `addyosmani-*` (por ejemplo
`addyosmani-code-review-and-quality`, `addyosmani-test-driven-development`,
`addyosmani-security-and-hardening`). Podés pedirle, por ejemplo:

> "Aplícale la skill code-review-and-quality a app.js"

---

## 6. Estructura

```
ia-lab/
├── Dockerfile            # Ubuntu 24.04 + opencode + agent-skills + Node
├── docker-compose.yml    # levanta la maquina y publica el puerto 3000
├── entrypoint.sh         # cablea las skills en opencode al iniciar
├── README.md
└── workspace/            # compartido con el contenedor (/workspace)
    └── app.js            # app simple: node app.js -> http://localhost:3000
```

## Notas

- La imagen se corre como **root** dentro del contenedor para simplificar la
  experiencia en Windows; los archivos de `workspace/` se comparten con tu
  equipo.
- Si no usás el `workspace/` local, podés crear archivos con `touch`,
  `vim`/`nano`, o directamente con `opencode`.
