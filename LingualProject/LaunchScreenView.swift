import SwiftUI

struct LaunchScreenView: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.purple, Color.blue],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack {
                Spacer()

                // Main logo + title + subtitle
                VStack(spacing: 16) {
                    Image(systemName: "globe")
                        .font(.system(size: 64))
                        .foregroundColor(.white)

                    Text("LingualMaster")
                        .font(.largeTitle.bold())
                        .foregroundColor(.white)

                    Text("Learn languages with daily practice")
                        .font(.subheadline)
                        .foregroundColor(Color.white.opacity(0.9))
                }

                Spacer()

                // 👇 NEW CREDIT TEXT AT THE BOTTOM
                Text("Created by Christian Thomas, Z23568848")
                    .font(.footnote)
                    .foregroundColor(Color.white.opacity(0.9))
                    .padding(.bottom, 40)
            }
            .padding()
        }
    }
}
