import SwiftUI

struct ControlCenterView: View {
    @Binding var showSettings: Bool

    @State private var airplaneMode = true
    @State private var wifiOn = true
    @State private var cellularOn = false
    @State private var bluetoothOn = false
    @State private var orientationLock = true
    @State private var brightness: Double = 0.75
    @State private var volume: Double = 0.45

    private let utilityControls: [(icon: String, label: String, tint: Color?, action: UtilityAction)] = [
        ("flashlight.on.fill", "Flashlight", nil, .flashlight),
        ("timer", "Timer", nil, .timer),
        ("plus.forwardslash.minus", "Calculator", nil, .calculator),
        ("camera.fill", "Camera", nil, .camera),
        ("qrcode.viewfinder", "Scanner", nil, .scanner),
        ("appletvremote.gen4.fill", "Remote", nil, .remote),
        ("record.circle", "Record", .red, .record),
        ("gearshape.fill", "Settings", nil, .settings)
    ]

    var body: some View {
        VStack(spacing: 16) {
            statusBar
                .padding(.top, 8)

            HStack(alignment: .top, spacing: 12) {
                connectivityModule
                mediaModule
            }

            HStack(alignment: .top, spacing: 12) {
                focusModule
                slidersModule
            }

            utilityGrid
        }
        .padding(.horizontal, 16)
        .padding(.bottom, 24)
    }

    private var statusBar: some View {
        HStack {
            HStack(spacing: 6) {
                Image(systemName: "cellularbars")
                Image(systemName: "wifi")
            }
            .font(.caption.weight(.semibold))

            Spacer()

            HStack(spacing: 6) {
                Text("84%")
                    .font(.caption.weight(.semibold))
                Image(systemName: "battery.75")
            }
            .font(.caption)
        }
        .foregroundStyle(.white.opacity(0.9))
    }

    private var connectivityModule: some View {
        ControlModule {
            HStack(spacing: 12) {
                VStack(spacing: 12) {
                    ConnectivityToggle(
                        icon: "airplane",
                        isOn: airplaneMode,
                        activeColor: .orange
                    ) { airplaneMode.toggle() }

                    ConnectivityToggle(
                        icon: "antenna.radiowaves.left.and.right",
                        isOn: cellularOn,
                        activeColor: .green
                    ) { cellularOn.toggle() }
                }

                VStack(spacing: 12) {
                    ConnectivityToggle(
                        icon: "wifi",
                        isOn: wifiOn,
                        activeColor: .blue
                    ) { wifiOn.toggle() }

                    ConnectivityToggle(
                        icon: "bluetooth",
                        isOn: bluetoothOn,
                        activeColor: .blue
                    ) { bluetoothOn.toggle() }
                }
            }
        }
        .frame(maxWidth: .infinity)
    }

    private var mediaModule: some View {
        ControlModule {
            VStack(alignment: .leading, spacing: 14) {
                HStack {
                    Text("Not Playing")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.white.opacity(0.85))
                    Spacer()
                    Image(systemName: "airplayaudio")
                        .foregroundStyle(.white.opacity(0.7))
                }

                HStack(spacing: 28) {
                    Image(systemName: "backward.fill")
                    Image(systemName: "play.fill")
                        .font(.title3)
                    Image(systemName: "forward.fill")
                }
                .foregroundStyle(.white.opacity(0.85))
                .frame(maxWidth: .infinity)
            }
        }
        .frame(maxWidth: .infinity)
    }

    private var focusModule: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                SmallControlButton(
                    icon: "lock.rotation",
                    isActive: orientationLock,
                    activeBackground: .white,
                    activeForeground: .red
                ) { orientationLock.toggle() }

                SmallControlButton(icon: "rectangle.on.rectangle") { }
            }

            ControlModule {
                HStack {
                    Image(systemName: "moon.fill")
                    Text("Focus")
                        .font(.subheadline.weight(.semibold))
                    Spacer()
                }
                .foregroundStyle(.white.opacity(0.9))
            }
        }
        .frame(maxWidth: .infinity)
    }

    private var slidersModule: some View {
        HStack(spacing: 12) {
            VerticalSlider(value: $brightness, icon: "sun.max.fill", fillColor: .white)
            VerticalSlider(value: $volume, icon: "speaker.wave.2.fill", fillColor: .blue)
        }
    }

    private var utilityGrid: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 16), count: 4), spacing: 16) {
            ForEach(Array(utilityControls.enumerated()), id: \.offset) { _, control in
                UtilityButton(
                    icon: control.icon,
                    label: control.label,
                    tint: control.tint
                ) {
                    handleUtilityAction(control.action)
                }
            }
        }
    }

    private func handleUtilityAction(_ action: UtilityAction) {
        switch action {
        case .settings:
            showSettings = true
        default:
            break
        }
    }
}

private enum UtilityAction {
    case flashlight, timer, calculator, camera, scanner, remote, record, settings
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        ControlCenterView(showSettings: .constant(false))
    }
}
