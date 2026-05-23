import SwiftUI

struct ContentView: View {

    @State private var nombreCliente: String = ""
    @State private var nombreTemporal: String = ""
    @State private var numKilosText: String = ""
    @State private var valorKiloText: String = ""
    @State private var resultadoVisible: Bool = false

    // MARK: - Computed properties
    private var numKilos: Double { Double(numKilosText) ?? 0 }
    private var valorKilo: Double { Double(valorKiloText) ?? 0 }

    private var porcentajeDescuento: Double {
        switch numKilos {
        case ..<2:   return 0.00
        case ..<5:   return 0.10
        case ..<10:  return 0.15
        case ..<15:  return 0.20
        default:     return 0.25
        }
    }

    private var subtotal: Double { numKilos * valorKilo }
    private var descuento: Double { subtotal * porcentajeDescuento }
    private var total: Double { subtotal - descuento }

    private var inputsValidos: Bool {
        numKilos > 0 && valorKilo > 0 && !nombreCliente.isEmpty
    }

    // MARK: - Body
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                headerSection
                clienteSection
                precioSection
                calcularButton
                if resultadoVisible {
                    resultadoSection
                        .transition(.opacity.combined(with: .move(edge: .bottom)))
                }
                Spacer(minLength: 40)
            }
            .padding()
            .animation(.easeInOut(duration: 0.3), value: resultadoVisible)
        }
    }

    // MARK: - View Components
    private var headerSection: some View {
        VStack(spacing: 4) {
            Text("Calculadora de Descuento")
                .font(.title)
                .fontWeight(.bold)
                .multilineTextAlignment(.center)
            Text("Manzanas al por mayor")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding(.top)
    }

    private var clienteSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Label("Cliente", systemImage: "person.fill")
                .font(.headline)

            HStack {
                TextField("Nombre del cliente", text: $nombreTemporal)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                Button("Confirmar") {
                    nombreCliente = nombreTemporal
                    nombreTemporal = ""
                    resultadoVisible = false
                }
                .buttonStyle(.borderedProminent)
                .disabled(nombreTemporal.isEmpty)
            }

            if !nombreCliente.isEmpty {
                Label("Cliente: \(nombreCliente)", systemImage: "checkmark.circle.fill")
                    .font(.caption)
                    .foregroundColor(.green)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }

    private var precioSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 8) {
                Label("Precio por kilo ($)", systemImage: "tag.fill")
                    .font(.headline)
                TextField("Ej: 4200", text: $valorKiloText)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .keyboardType(.decimalPad)
                    .onChange(of: valorKiloText) { _ in resultadoVisible = false }
            }

            VStack(alignment: .leading, spacing: 8) {
                Label("Número de kilos", systemImage: "scalemass.fill")
                    .font(.headline)
                TextField("Ej: 7.5", text: $numKilosText)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .keyboardType(.decimalPad)
                    .onChange(of: numKilosText) { _ in resultadoVisible = false }
            }

            tablaDescuentos
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }

    private var tablaDescuentos: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Tabla de descuentos")
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundColor(.secondary)
                .padding(.bottom, 2)
            filaDescuento("Hasta 2 kg",      "Sin descuento", .primary)
            filaDescuento("2 – 5 kg",         "10%",           .green)
            filaDescuento("5 – 10 kg",        "15%",           .blue)
            filaDescuento("10 – 15 kg",       "20%",           .orange)
            filaDescuento("Más de 15 kg",     "25%",           .red)
        }
    }

    private func filaDescuento(_ rango: String, _ valor: String, _ color: Color) -> some View {
        HStack {
            Text(rango)
                .font(.caption)
                .foregroundColor(.secondary)
            Spacer()
            Text(valor)
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundColor(color)
        }
    }

    private var calcularButton: some View {
        Button(action: { resultadoVisible = true }) {
            Label("Calcular", systemImage: "sum")
                .frame(maxWidth: .infinity)
                .padding()
                .background(inputsValidos ? Color.blue : Color.gray)
                .foregroundColor(.white)
                .cornerRadius(12)
        }
        .disabled(!inputsValidos)
    }

    private var resultadoSection: some View {
        VStack(spacing: 14) {
            Text("Resumen de compra")
                .font(.headline)
                .frame(maxWidth: .infinity, alignment: .leading)

            filaResultado("Cliente",          nombreCliente)
            filaResultado("Kilos comprados",  String(format: "%.1f kg", numKilos))
            filaResultado("Precio por kilo",  "$\(String(format: "%.0f", valorKilo))")

            Divider()

            filaResultado("Subtotal",         "$\(String(format: "%.0f", subtotal))")
            filaResultado("Descuento (\(Int(porcentajeDescuento * 100))%)",
                          "- $\(String(format: "%.0f", descuento))",
                          color: .red)
            Divider()

            HStack {
                Text("TOTAL")
                    .font(.title3)
                    .fontWeight(.bold)
                Spacer()
                Text("$\(String(format: "%.0f", total))")
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(.blue)
            }

            Button(action: resetear) {
                Label("Nueva compra", systemImage: "arrow.counterclockwise")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(.systemGray5))
                    .foregroundColor(.primary)
                    .cornerRadius(12)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }

    private func filaResultado(_ label: String, _ valor: String, color: Color = .primary) -> some View {
        HStack {
            Text(label)
                .foregroundColor(.secondary)
            Spacer()
            Text(valor)
                .fontWeight(.medium)
                .foregroundColor(color)
        }
        .font(.subheadline)
    }

    // MARK: - Actions
    private func resetear() {
        nombreCliente = ""
        nombreTemporal = ""
        numKilosText = ""
        valorKiloText = ""
        resultadoVisible = false
    }
}

#Preview {
    ContentView()
}
