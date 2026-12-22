import SwiftUI

/// Pantalla principal: el usuario escribe su nombre y pulsa "Saludar".
/// Es la versión en SwiftUI de la aplicación "HelloWorld" que describe la lectura.
struct ContentView: View {
    @State private var nombre = ""
    @State private var mostrarSaludo = false

    /// Con el argumento -demo la app se abre con un nombre y el saludo visible
    /// (solo se usa para tomar la captura automática en GitHub Actions).
    private let modoDemo = ProcessInfo.processInfo.arguments.contains("-demo")

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            Image(systemName: "hand.wave.fill")
                .font(.system(size: 64))
                .foregroundStyle(.blue)

            Text("Hola UNID")
                .font(.largeTitle.bold())

            Text("Tendencias de Movilidad y Colaboración")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            VStack(alignment: .leading, spacing: 8) {
                Text("Nombre")
                    .font(.headline)
                TextField("Escribe tu nombre", text: $nombre)
                    .textFieldStyle(.roundedBorder)
                    .textInputAutocapitalization(.words)
                    .submitLabel(.done)
                    .onSubmit(saludar)
            }
            .padding(.horizontal)

            Button(action: saludar) {
                Text("Saludar")
                    .font(.title3.bold())
                    .frame(maxWidth: .infinity, minHeight: 50)
            }
            .buttonStyle(.borderedProminent)
            .padding(.horizontal)
            .disabled(nombre.trimmingCharacters(in: .whitespaces).isEmpty)

            Spacer()

            Text("Oscar López Osorio · Matrícula 00004638")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .padding()
        .alert("Saludo", isPresented: $mostrarSaludo) {
            Button("Aceptar", role: .cancel) { }
        } message: {
            Text("¡Hola, \(nombre.trimmingCharacters(in: .whitespaces))! Bienvenido a mi primera aplicación para iOS.")
        }
        .onAppear {
            if modoDemo {
                nombre = "Oscar"
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) { mostrarSaludo = true }
            }
        }
    }

    private func saludar() {
        guard !nombre.trimmingCharacters(in: .whitespaces).isEmpty else { return }
        mostrarSaludo = true
    }
}

#Preview {
    ContentView()
}
