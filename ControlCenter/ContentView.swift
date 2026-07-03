import SwiftUI

struct ContentView: View {
    @State private var showControlCenter = true
    @State private var showSettings = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(red: 0.12, green: 0.14, blue: 0.22), Color(red: 0.08, green: 0.09, blue: 0.14)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            if showControlCenter {
                ControlCenterView(showSettings: $showSettings)
                    .transition(.move(edge: .top).combined(with: .opacity))
            }
        }
        .sheet(isPresented: $showSettings) {
            SettingsView()
        }
        .animation(.spring(response: 0.35, dampingFraction: 0.86), value: showControlCenter)
    }
}

#Preview {
    ContentView()
}
