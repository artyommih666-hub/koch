
#!/bin/bash
set -e

mkdir -p HUSS6

cat > project.yml <<'EOF'
name: HUSS6

options:
  bundleIdPrefix: com.huss6
  deploymentTarget:
    iOS: "16.0"

targets:
  HUSS6:
    type: application
    platform: iOS
    sources:
      - HUSS6
    settings:
      base:
        PRODUCT_BUNDLE_IDENTIFIER: com.huss6.app
        INFOPLIST_KEY_CFBundleDisplayName: HUSS 6
        TARGETED_DEVICE_FAMILY: "1"
        SWIFT_VERSION: "5.0"
EOF

cat > HUSS6/HUSS6App.swift <<'EOF'
import SwiftUI

@main
struct HUSS6App: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
EOF

cat > HUSS6/ContentView.swift <<'EOF'
import SwiftUI

struct ContentView: View {
    let apps: [(String, String, Color)] = [
        ("Телефон", "phone.fill", .green),
        ("Сообщения", "message.fill", .green),
        ("Safari", "safari.fill", .blue),
        ("Музыка", "music.note", .red),
        ("Фото", "photo.fill", .orange),
        ("Камера", "camera.fill", .gray),
        ("Настройки", "gearshape.fill", .gray),
        ("Часы", "clock.fill", .black),
        ("Календарь", "calendar", .red),
        ("Заметки", "note.text", .yellow),
        ("Погода", "cloud.sun.fill", .blue),
        ("Карты", "map.fill", .green)
    ]

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(red: 0.1, green: 0.5, blue: 0.8),
                         Color(red: 0.0, green: 0.2, blue: 0.5)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 30) {
                Text("HUSS 6")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(.white)

                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 28) {
                    ForEach(apps.indices, id: \.self) { index in
                        VStack(spacing: 6) {
                            Image(systemName: apps[index].1)
                                .font(.system(size: 29))
                                .foregroundColor(.white)
                                .frame(width: 62, height: 62)
                                .background(apps[index].2.gradient)
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(.white.opacity(0.5), lineWidth: 1)
                                )

                            Text(apps[index].0)
                                .font(.system(size: 11))
                                .foregroundColor(.white)
                        }
                    }
                }
                Spacer()
            }
            .padding(.top, 25)
            .padding(.horizontal, 20)
        }
    }
}
EOF

brew install xcodegen
xcodegen generate

xcodebuild \
  -project HUSS6.xcodeproj \
  -scheme HUSS6 \
  -configuration Release \
  -sdk iphoneos \
  -derivedDataPath build \
  CODE_SIGNING_ALLOWED=NO \
  build

mkdir -p Payload
cp -R build/Build/Products/Release-iphoneos/HUSS6.app Payload/
zip -r HUSS6.ipa Payload
