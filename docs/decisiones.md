# Decisiones de diseño - Urdino Robot

## Última actualización
30 de diciembre de 2026

## Enfoque general

Urdino combina dos modos de funcionamiento:

1. **Modo Compañero** (inspirado en LOVOT): robot emocional, blando, con ojos expresivos y respuesta al tacto.
2. **Modo Vigilancia** (inspirado en Enabot Ebo Air 2): capacidad de hacer rondas por casa y transmitir vídeo en directo cuando el dueño no está.

## Decisiones mecánicas importantes

### Cuerpo
- Forma redonda y compacta (~37 cm de alto, ~30 cm de diámetro).
- Estructura interna rígida impresa en 3D + cubierta de felpa desmontable.
- 6 anillos estructurales de diámetro decreciente + 4 columnas verticales de refuerzo.

### Cámara
- Ubicada en la **cuerna** superior.
- Diseño **modular**: se puede cambiar la cámara fácilmente en el futuro.
- Preparado para cámara Raspberry Pi oficial o alternativas mejores.

### Micrófonos
- Se reservará espacio en la parte frontal-superior y/o laterales.
- Objetivo: captura de voz y audio ambiental para el modo vigilancia y posible interacción.

### Base de carga (Docking)
- **No se renuncia** a la carga automática.
- La parte inferior de la base se mantiene limpia y se diseñará con zona de contactos.
- La tapa inferior usa imanes para facilitar el acceso y no interferir con el docking.

### Tapa inferior
- Cierre mediante imanes de neodimio **6×2 mm N45**.
- Ranura trasera para cables e interruptor.
- Fácil de quitar para mantenimiento y carga manual.

### Sensores de obstáculos
- 1 sensor frontal HC-SR04 (ligeramente inclinado hacia abajo).
- 2 sensores laterales orientados ~25-50° hacia adelante.
- Posible sensor trasero opcional.

### Interacción táctil
- Motores de vibración tipo coin/pancake.
- Colocados en zona superior y media del cuerpo.

## Decisiones de software (futuras)

- Raspberry Pi 5 (1GB) se encargará de:
  - Visión y seguimiento de personas
  - Streaming de vídeo
  - Lógica de rondas de vigilancia
  - Comunicación con el Arduino
- Arduino se encargará de:
  - Motores
  - Sensores ultrasónicos
  - Vibración
  - Lectura de sensores táctiles (futuro)

## Prioridades actuales

1. Terminar la parte mecánica principal.
2. Dejar preparada la zona de contactos de carga.
3. Diseñar soportes de micrófonos.
4. Generar los STL definitivos e imprimir.
