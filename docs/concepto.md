# Concepto de Urdino

## Descripción general

Urdino es un robot compañero de aspecto amigable y cuerpo blando. Puede funcionar de dos maneras:

- **Cuando estás en casa**: te sigue, reacciona cuando lo acaricias (vibración + cambio de expresión en los ojos) y se comporta como un compañero.
- **Cuando no estás en casa**: puede activarse remotamente, hacer una ronda por la casa y transmitir la imagen de la cámara para vigilar.

## Medidas principales

- Altura total aproximada: 37 cm
- Diámetro del cuerpo: ~30 cm
- Diámetro de la base: 230 mm
- Altura de la estructura de anillos: ~150 mm

## Arquitectura

- **Raspberry Pi 5 (1GB)**: Visión, seguimiento, streaming, lógica de alto nivel y modo vigilancia.
- **Arduino**: Control de motores, sensores de distancia, vibración y sensores táctiles.
- **Estructura**: Piezas rígidas impresas en 3D + cubierta de felpa desmontable.
- **Energía**: Batería + preparación para base de carga automática.
