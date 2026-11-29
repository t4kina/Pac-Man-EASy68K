# Pac-Man EASy68K

Versión de Pac-Man escrita en ensamblador del Motorola 68000 para el simulador [EASy68K](http://www.easy68k.com/). Proyecto de la asignatura de la UIB.

**Autores:** [Marc Navarro Amengual](https://github.com/t4kina) y [Pau Monserrat Llabrés](https://github.com/MONSELLA)

<p align="center">
  <img src="img/gameplay.png" alt="Partida en curso" width="600">
</p>

## Capturas

| Pantalla de inicio | Instrucciones |
|:---:|:---:|
| <img src="img/intro.png" alt="Pantalla de inicio" width="380"> | <img src="img/instrucciones.png" alt="Instrucciones" width="380"> |

## Requisitos

- Windows (o Wine en Linux/macOS).
- [EASy68K](http://www.easy68k.com/), que incluye el editor/ensamblador (`Edit68K`) y el simulador (`Sim68K`).

## Cómo ejecutarlo

1. Clona o descarga el repositorio:
   ```
   git clone https://github.com/t4kina/Pac-Man-EASy68K.git
   ```
2. Abre `MAIN.X68` con **Edit68K**.
3. Ensambla el programa con **Project → Assemble Source** (o `F9`).
   Se generan `MAIN.L68` y `MAIN.S68` en la misma carpeta.
4. En la ventana que aparece tras ensamblar, pulsa **Execute** para abrirlo en **Sim68K**.
5. **Antes de ejecutar**, activa las excepciones en Sim68K (ver abajo).
6. Pulsa **Run** (`F9`) y, en la ventana *Sim68K I/O*, pulsa **ESPACIO** para empezar.

> Ejecuta siempre desde la carpeta del proyecto: los sonidos se cargan con rutas relativas (`SND/*.wav`) y los `INCLUDE` también son relativos a `MAIN.X68`.

## ⚠️ Ajuste obligatorio: Enable Exceptions

El juego instala sus propias rutinas de **TRAP** (`TRAP #0`, `#1` y `#2` para pantalla, teclado y sonido) y una **interrupción temporizada** para sincronizar los frames. Por defecto Sim68K no deja que el programa gestione excepciones, así que el juego **peta al llegar al primer TRAP propio**.

Para arreglarlo, en **Sim68K**:

**Options → Enable Exceptions** ✅ (que quede marcado)

Hazlo antes de pulsar *Run*. Si el programa ya se ha parado, actívalo, pulsa **Reload** (`Ctrl+F3`) y vuelve a ejecutar.

## Controles

| Tecla | Acción |
|---|---|
| `↑` | Mover arriba |
| `↓` | Mover abajo |
| `←` | Mover izquierda |
| `→` | Mover derecha |
| `ESPACIO` | Empezar / continuar |

Come todos los puntos sin que te pillen los fantasmas. Tienes 3 vidas.

## Estructura del proyecto

| Fichero | Contenido |
|---|---|
| `MAIN.X68` | Punto de entrada y bucle principal (update → sync → plot) |
| `SYSTEM.X68`, `SYSCONST.X68`, `SYSVARS.X68` | Inicialización del sistema: pantalla, teclado, sonido, TRAPs e interrupciones |
| `STATES.X68` | Máquina de estados (intro, instrucciones, juego, victoria, game over) |
| `GAME.X68` | Lógica de la partida |
| `PACMAN.X68` | Movimiento y dibujo de Pac-Man |
| `GHOST.X68` | Movimiento y dibujo de los fantasmas |
| `MAP.X68` | Laberinto |
| `SCORE.X68` | Puntuación y vidas |
| `FRCOUNT.X68` | Contador de frames |
| `INTRO.X68`, `INSTRUCTIONS.X68`, `WIN.X68`, `GOVER.X68` | Pantallas del juego |
| `CONST.X68`, `VARS.X68` | Constantes y variables del juego |
| `LIB/` | Librerías de apoyo (memoria dinámica, utilidades, gráficos) |
| `SND/` | Efectos de sonido `.wav` |
