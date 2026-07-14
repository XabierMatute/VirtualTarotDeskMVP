# VTD MVP — Baraja de Tarot Digital

Prototipo funcional de una baraja de tarot digital hecha en Godot 4. Sin lógica de lectura predefinida: es una mesa libre donde barajar, repartir y voltear cartas a mano, pensada para acompañar tiradas espontáneas en vez de imponer una estructura fija (cruz celta, pasado/presente/futuro, etc.).

## Estado

MVP cerrado y funcional. Probado en escritorio (Linux) y en navegador móvil.

## Qué hace

- Baraja las 22 cartas del Arcano Mayor al iniciar.
- Reparte las cartas en abanico en la mesa, con espaciado que se adapta al ancho de la ventana para que no se salgan de pantalla.
- **Arrastrar**: cada carta se puede mover libremente con el ratón/dedo. La carta arrastrada pasa siempre al frente.
- **Voltear**: doble clic / doble tap sobre una carta para girarla entre reverso y anverso, con una animación de flip con easing asimétrico (cierre rápido, apertura lenta) y una leve rotación.
- **Reset**: botón que recarga la escena y vuelve a barajar desde cero.

## Qué NO hace (a propósito)

No hay tiradas predefinidas, ni significados de cartas, ni estados de "lectura completada". Es intencional: el objetivo de este MVP es la mecánica de manipulación de cartas, no una app de interpretación de tarot. La libertad de posición en la mesa es parte del diseño.

## Controles

| Acción | Ratón / Escritorio | Táctil / Móvil |
|---|---|---|
| Mover carta | Clic y arrastrar | Tocar y arrastrar |
| Voltear carta | Doble clic | Doble tap |
| Reiniciar mesa | Botón "Reset" | Botón "Reset" |

## Stack técnico

- **Motor**: Godot 4.6
- **Lenguaje**: GDScript
- **Renderer**: GL Compatibility (necesario para que el build web/WASM funcione bien en navegador, incluido móvil)

## Estructura del proyecto

```
vtd-mvp/
├── desk.gd / desk.tscn    # Orquestador: baraja, instancia y reparte las cartas en la mesa
├── card.gd / card.tscn    # Comportamiento de una carta individual: drag, flip, doble clic/tap
├── tarot_free/monochrome/ # Texturas de las 22 cartas del Arcano Mayor + reverso
├── Linux/                 # Build exportado para Linux (ejecutable standalone)
└── web/                   # Build exportado para navegador (WASM)
```

## Cómo ejecutarlo

**Linux**: ejecutar `Linux/VTD_MVP.x86_64` directamente.

**Web**: servir la carpeta `web/` con cualquier servidor HTTP estático y abrir `index.html` (no funciona abriendo el archivo directamente por `file://`, necesita servidor por las políticas de carga de WASM del navegador).

**Editor**: abrir la carpeta `vtd-mvp/` como proyecto en Godot 4.6+.

## Roadmap (próxima fase)

El siguiente paso es explorar lo que una baraja *digital* aporta frente a una física, empezando por la **mezcla de barajas**: poder combinar distintos mazos de cartas en una misma tirada. Esto implica repensar `desk.gd` para que `tarot_textures` deje de ser un array fijo precargado de una sola carpeta y pase a soportar múltiples orígenes de cartas seleccionables antes de barajar.

## Notas de desarrollo

Este build corresponde al MVP inicial, congelado como punto de referencia estable antes de abordar la refactorización de mezcla de barajas.