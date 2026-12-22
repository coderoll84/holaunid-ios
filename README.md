# HolaUnid (iOS · SwiftUI)

Aplicación de la Unidad 6 de *Tendencias de Movilidad y Colaboración* (UNID).
El usuario escribe su nombre, pulsa **Saludar** y aparece una alerta con el saludo.

## Compilar sin Mac (GitHub Actions)
1. Sube esta carpeta a un repositorio **público** de GitHub (rama `main`).
2. En la pestaña **Actions** se ejecuta el flujo "Compilar app iOS y tomar capturas".
3. Al terminar, descarga el artefacto **capturas-ios** con las imágenes del simulador.

## Compilar con Mac
`brew install xcodegen && xcodegen generate && open HolaUnid.xcodeproj`
