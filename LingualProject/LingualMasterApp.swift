import SwiftUI
import FirebaseCore

@main
struct LingualMasterApp: App {
    @StateObject private var authViewModel = AuthViewModel()
    @StateObject private var learningViewModel = LearningViewModel()

    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(authViewModel)
                .environmentObject(learningViewModel)
        }
    }
}
