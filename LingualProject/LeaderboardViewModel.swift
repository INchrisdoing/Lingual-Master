//
//  LeaderboardViewModel.swift
//  LingualProject
//
//  Created by Christian Thomas on 12/7/25.
//

import Foundation
import FirebaseFirestore

class LeaderboardViewModel: ObservableObject {
    @Published var dailyLeaders: [UserProfile] = []
    @Published var weeklyLeaders: [UserProfile] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let db = Firestore.firestore()

    func fetchLeaderboards() {
        fetchDailyLeaders()
        fetchWeeklyLeaders()
    }

    private func fetchDailyLeaders(limit: Int = 20) {
        isLoading = true
        db.collection("users")
            .order(by: "dailyXP", descending: true)
            .limit(to: limit)
            .getDocuments { [weak self] snapshot, error in
                DispatchQueue.main.async {
                    guard let self = self else { return }
                    self.isLoading = false

                    if let error = error {
                        self.errorMessage = error.localizedDescription
                        return
                    }

                    let docs = snapshot?.documents ?? []
                    self.dailyLeaders = docs.compactMap { doc in
                        self.userProfile(from: doc.data(), id: doc.documentID)
                    }
                }
            }
    }

    private func fetchWeeklyLeaders(limit: Int = 20) {
        db.collection("users")
            .order(by: "weeklyXP", descending: true)
            .limit(to: limit)
            .getDocuments { [weak self] snapshot, error in
                DispatchQueue.main.async {
                    guard let self = self else { return }

                    if let error = error {
                        self.errorMessage = error.localizedDescription
                        return
                    }

                    let docs = snapshot?.documents ?? []
                    self.weeklyLeaders = docs.compactMap { doc in
                        self.userProfile(from: doc.data(), id: doc.documentID)
                    }
                }
            }
    }

    private func userProfile(from data: [String: Any], id: String) -> UserProfile {
        let email = data["email"] as? String ?? ""
        let displayName = data["displayName"] as? String
            ?? (email.components(separatedBy: "@").first ?? "Learner")
        let nativeLanguage = data["nativeLanguage"] as? String ?? "English"
        let targetLanguage = data["targetLanguage"] as? String ?? ""
        let currentStreak = data["currentStreak"] as? Int ?? 0
        let totalXP = data["totalXP"] as? Int ?? 0
        let dailyGoalXP = data["dailyGoalXP"] as? Int ?? 20
        let isOnboarded = data["isOnboarded"] as? Bool ?? false

        let createdAt = (data["createdAt"] as? Timestamp)?.dateValue() ?? Date()
        let lastStudyDate = (data["lastStudyDate"] as? Timestamp)?.dateValue()
        let dailyXP = data["dailyXP"] as? Int ?? 0
        let dailyXPDate = (data["dailyXPDate"] as? Timestamp)?.dateValue()
        let weeklyXP = data["weeklyXP"] as? Int ?? 0
        let weeklyXPWeekStart = (data["weeklyXPWeekStart"] as? Timestamp)?.dateValue()

        return UserProfile(
            id: id,
            email: email,
            displayName: displayName,
            nativeLanguage: nativeLanguage,
            targetLanguage: targetLanguage,
            currentStreak: currentStreak,
            lastStudyDate: lastStudyDate,
            totalXP: totalXP,
            dailyGoalXP: dailyGoalXP,
            isOnboarded: isOnboarded,
            createdAt: createdAt,
            dailyXP: dailyXP,
            dailyXPDate: dailyXPDate,
            weeklyXP: weeklyXP,
            weeklyXPWeekStart: weeklyXPWeekStart
        )
    }
}
