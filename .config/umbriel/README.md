# Migracion modular de Niri a Umbriel — portatil

La configuracion se divide por responsabilidad para facilitar su mantenimiento:

- `config.toml`: archivo principal, incluye los demas y contiene ajustes generales, entorno, layout y overview.
- `outputs.toml`: pantalla interna y salidas HDMI.
- `input.toml`: teclado, touchpad y cursor.
- `appearance.toml`: esquinas, sombras y colores.
- `keybinds.toml`: atajos y llamadas a Noctalia para capturas.
- `rules.toml`: reglas de ventanas.

## Instalacion

Haz una copia de tu configuracion actual antes de sustituirla:

```bash
cp -a ~/.config/umbriel ~/.config/umbriel.backup.$(date +%F-%H%M%S)
```

Descomprime el contenido de `umbriel/` en `~/.config/umbriel/`, conservando los seis TOML en esa carpeta.

Valida antes de iniciar una sesion con Umbriel:

```bash
umbriel config validate
```

No desinstales Niri hasta que hayas iniciado y probado Umbriel correctamente.

## Notas

- Las posiciones de los monitores HDMI no se fuerzan porque los ficheros activos de Niri no definian posiciones explicitas.
- `Print` delega la seleccion de region en `noctalia msg screenshot-region`, que el usuario ha comprobado que funciona.
- Los atajos de captura de pantalla completa y ventana se conservan como llamadas a Noctalia, pero deben comprobarse en la version instalada de Noctalia antes de depender de ellos.
- Se conserva el atajo de cambio de distribucion `grp:rctrl_rshift_toggle`.
- El archivo `niri/animations.kdl` no estaba incluido desde el `config.kdl` activo, por lo que no se ha tratado como parte de la configuracion activa.
- El script `cloud-flight_amd64` del ZIP original no se instala ni se ejecuta automaticamente; es un binario auxiliar y no corresponde a una opcion directa de configuracion del compositor.

## Estructura

```text
~/.config/umbriel/
├── config.toml
├── outputs.toml
├── input.toml
├── appearance.toml
├── keybinds.toml
└── rules.toml
```
