# workspace/ — carpeta compartida con Docker (visible desde Windows)

Esta carpeta está **montada** dentro del contenedor `ia-lab` en `/workspace`.

## Regla
- Todo lo que **crees aquí en Windows** aparece dentro de la máquina Docker en `/workspace`.
- Todo lo que el contenedor escriba en `/workspace` (opencode, proyectos, código) **aparece aquí**, visible desde Windows.

```text
Tu Windows                        Contenedor ia-lab
salida/ia-lab/workspace/  <──bind──>  /workspace
```

## Cómo construir tu proyecto
Dentro de la máquina (o simplemente creando archivos en esta carpeta desde Windows):

```bash
docker compose exec ia-lab bash        # entrar
cd /workspace && mkdir mi-proyecto     # creas un proyecto
opencode                               # el agente trabaja en /workspace
```

Los archivos que genere `opencode` quedarán en `workspace/mi-proyecto/` y los
verás desde Windows.

## Nota de permisos (Windows)
Los archivos que crea el contenedor (como root) pueden aparecer con dueño
`root`. Si desde Windows no puedes editarlos:
- Edítalos desde adentro del contenedor (`vim`/`code`/`opencode`), o
- Abre la terminal de Docker/PowerShell como administrador, o
- Los archivos también se pueden regenerar desde el contenedor.
