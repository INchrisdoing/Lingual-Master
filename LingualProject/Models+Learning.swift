import Foundation

struct UserProfile: Identifiable, Codable {
    var id: String
    var email: String
    var displayName: String
    var nativeLanguage: String
    var targetLanguage: String
    var currentStreak: Int
    var lastStudyDate: Date?
    var totalXP: Int
    var dailyGoalXP: Int
    var isOnboarded: Bool
    var createdAt: Date

    // Leaderboard-related fields
    var dailyXP: Int
    var dailyXPDate: Date?
    var weeklyXP: Int
    var weeklyXPWeekStart: Date?
}

struct Lesson: Identifiable {
    let id: String
    let title: String
    let description: String
    let xpReward: Int
    let cards: [VocabularyCard]

    /// If true, this lesson uses the flip-memory-card game UI.
    let isMemoryGame: Bool
}

struct VocabularyCard: Identifiable {
    let id: String
    let term: String
    let translation: String
    let example: String
}
