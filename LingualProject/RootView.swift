import SwiftUI

struct RootView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @State private var showLaunch = true

    var body: some View {
        Group {
            if showLaunch {
                LaunchScreenView()
            } else {
                if authViewModel.user != nil {
                    MainAppView()
                } else {
                    AuthFlowView()
                }
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                withAnimation {
                    showLaunch = false
                }
            }
        }
    }
}

