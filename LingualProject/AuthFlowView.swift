import SwiftUI

struct AuthFlowView: View {
    @State private var showLogin = true

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Picker("", selection: $showLogin) {
                    Text("Log In").tag(true)
                    Text("Sign Up").tag(false)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)

                if showLogin {
                    LoginView()
                } else {
                    RegisterView()
                }

                Spacer()
            }
            .padding(.top, 32)
            .navigationTitle("Welcome")
        }
    }
}
