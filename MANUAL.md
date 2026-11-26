# NEWSTYLETIZADOR — Manual de uso

**Pitos Locos · Newstyle · Makina**

Newstyletizador es un sintetizador VST3 con dos apartados:

1. **PITIDOS** – los leads agudos del newstyle: sierra/cuadrada, unison tipo hoover, glide, filtro con resonancia, sirena (vibrato), distorsión, delay y reverb.
2. **KICKS** – el bombo: golpe (punch) redondo, cola de subgrave que "rebota", distorsión controlada y filtro final.

Cada apartado tiene **8 presets** y su propia pantalla de mandos. Se cambia de apartado con los dos botones grandes a los lados del logo.

---

## 1. Instalación

El archivo `.vst3` hay que **compilarlo una vez**. Tienes dos caminos; elige el que te resulte más cómodo.

### Opción A — Sin instalar nada (GitHub, gratis)

1. Crea una cuenta gratuita en <https://github.com>.
2. Crea un repositorio nuevo (privado si quieres) y sube **todo el contenido de esta carpeta** (incluida la carpeta oculta `.github`).
3. Ve a la pestaña **Actions** → **Build Windows** → **Run workflow**.
4. Espera unos 10-15 minutos. Cuando termine, entra en esa ejecución y descarga el archivo **Newstyletizador-VST3-Windows** (en la parte de abajo, "Artifacts").
5. Descomprímelo: dentro hay `Newstyletizador.vst3`. Sigue en el paso 2 de la sección "Cargarlo en FL Studio".

### Opción B — Compilar en tu PC con Windows

Instala (una sola vez):

- **Visual Studio 2022 Community** (gratis). En el instalador marca **"Desarrollo para el escritorio con C++"**.
- **CMake** → <https://cmake.org/download/> (marca "Add CMake to PATH").
- **Git** → <https://git-scm.com/download/win>.

Después, haz **doble clic en `build_windows.bat`**. La primera vez descarga JUCE y tarda varios minutos. Al terminar verás la ruta del plugin:

```
build\Newstyletizador_artefacts\Release\VST3\Newstyletizador.vst3
```

### Mac

```
cmake -B build -G Xcode
cmake --build build --config Release
```

Copia el `.vst3` a `~/Library/Audio/Plug-Ins/VST3/`.

---

## 2. Cargarlo en FL Studio

