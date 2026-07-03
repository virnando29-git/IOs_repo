import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List {
                Section("Umum") {
                    SettingsRow(icon: "airplane", title: "Mode Pesawat", color: .orange)
                    SettingsRow(icon: "wifi", title: "Wi‑Fi", color: .blue)
                    SettingsRow(icon: "bluetooth", title: "Bluetooth", color: .blue)
                    SettingsRow(icon: "antenna.radiowaves.left.and.right", title: "Seluler", color: .green)
                }

                Section("Tampilan") {
                    SettingsRow(icon: "sun.max.fill", title: "Kecerahan & Tampilan", color: .yellow)
                    SettingsRow(icon: "moon.fill", title: "Focus", color: .indigo)
                }

                Section("Aplikasi") {
                    SettingsRow(icon: "camera.fill", title: "Kamera", color: .gray)
                    SettingsRow(icon: "timer", title: "Timer", color: .orange)
                }
            }
            .navigationTitle("Pengaturan")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Selesai") { dismiss() }
                        .fontWeight(.semibold)
                }
            }
        }
    }
}

private struct SettingsRow: View {
    let icon: String
    let title: String
    let color: Color

    var body: some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 6, style: .continuous)
                .fill(color.gradient)
                .frame(width: 28, height: 28)
                .overlay {
                    Image(systemName: icon)
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.white)
                }

            Text(title)
        }
    }
}

#Preview {
    SettingsView()
}
