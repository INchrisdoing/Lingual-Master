//
//  ChangeLangView.swift
//  LingualProject
//
//  Created by Christian Thomas on 12/7/25.
//

import SwiftUI

struct ChangeLanguageView: View {
    @EnvironmentObject var authViewModel: AuthViewModel

    @State private var selectedTargetLanguage: String = "Spanish"
    @State private var selectedGoal: Int = 20
    @State private var showSavedMessage: Bool = false

    private let languages = ["Spanish", "French", "German", "Italian", "Portuguese"]
    private let goals = [10, 20, 30, 50]

    var body: some View {
        VStack(spacing: 24) {
            Text("Language & Goal")
                .font(.largeTitle.bold())
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.top, 24)

            Text("Update your target language and daily XP goal at any time.")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .frame(maxWidth: .infinity, alignment: .leading)

            VStack(alignment: .leading, spacing: 16) {
                Text("Target Language")
                    .font(.headline)

                Picker("Target Language", selection: $selectedTargetLanguage) {
                    ForEach(languages, id: \.self) { language in
                        Text(language).tag(language)
                    }
                }
                .pickerStyle(.menu)
                .padding()
                .background(Color(.secondarySystemBackground))
                .cornerRadius(12)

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

            if showSavedMessage {
                Text("Changes saved ✅")
                    .foregroundColor(.green)
                    .font(.footnote)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }

            Spacer()

            Button(action: saveChanges) {
                Text("Save Changes")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
        }
        .padding()
        .navigationTitle("Language")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            loadFromProfile()
        }
    }

    private func loadFromProfile() {
        guard let profile = authViewModel.profile else { return }

        if languages.contains(profile.targetLanguage), !profile.targetLanguage.isEmpty {
            selectedTargetLanguage = profile.targetLanguage
        }

        if goals.contains(profile.dailyGoalXP) {
            selectedGoal = profile.dailyGoalXP
        }
    }

    private func saveChanges() {
        authViewModel.updateLanguageAndGoal(
            targetLanguage: selectedTargetLanguage,
            dailyGoalXP: selectedGoal
        )

        withAnimation {
            showSavedMessage = true
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            withAnimation {
                showSavedMessage = false
            }
        }
    }
}
