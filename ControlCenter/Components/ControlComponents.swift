import SwiftUI

struct ControlModule<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        content
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .stroke(.white.opacity(0.08), lineWidth: 1)
            }
    }
}

struct ConnectivityToggle: View {
    let icon: String
    let isOn: Bool
    let activeColor: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Circle()
                .fill(isOn ? activeColor : Color.white.opacity(0.12))
                .frame(width: 52, height: 52)
                .overlay {
                    Image(systemName: icon)
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(isOn ? .white : .white.opacity(0.75))
                }
        }
        .buttonStyle(.plain)
    }
}

struct SmallControlButton: View {
    let icon: String
    var isActive = false
    var activeBackground: Color = .white.opacity(0.15)
    var activeForeground: Color = .white
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ControlModule {
                Image(systemName: icon)
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(isActive ? activeForeground : .white.opacity(0.9))
                    .frame(maxWidth: .infinity, minHeight: 44)
            }
            .background(
                isActive ? activeBackground.opacity(0.95) : Color.clear,
                in: RoundedRectangle(cornerRadius: 22, style: .continuous)
            )
        }
        .buttonStyle(.plain)
    }
}

struct VerticalSlider: View {
    @Binding var value: Double
    let icon: String
    let fillColor: Color

    var body: some View {
        ControlModule {
            GeometryReader { proxy in
                ZStack(alignment: .bottom) {
                    Capsule()
                        .fill(.white.opacity(0.15))

                    Capsule()
                        .fill(fillColor)
                        .frame(height: proxy.size.height * value)

                    VStack {
                        Spacer()
                        Image(systemName: icon)
                            .font(.caption.weight(.bold))
                            .foregroundStyle(fillColor == .white ? .black : .white)
                            .padding(.bottom, 8)
                    }
                }
            }
        }
        .frame(width: 56, height: 160)
        .gesture(
            DragGesture(minimumDistance: 0)
                .onChanged { gesture in
                    let height = 160.0
                    let clamped = min(max(1 - (gesture.location.y / height), 0), 1)
                    value = clamped
                }
        )
    }
}

struct UtilityButton: View {
    let icon: String
    let label: String
    var tint: Color?
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Circle()
                    .fill(.white.opacity(0.18))
                    .frame(width: 58, height: 58)
                    .overlay {
                        if icon == "record.circle" {
                            Circle()
                                .fill(Color.red)
                                .frame(width: 22, height: 22)
                        } else {
                            Image(systemName: icon)
                                .font(.title3.weight(.semibold))
                                .foregroundStyle(tint ?? .white)
                        }
                    }

                Text(label)
                    .font(.caption2)
                    .foregroundStyle(.white.opacity(0.75))
                    .lineLimit(1)
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel(label)
    }
}