1. Copia **`Newstyletizador.vst3`** (es una carpeta; cópiala entera) a
   `C:\Program Files\Common Files\VST3\`
   (Windows te pedirá permisos de administrador: acepta).
2. Abre FL Studio → **Options → Manage plugins** → pulsa **Find installed plugins** (o "Start scan").
3. Verás **Newstyletizador** en la lista. Márcalo con la estrellita para tenerlo en favoritos.
4. En el Channel Rack pulsa **+** → **Newstyletizador** (aparece entre los instrumentos/generadores).
5. Abre el **Piano Roll** de ese canal y escribe notas. Ya suena.

> **Importante:** un canal solo puede estar en un apartado a la vez. Para tener **pitidos y bombo a la vez**, crea **dos canales** con Newstyletizador: uno en PITIDOS y otro en KICKS.

---

## 3. Primeros pasos (2 minutos)

**Para hacer un pitido**

1. Pulsa el botón grande **PITIDOS**.
2. Elige un preset en el desplegable (o usa las flechas `<` `>`).
3. Mantén pulsado **PROBAR** para oírlo sin necesitar MIDI.
4. En el Piano Roll, escribe notas **agudas** (de C5 hacia arriba suelen quedar bien).
5. Retoca los mandos hasta que te guste.

**Para hacer un bombo**

1. Pulsa el botón grande **KICKS**.
2. Elige un preset, por ejemplo *Newstyle Clásico*.
3. Pulsa **PROBAR** o escribe notas en el Piano Roll. **Cualquier nota dispara el bombo.**
4. Pon el tempo de FL Studio a **150 BPM** y escribe un golpe en cada negra (4x4).
5. Mira el dibujo de la forma de onda: se actualiza mientras giras los mandos.

**Consejos de uso**

- **Doble clic** en un mando lo devuelve a su valor por defecto.
- **Clic en el número** de debajo de un mando para escribir un valor exacto (por ejemplo `48` o `9 k`).
- Todos los mandos se pueden **automatizar** en FL Studio (clic derecho en el mando → *Create automation clip*).
- Tus ajustes se guardan con el proyecto.
- Los 16 presets también aparecen en el selector de presets propio de FL Studio.

---

## 4. Apartado 1 — PITIDOS

El pitido es **monofónico** (una nota a la vez), como un lead de verdad.

### Panel PITIDO (el sonido base)

| Mando | Qué hace |
|---|---|
| **Onda** | *Sierra*: brillante y agresiva (la típica). *Cuadrada*: más hueca y "de sirena de juguete". |
| **Voces** | Cuántas ondas se apilan (1 a 7). Más voces = más ancho y más "hoover". |
| **Desafine** | Cuánto se separan en tono esas voces. Poco = limpio. Mucho = rave/hoover. |
| **Ancho** | Cuánto se reparten las voces entre izquierda y derecha. |
| **Glide** | Tiempo que tarda el tono en "resbalar" de una nota a otra (0 a 500 ms). Para que se note, **solapa las notas** en el Piano Roll (que una empiece antes de que acabe la anterior). |

### Panel FILTRO

| Mando | Qué hace |
|---|---|
| **Corte** | Frecuencia del filtro: bajo = apagado y oscuro; alto = abierto y chillón. |
| **Resonancia** | Pico de resonancia. Alto = sonido ácido y silbante. |
| **Env. Filtro** | Cuánto se abre (positivo) o se cierra (negativo) el filtro al empezar cada nota. Es lo que da el "wow" ácido. |
| **Decay Filtro** | Lo rápido que vuelve el filtro a su sitio tras ese golpe. |

### Panel AMPLITUD (el volumen de cada nota)

| Mando | Qué hace |
|---|---|
| **Ataque** | Lo que tarda en subir el volumen al empezar la nota. |
| **Decay** | Lo que tarda en bajar hasta el nivel de Sustain. |
| **Sustain** | Nivel que mantiene mientras sostienes la tecla. A 0 % es un *stab* corto. |
| **Release** | Lo que tarda en apagarse cuando sueltas la tecla. |

### Panel SIRENA

| Mando | Qué hace |
|---|---|
| **Velocidad** | Rapidez del vibrato (0,1 a 12 Hz). |
| **Profundidad** | Cuánto sube y baja el tono (hasta 3 semitonos). Es el efecto "sirena/lamento". |

### Panel EFECTOS

| Mando | Qué hace |
|---|---|
| **Distorsión** | Saturación. Añade mordiente y suciedad. |
| **Delay** | Cantidad de eco (rebota entre izquierda y derecha). |
| **Tiempo** | Distancia entre ecos (50 a 800 ms). A 150 BPM, 400 ms ≈ una negra. |
| **Reverb** | Cantidad de reverberación. |

### Presets de PITIDOS

| Preset | Para qué sirve |
|---|---|
| **Sirena Clásica** | Sierra con glide largo y vibrato marcado: la sirena de toda la vida. |
| **Hoover Rave** | 7 voces muy desafinadas con distorsión: el sonido hoover de la makina. |
| **Pitido Fiestero** | Cuadrada brillante, muy abierta, con delay: melodías pegadizas. |
| **Ácido Pistero** | Una sola voz, filtro cerrado y muy resonante: riffs ácidos repetitivos. |
| **Lamento Épico** | Sierra ancha, ataque suave y mucha reverb: melodías emotivas. |
| **Stab Oscuro** | Golpes cortos y oscuros para crear tensión antes del subidón. |
| **Chillón Agudo** | Muy agudo y brillante, con vibrato rápido. |
| **Glide Loco** | Glide larguísimo: las notas se arrastran unas a otras. |

---

## 5. Apartado 2 — KICKS

El bombo se construye con tres capas: un **golpe** que baja de tono muy rápido, una **cola de subgrave** que dura más y un pequeño **click** inicial.

### Panel GOLPE

| Mando | Qué hace |
|---|---|
| **Punch** | Cantidad de "click" al inicio. Más punch = golpe más seco y marcado. |
| **Barrido** | Frecuencia desde la que arranca el golpe antes de bajar al subgrave (80 a 1200 Hz). Más alto = más agresivo. |
| **Tiempo** | Lo que tarda en bajar de ese tono al grave (4 a 120 ms). Corto = seco; largo = redondo. |

### Panel COLA / SUBGRAVE

| Mando | Qué hace |
|---|---|
| **Tono Sub** | Nota del subgrave (30 a 80 Hz). Afínalo a la tonalidad de tu tema: 41 Hz = Mi, 43,7 = Fa, 49 = Sol, 55 = La. |
| **Duración** | Largo del bombo entero (80 a 800 ms). |
| **Cola** | Cuánto subgrave limpio se añade. Es el "cuerpo" que hace vibrar el pecho. |
| **Rebote** | Cambio de tono dentro de la cola, en semitonos. Positivo = la cola sube (efecto elástico/jumpstyle). Negativo = baja. 0 = tono fijo. |

### Panel SUCIEDAD

| Mando | Qué hace |
|---|---|
| **Distorsión** | Saturación del golpe (la cola de subgrave queda limpia). Poca = bombo redondo; mucha = early hardstyle. |
| **Tono** | Filtro final. Bajo = bombo apagado y gordo; alto = más brillo y chasquido. |

### Presets de KICKS

| Preset | Para qué sirve |
|---|---|
| **Newstyle Clásico** | El punto de partida: golpe redondo, cola potente, distorsión justa. |
| **Jumpstyle Rebote** | Cola larga con mucho rebote de tono. Muy elástico. |
| **Early Hardstyle** | Barrido alto y bastante distorsión: más agresivo. |
| **Punch Redondo** | Corto, suave y con cuerpo en graves-medios. |
| **Subgrave Largo** | Cola larguísima y limpia. Deja espacio para respirar entre golpes. |
| **Kick Sucio** | Mucha distorsión y punch. |
| **Seco Pistero** | Corto y seco, para ritmos muy rápidos. |
| **Bombo Masía** | Equilibrado con distorsión media y rebote moderado, para pista. |

---

## 6. Trucos para el sonido newstyle

- **Tempo:** 145 a 155 BPM.
- **Bombo + bajo:** deja respirar el subgrave entre golpe y golpe. Si el bajo y el bombo chocan, baja la **Duración** o la **Cola** del bombo, o aplica sidechain al bajo con el bombo.
- **Pitidos anchos:** sube **Voces** y **Desafine**, pero baja un poco **Corte** si se vuelven demasiado chillones.
- **Pitidos hipnóticos:** **Voces** a 1, **Sustain** bajo, **Resonancia** alta, y mueve **Corte** con una automatización.
- **Subidón:** automatiza **Corte** hacia arriba y **Reverb** hacia arriba en los últimos compases antes del drop.
- **Glide:** escribe las notas del pitido **solapadas** para que se arrastren; si van separadas, cada nota arranca de nuevo.
- **Volumen:** si satura el master, baja **VOLUMEN** (abajo a la derecha).

---

## 7. Problemas frecuentes

| Problema | Solución |
|---|---|
| FL Studio no encuentra el plugin | Comprueba que `Newstyletizador.vst3` está en `C:\Program Files\Common Files\VST3\` y repite *Find installed plugins*. |
| No suena nada | Mira que el canal esté en el apartado que quieres (PITIDOS/KICKS), que haya notas en el Piano Roll y que **VOLUMEN** no esté al mínimo. |
| El pitido solo suena una nota | Es monofónico a propósito. Para acordes, usa varios canales. |
| El bombo no cambia con la nota | Es normal: en KICKS cualquier nota dispara el mismo bombo. El tono se cambia con **Tono Sub**. |
| Falla la compilación | Asegúrate de tener "Desarrollo para el escritorio con C++" instalado en Visual Studio y conexión a Internet (la primera vez descarga JUCE). |

---

## 8. Notas técnicas y licencia

- Formato **VST3** (y aplicación independiente para pruebas), estéreo, 64 bits.
- Hecho con **JUCE 8**. JUCE tiene licencia propia (gratuita para uso personal bajo sus condiciones; revisa <https://juce.com/legal/juce-8-licence/> si quieres distribuir o vender el plugin).
- El código fuente está en la carpeta `Source/`: `Dsp.h` (motor de sonido), `Presets.h` (los 16 presets), `PluginProcessor.*` (parámetros y MIDI) y `PluginEditor.*` (interfaz). Si quieres crear tus propios presets, copia uno de `Presets.h` y cambia los valores.
