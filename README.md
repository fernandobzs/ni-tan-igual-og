# Ni tan igual

> El dibujo nunca queda igual al del artista.

**Ni tan igual** es una experiencia interactiva para el espacio público. Dos personas que no se conocen se paran frente a un módulo de dos pantallas, memorizan durante 5 segundos la obra de un artista chileno emergente y la dibujan juntas en el aire, solo con gestos de la mano. Al final, cada una se lleva un sticker con la obra que hicieron en conjunto, la obra original y el Instagram del artista.

Proyecto del taller de [nombre del taller], [universidad], 2026.
Equipo: [nombres].

![Escena del proyecto en la calle](imagenes/08_escena_calle.jpg)

---

## Índice
1. [Fundamentación](#fundamentación)
2. [Referentes](#referentes)
3. [Cómo se juega](#cómo-se-juega)
4. [Tecnología](#tecnología)
5. [Bitácora](#bitácora)
6. [Cómo probarlo](#cómo-probarlo)
7. [Alcances](#alcances)
8. [Referencias](#referencias)

---

## Fundamentación

**Lo central del proyecto es unir a las personas.** En el Paseo Ahumada miles de personas pasan cada día rápido, sin detenerse ni mirarse. Ni tan igual interrumpe ese trayecto con una pausa breve en la que dos desconocidos tienen que colaborar. La obra no se puede dibujar bien solo: hay que mirarse, ponerse de acuerdo y conversar.

**Por qué en la calle.** El encuentro tiene que pasar donde ya está la gente, no en una galería a la que hay que ir.

**Por qué artistas nacionales.** Para colaborar, dos personas necesitan algo en común sobre qué trabajar: la obra de un artista chileno emergente. El Ministerio de las Culturas identificó la falta de plataformas de difusión e inserción del sector emergente (CNCA, 2012). Ni tan igual pone esas obras en el trayecto de miles de personas.

**Por qué stickers.** El sticker es un formato propio del arte urbano (Flores Guevara et al., 2026). Lo que cada participante se lleva se pega en otro lugar: la obra sale del módulo y vuelve a circular por la ciudad.

![Mapa conceptual](imagenes/07_mapa_conceptual.jpg)

---

## Referentes

| Referente | Qué rescatamos |
|---|---|
| **Small World Machines**, Coca-Cola, 2013 | Conectar a desconocidos a través de pantallas enfrentadas |
| **Puppet Parade**, Design I/O, 2011 | El cuerpo como control, y que el gesto atraiga a quienes miran |
| **Body Sketches**, Zach Lieberman, 2022 | Dibujar con el movimiento y la línea simple como lenguaje |
| **Pegados**, proyecto universitario, 2026 | El sticker como objeto que se queda en la ciudad |
| **Máquina expendedora** | Escala, forma y la lógica de entrada y salida: interactúas y te llevas algo físico |

---

## Cómo se juega

1. **Prueba de gestos.** Cada persona aprende los tres gestos en su pantalla:
   - 👌 **Pinza:** dibuja.
   - ✋ **Mano abierta:** mueve el cursor sin dibujar.
   - 👍 **Pulgar arriba:** terminamos.
2. **Memoricen la obra.** Aparece la obra de un artista durante 5 segundos y luego desaparece.
3. **Dibújenla juntos.** Las dos personas dibujan sobre el mismo lienzo, cada una desde su lado del módulo. El marco azul se va llenando como un reloj.
4. **Ni tan igual.** Aparece su versión al lado de la original.
5. **Tu sticker.** Se imprime un sticker para cada uno. El código QR del sticker lleva a la **galería** (`galeria.html`), donde aparece tu versión junto a todas las demás versiones y artistas. Desde ahí se descarga el dibujo como sticker para Instagram.

### Galería
`galeria.html` es una fila isométrica inspirada en el proyecto *every : second*. Al entrar muestra solo las **obras originales** de los artistas. Al tocar una obra, o un artista en la lista de la derecha, se abre su **perfil** (obra original, nombre e Instagram) y la fila muestra todas las versiones que el público hizo de esa obra. Al abrir una versión aparece junto a la original.

**QR del sticker:** en el panel del juego (tecla **D**), en "Dirección a la que lleva el QR", se escribe `https://USUARIO.github.io/ni-tan-igual/galeria.html#v-{n}`. El juego reemplaza `{n}` por el número de la partida. Al final de cada partida se descargan `ni_tan_igual_N_su_version.png`; al subir ese archivo a la galería, la versión queda con el número N y el QR de ese sticker la abre directamente. Si la versión todavía no está subida, el QR abre la galería completa.

**Panel de edición:** se abre con la tecla **D**, igual que en el juego, o con `galeria.html#editar`. Desde ahí se agregan artistas, se cambian nombres, Instagram e imágenes, se suben versiones (los PNG que descarga el juego) con su hora y los nombres de quienes jugaron, y se pueden ocultar las versiones de ejemplo. Los cambios se guardan en el navegador; para publicarlos se usa **Descargar página con los cambios** y se sube el nuevo `galeria.html` a GitHub.

![Pantallas del juego](imagenes/03_pantallas_ni_tan_igual.jpg)

---

## Tecnología

| Parte | Qué usamos |
|---|---|
| Detección de manos | [MediaPipe Gesture Recognizer](https://ai.google.dev/edge/mediapipe/solutions/vision/gesture_recognizer) (Google), en el navegador |
| Trazo | Canvas 2D con filtro One Euro para suavizar el movimiento |
| Pinza precisa | Distancia entre pulgar e índice medida en centímetros, con histéresis: el trazo se corta apenas se suelta la pinza |
| Dos pantallas | Un computador abre el juego dos veces (`?lado=A` y `?lado=B`) y las ventanas se sincronizan entre sí |
| Cámaras | Cámara del notebook + iPhone como cámara web (Camo) |
| Impresión | XPrinter XP-420B, térmica, etiquetas adhesivas de 100 mm |
| Todo el juego | Un solo archivo HTML (`index.html`), sin instalación |
| Galería | `galeria.html`, página web estática con las versiones de cada partida |

---

## Bitácora

> Las fechas son aproximadas. Ajústenlas a su registro.

### Semana 1 · Máquina de memoria y dibujo (≈ 18–22 nov)
- **Idea inicial:** una máquina en la calle que muestra una obra, la oculta y te pide dibujarla de memoria con las manos.
- **Primer prototipo:** MediaPipe en el navegador. Para dibujar había que cerrar el puño.
- **Postal:** el resultado era una postal con la obra hecha y la original.

![Primera versión](imagenes/01_maquina_de_memoria.jpg)

### Semana 2 · El Copión (≈ 23–27 nov)
- **Nombre:** se buscaron nombres más cortos y entretenidos; se probó "El Copión".
- **Gesto:** se cambió el puño cerrado por una **pinza**, como si se tomara un lápiz.
- **Dos modos de juego:**
  - **Mitades:** cada persona dibuja la mitad de la obra.
  - **Compartido:** las dos dibujan sobre el mismo lienzo.
- **Revisión:** en la revisión gustó más el modo **compartido**, porque obliga a coordinarse.
- **Herramientas:** se probó un balde de pintura para rellenar.
- **Correcciones:** se veía "muy IA", la palma abierta era difícil de ejecutar para dejar de dibujar y había demasiado texto en gris.

### Replanteamiento · Ni tan igual (≈ 28–30 nov)
- **Reinicio:** sentimos que el proyecto se había desviado de lo conversado y lo reiniciamos a partir de nuestras láminas.
- **Nuevo nombre: Ni tan igual.** Habla de que el dibujo nunca queda igual al original.
- **Dibujo preciso:** la pinza se mide en centímetros y el trazo se corta inmediatamente al soltar.
- **Estética:** se exploraron papel de cuaderno y papel lustre. Quedó **papel lustre** sobre fondo blanco: marco azul para el lienzo (funciona como reloj), rojo para la obra original y verde para el QR. El cuaderno se descartó porque se infantilizaba.
- **Texto:** se sacaron los textos chicos de instrucciones. Solo quedan títulos grandes.
- **Portada:** se agregó una portada para atraer a la gente.

![Estéticas exploradas](imagenes/02_esteticas_exploradas.jpg)
![Portada](imagenes/04_portada.jpg)

### Presentación y correcciones (30 nov)
- **Presentación:** se mostró la presentación con el módulo, el funcionamiento y el Fondart.
- **Correcciones recibidas:**
  - Profundizar la **fundamentación**: por qué en la calle, por qué dos personas, por qué artistas nacionales.
  - Juntar los **referentes** en una lámina y explicar qué se rescata de cada uno.
  - Abrir una **convocatoria** para artistas.
  - Mostrar el **sticker** tal como saldrá impreso.
  - Incluir los **stickers pegados en la calle** en los alcances.
- **Impresora:** se eligió una impresora térmica de etiquetas de 100 mm (XPrinter 420B). Imprime solo en negro, así que el sticker se adapta a esa limitación.

### Prueba con cámaras (3 dic)
- **Montaje:** primera prueba con dos pantallas en un mismo computador. La cámara del notebook cubre un lado y un iPhone conectado con Camo cubre el otro.
- **Aprendizajes:**
  - Cada lado necesita su propia cámara.
  - Las ventanas no se pueden minimizar.
  - La luz tiene que venir de frente.

### Galería web (3 dic)
- **Idea:** el QR del sticker lleva a una galería con todas las versiones y todos los artistas, no solo al Instagram del artista que te tocó.
- **Referente:** *every : second*, por la fila de imágenes en el tiempo.
- **Prototipo:** se construyó con versiones de ejemplo. En los alcances queda guardar cada partida en una base de datos.

### Pulido del juego (3 dic)
- **Pinza más fácil:** se detecta con una distancia más amplia y también por proporción de la mano, no solo en centímetros.
- **Trazo continuo:** si la cámara pierde la mano por un instante, el trazo no se corta.
- **Detección más rápida:** el detector toma la mano antes y se usa una zona más chica de la cámara, así que hay que mover menos el brazo.
- **Cursor:** se va cerrando a medida que se juntan los dedos, para que se sienta cuándo va a empezar a dibujar.
- **Paleta de colores bajo el lienzo:** negro, los colores de la obra y los del proyecto. Se elige haciendo pinza sobre un color o dejando la mano abierta encima un momento. Si alguien usa colores, la obra final los conserva.

### Impresión real y sticker digital (7 dic)
- **Impresora:** se consiguió una Zebra ZD230, térmica, que imprime solo en negro. El sticker impreso se rediseñó en blanco y negro: obra conjunta en trazo negro a la izquierda y obra original tramada con puntitos a la derecha, con el @ del artista.
- **Sale solo:** el lado A imprime un sticker al aparecer "Tu sticker". `abrir_ni_tan_igual.bat` abre Chrome en modo de impresión sin ventana.
- **Calibración del sticker** en el panel: vista previa, oscuridad, grosor del dibujo, de las líneas y de las letras.

### Ajustes de la presentación (8 dic)
- **El dibujo viaja dentro del QR:** el juego achica el dibujo, lo deja en pocos colores, lo comprime y lo pone en la dirección (`sticker.html#d=…`). Al escanearlo se abre el sticker digital de esa pareja, sin servidor.
- **Sticker digital:** PNG troquelado con "Obra en conjunto" y "Obra original", listo para la historia de Instagram. `sticker.html` está publicado en GitHub Pages; las obras originales salen de `obras.json`, que se exporta desde el panel del juego.
- **La galería web se reemplazó** por el sticker digital, que se entiende mejor.
- **Diagrama de funcionamiento** (entrada, procesamiento, salida) para explicar la parte técnica.

### Pruebas con público (9 dic)
- **Portada:** pide mostrar la mano y dibuja los 21 puntos de MediaPipe encima, para que se note que la cámara te está leyendo.
- **Tutorial más claro:** etiqueta "Tutorial · primero practica, esto no cuenta" y un paso nuevo para elegir color o goma.
- **La goma pasó a la paleta:** el puño se leía mal, así que la goma es un círculo más de la paleta y se borra con la misma pinza.
- **Terminaba antes de tiempo:** el pulgar arriba ahora se sostiene 2,5 s y hay 60 s para dibujar. Ambos se ajustan en el panel.
- **Obras sin repetir:** se recorren todas antes de repetir una.

---

## Cómo probarlo

1. Descarga `index.html` y ábrelo en **Google Chrome**. En el módulo se abre con `abrir_ni_tan_igual.bat` (Windows), que abre los dos lados e imprime sin preguntar. Necesita internet, porque el modelo de manos se descarga al abrir el juego.
2. Para el módulo de dos pantallas:
   - Abre el archivo dos veces, una con `?lado=A` al final de la dirección y otra con `?lado=B`.
   - Pon cada ventana en una pantalla distinta.
3. Atajos de teclado:

| Tecla | Acción |
|---|---|
| **F** | Pantalla completa |
| **D** | Panel de ajustes (cámara, artistas) |
| **S** | Modo simulación con el mouse |
| **M** | Cambiar entre modo compartido y mitades |
| **R** | Reiniciar la partida |

---

## Alcances

Si el proyecto tuviera financiamiento (Fondart Regional 2027, línea de Creación Artística):

- **Módulo:** dos caras en madera terciada con paneles de papel lustre impresos en vinilo, resistente a la lluvia.
- **Pantallas:** de 55" con cámaras de profundidad.
- **Huellas en el piso** para indicar dónde pararse, sin instrucciones.
- **Impresora de stickers** integrada al módulo.
- **Convocatoria abierta:** artistas emergentes chilenos postulan con sus dibujos en un formulario. Se seleccionan por estética y claridad del trazo, y reciben un honorario.
- **Stickers en la ciudad:** los stickers se pegan en postes y locales y extienden la obra por la ciudad.
- **Proyección nocturna** en una fachada con la galería de todas las versiones del día.

![Alcances](imagenes/09_alcances.jpg)

---

## Artistas participantes

- [@pasate1rollo](https://instagram.com/pasate1rollo)
- [@joseyjose.cafe](https://instagram.com/joseyjose.cafe)
- [@tramo.93](https://instagram.com/tramo.93)

---

## Referencias

- Consejo Nacional de la Cultura y las Artes. (2012). *Showroom | Artistas emergentes*. CNCA. https://www.cultura.gob.cl/publicaciones/showroom-artistas-emergentes/
- Ministerio de las Culturas, las Artes y el Patrimonio. (2025). *Política Nacional de Artes de la Visualidad 2025-2030*. https://www.cultura.gob.cl/estrategias/wp-content/uploads/sites/82/2025/11/politica-artes-visualidad-2025-2030.pdf
- Flores Guevara et al. (2026). Arte urbano: El sticker art como elemento de apropiación. *Cuadernos del Centro de Estudios en Diseño y Comunicación*, (319), 173-190. Universidad de Palermo.
