# Calculadora de Descuento — Manzanas

App iOS para calcular el precio final de una compra de manzanas al por mayor, aplicando descuentos escalonados según la cantidad de kilos comprados.

## Funcionalidades

- Registro del nombre del cliente
- Ingreso del precio por kilo y cantidad de kilos
- Cálculo automático del descuento según tabla escalonada
- Resumen detallado de la compra (subtotal, descuento, total)
- Botón de reseteo para registrar una nueva compra

## Tabla de descuentos

| Kilos comprados | Descuento |
|-----------------|-----------|
| Hasta 2 kg      | 0%        |
| 2 – 5 kg        | 10%       |
| 5 – 10 kg       | 15%       |
| 10 – 15 kg      | 20%       |
| Más de 15 kg    | 25%       |

## Tecnologías

- **Swift** — Lenguaje de programación
- **SwiftUI** — Interfaz de usuario declarativa
- **Swift Package Manager** — Formato `.swiftpm` para Swift Playgrounds / Xcode

## Requisitos

- Xcode 15+ o Swift Playgrounds 4+
- iOS 16+ / macOS 13+

## Cómo ejecutar

Abre `descuentoManzanas.swiftpm` directamente en Xcode o en Swift Playgrounds en iPad/Mac.
