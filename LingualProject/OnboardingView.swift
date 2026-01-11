import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var authViewModel: AuthViewModel

    @State private var selectedLanguage: String = "Spanish"
    @State private var selectedGoal: Int = 20

    private let languages = ["Spanish", "French", "German", "Italian", "Portuguese"]
    private let goals = [10, 20, 30, 50]

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Text("Welcome to LingualMaster")
                    .font(.largeTitle.bold())
                    .frame(maxWidth: .infinity, alignment: .leading)

                Text("Choose your target language and daily XP goal.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)

                VStack(alignment: .leading, spacing: 16) {
                    Text("Target Language")
                        .font(.headline)

                    Picker("Target Language", selection: $selectedLanguage) {
                        ForEach(languages, id: \.self) { language in
                            Text(language).tag(language)
                        }
                    }
                    .pickerStyle(.wheel)
                    .frame(height: 120)

                    Text("Daily XP Goal")
                        .font(.headline)
                        .padding(.top)

                    Picker("Daily Goal", selection: $selectedGoal) {
                        ForEach(goals, id: \.self) { goal in
                            Text("\(goal) XP").tag(goal)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                if let error = authViewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .font(.footnote)
                        .multilineTextAlignment(.leading)
                }

                Spacer()

                Button(action: continueTapped) {
                    Text("Continue")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
            }
            .padding()
            .navigationTitle("Get Started")
        }
    }

    private func continueTapped() {
        authViewModel.updateOnboarding(
            targetLanguage: selectedLanguage,
            dailyGoalXP: selectedGoal
        )
    }
}
