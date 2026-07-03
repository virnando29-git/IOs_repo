# IOs_repo

Replikasi UI **Control Center** iOS dengan SwiftUI, termasuk **tombol Settings** di grid shortcut bawah.

## Fitur

- Layout mirip Control Center iOS (connectivity, media, focus, slider, utility grid)
- **Tombol Settings** (ikon gear) di baris kedua grid shortcut
- Tap Settings membuka halaman pengaturan

## Cara pakai

1. Buka folder `ControlCenter` di Xcode 15+
2. File → New → Project → iOS App, atau tambahkan file SwiftUI ini ke project iOS yang sudah ada
3. Set entry point ke `ControlCenterApp.swift`
4. Build & run di simulator atau device

## Struktur

```
ControlCenter/
├── ControlCenterApp.swift      # Entry point
├── ContentView.swift           # Root view + sheet Settings
├── Views/
│   ├── ControlCenterView.swift # UI Control Center
│   └── SettingsView.swift      # Halaman Settings
└── Components/
    └── ControlComponents.swift # Komponen reusable
```

## Catatan: Control Center iOS asli

Di **Control Center bawaan iPhone**, Apple tidak menyediakan shortcut langsung ke app Settings. Alternatif:

1. **Shortcuts** — buat shortcut "Open Settings" → tambahkan ke Control Center via *Settings → Control Center → Shortcuts*
2. **Back Tap** — *Settings → Accessibility → Touch → Back Tap* → buka Settings

Proyek ini adalah implementasi custom jika Anda ingin UI serupa dengan tombol Settings built-in.
