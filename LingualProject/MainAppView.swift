import SwiftUI

struct MainAppView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @EnvironmentObject var learningViewModel: LearningViewModel

    var body: some View {
        if authViewModel.profile?.isOnboarded == true {
            mainDashboard
        } else {
            OnboardingView()
        }
    }

    private var mainDashboard: some View {
        NavigationStack {
            VStack(spacing: 24) {
                if let profile = authViewModel.profile {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Hi, \(profile.displayName) 👋")
                            .font(.title.bold())

                        Text("Learning: \(profile.targetLanguage.isEmpty ? "Choose a language" : profile.targetLanguage)")
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    StreakHeaderView(
                        streak: profile.currentStreak,
                        totalXP: profile.totalXP,
                        dailyGoalXP: profile.dailyGoalXP
                    )
                }

                NavigationLink(destination: LessonListView()) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Start a lesson")
                                .font(.headline)
                            Text("Practice vocabulary and earn XP.")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                        Image(systemName: "chevron.right")
                    }
                    .padding()
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(16)
                }

                NavigationLink(destination: LeaderboardView()) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Leaderboard")
                                .font(.headline)
                            Text("See top learners by XP.")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                        Image(systemName: "trophy.fill")
                    }
                    .padding()
                    .background(Color.orange.opacity(0.1))
                    .cornerRadius(16)
                }

                NavigationLink(destination: ChangeLanguageView()) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Language & Goal")
                                .font(.headline)
                            Text("Update your target language and daily XP.")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                        Image(systemName: "globe")
                    }
                    .padding()
                    .background(Color.purple.opacity(0.1))
                    .cornerRadius(16)
                }

                Spacer()

                Button(role: .destructive) {
                    authViewModel.signOut()
                } label: {
                    Text("Log Out")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
            }
            .padding()
            .navigationTitle("Home")
        }
    }
}
