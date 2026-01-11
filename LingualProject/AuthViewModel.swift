import Foundation
import FirebaseAuth
import FirebaseFirestore

class AuthViewModel: ObservableObject {
    @Published var user: User?
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var profile: UserProfile?

    private let db = Firestore.firestore()

    init() {
        self.user = Auth.auth().currentUser

        if let user = self.user {
            loadUserProfile(for: user)
        }

        Auth.auth().addStateDidChangeListener { [weak self] _, user in
            guard let self = self else { return }
            DispatchQueue.main.async {
                self.user = user
                if let user = user {
                    self.loadUserProfile(for: user)
                } else {
                    self.profile = nil
                }
            }
        }
    }

    // MARK: - Auth

    func signUp(email: String, password: String) {
        errorMessage = nil
        isLoading = true

        Auth.auth().createUser(withEmail: email, password: password) { [weak self] result, error in
            DispatchQueue.main.async {
                guard let self = self else { return }
                self.isLoading = false

                if let error = error {
                    self.errorMessage = error.localizedDescription
                    return
                }

                guard let firebaseUser = result?.user else { return }
                self.user = firebaseUser
                self.createUserProfile(for: firebaseUser, email: email)
            }
        }
    }

    func signIn(email: String, password: String) {
        errorMessage = nil
        isLoading = true

        Auth.auth().signIn(withEmail: email, password: password) { [weak self] result, error in
            DispatchQueue.main.async {
                guard let self = self else { return }
                self.isLoading = false

                if let error = error {
                    self.errorMessage = error.localizedDescription
                    return
                }

                guard let firebaseUser = result?.user else { return }
                self.user = firebaseUser
                self.loadUserProfile(for: firebaseUser)
            }
        }
    }

    func signOut() {
        do {
            try Auth.auth().signOut()
            self.user = nil
            self.profile = nil
        } catch {
            self.errorMessage = error.localizedDescription
        }
    }

    // MARK: - Firestore User Profile

    private func userDocument(uid: String) -> DocumentReference {
        db.collection("users").document(uid)
    }

    private func date(from value: Any?) -> Date? {
        if let d = value as? Date {
            return d
        }
        if let ts = value as? Timestamp {
            return ts.dateValue()
        }
        return nil
    }

    private func createUserProfile(for user: User, email: String) {
        let now = Date()
        let profile = UserProfile(
            id: user.uid,
            email: email,
            displayName: email.components(separatedBy: "@").first ?? "Learner",
            nativeLanguage: "English",
            targetLanguage: "",
            currentStreak: 0,
            lastStudyDate: nil,
            totalXP: 0,
            dailyGoalXP: 20,
            isOnboarded: false,
            createdAt: now,
            dailyXP: 0,
            dailyXPDate: nil,
            weeklyXP: 0,
            weeklyXPWeekStart: nil
        )

        var data: [String: Any] = [
            "email": profile.email,
            "displayName": profile.displayName,
            "nativeLanguage": profile.nativeLanguage,
            "targetLanguage": profile.targetLanguage,
            "currentStreak": profile.currentStreak,
            "totalXP": profile.totalXP,
            "dailyGoalXP": profile.dailyGoalXP,
            "isOnboarded": profile.isOnboarded,
            "createdAt": profile.createdAt,
            "dailyXP": profile.dailyXP,
            "weeklyXP": profile.weeklyXP
        ]

        userDocument(uid: user.uid).setData(data) { [weak self] error in
            DispatchQueue.main.async {
                if let error = error {
                    self?.errorMessage = error.localizedDescription
                    return
                }
                self?.profile = profile
            }
        }
    }

    private func loadUserProfile(for user: User) {
        userDocument(uid: user.uid).getDocument { [weak self] snapshot, error in
            DispatchQueue.main.async {
                guard let self = self else { return }

                if let error = error {
                    self.errorMessage = error.localizedDescription
                    return
                }

                guard let data = snapshot?.data() else {
                    self.createUserProfile(for: user, email: user.email ?? "")
                    return
                }

                let email = data["email"] as? String ?? (user.email ?? "")
                let displayName = data["displayName"] as? String
                    ?? (email.components(separatedBy: "@").first ?? "Learner")
                let nativeLanguage = data["nativeLanguage"] as? String ?? "English"
                let targetLanguage = data["targetLanguage"] as? String ?? ""
                let currentStreak = data["currentStreak"] as? Int ?? 0
                let totalXP = data["totalXP"] as? Int ?? 0
                let dailyGoalXP = data["dailyGoalXP"] as? Int ?? 20
                let isOnboarded = data["isOnboarded"] as? Bool ?? false

                let lastStudyDate = self.date(from: data["lastStudyDate"])
                let createdAt = self.date(from: data["createdAt"]) ?? Date()
                let dailyXP = data["dailyXP"] as? Int ?? 0
                let dailyXPDate = self.date(from: data["dailyXPDate"])
                let weeklyXP = data["weeklyXP"] as? Int ?? 0
                let weeklyXPWeekStart = self.date(from: data["weeklyXPWeekStart"])

                let profile = UserProfile(
                    id: user.uid,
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

                self.profile = profile
            }
        }
    }

    func updateOnboarding(targetLanguage: String, dailyGoalXP: Int) {
        guard let user = self.user else { return }

        let updates: [String: Any] = [
            "targetLanguage": targetLanguage,
            "dailyGoalXP": dailyGoalXP,
            "isOnboarded": true
        ]

        userDocument(uid: user.uid).setData(updates, merge: true) { [weak self] error in
            DispatchQueue.main.async {
                guard let self = self else { return }
                if let error = error {
                    self.errorMessage = error.localizedDescription
                    return
                }

                if var profile = self.profile {
                    profile.targetLanguage = targetLanguage
                    profile.dailyGoalXP = dailyGoalXP
                    profile.isOnboarded = true
                    self.profile = profile
                }
            }
        }
    }

    func updateLanguageAndGoal(targetLanguage: String, dailyGoalXP: Int) {
        guard let user = self.user else { return }

        let updates: [String: Any] = [
            "targetLanguage": targetLanguage,
            "dailyGoalXP": dailyGoalXP
        ]

        userDocument(uid: user.uid).setData(updates, merge: true) { [weak self] error in
            DispatchQueue.main.async {
                guard let self = self else { return }

                if let error = error {
                    self.errorMessage = error.localizedDescription
                    return
                }

                if var profile = self.profile {
                    profile.targetLanguage = targetLanguage
                    profile.dailyGoalXP = dailyGoalXP
                    self.profile = profile
                }
            }
        }
    }

    // MARK: - XP / Streak / Leaderboard

    func recordStudySession(xpGained: Int) {
        guard let user = self.user else { return }

        let calendar = Calendar.current
        let now = Date()
        let today = calendar.startOfDay(for: now)

        var newStreak = profile?.currentStreak ?? 0
        var lastDate = profile?.lastStudyDate

        if let last = lastDate {
            let lastDay = calendar.startOfDay(for: last)
            let components = calendar.dateComponents([.day], from: lastDay, to: today)
            if let diff = components.day {
                if diff == 1 {
                    newStreak += 1
                } else if diff > 1 {
                    newStreak = 1
                }
            }
        } else {
            newStreak = 1
        }

        lastDate = today
        let newTotalXP = (profile?.totalXP ?? 0) + xpGained

        var dailyXP = profile?.dailyXP ?? 0
        var dailyXPDate = profile?.dailyXPDate

        if let dDate = dailyXPDate {
            let dayStart = calendar.startOfDay(for: dDate)
            if dayStart == today {
                dailyXP += xpGained
            } else {
                dailyXP = xpGained
                dailyXPDate = today
            }
        } else {
            dailyXP = xpGained
            dailyXPDate = today
        }

        var weeklyXP = profile?.weeklyXP ?? 0
        var weeklyXPWeekStart = profile?.weeklyXPWeekStart
        let thisWeekStart = calendar
            .dateInterval(of: .weekOfYear, for: today)?
            .start ?? today

        if let weekStart = weeklyXPWeekStart {
            let weekStartDay = calendar.startOfDay(for: weekStart)
            if weekStartDay == calendar.startOfDay(for: thisWeekStart) {
                weeklyXP += xpGained
            } else {
                weeklyXP = xpGained
                weeklyXPWeekStart = thisWeekStart
            }
        } else {
            weeklyXP = xpGained
            weeklyXPWeekStart = thisWeekStart
        }

        var updates: [String: Any] = [
            "currentStreak": newStreak,
            "totalXP": newTotalXP,
            "lastStudyDate": lastDate as Any,
            "dailyXP": dailyXP,
            "weeklyXP": weeklyXP
        ]

        if let dailyXPDate = dailyXPDate {
            updates["dailyXPDate"] = dailyXPDate
        }
        if let weeklyXPWeekStart = weeklyXPWeekStart {
            updates["weeklyXPWeekStart"] = weeklyXPWeekStart
        }

        userDocument(uid: user.uid).setData(updates, merge: true) { [weak self] error in
            DispatchQueue.main.async {
                guard let self = self else { return }

                if let error = error {
                    self.errorMessage = error.localizedDescription
                    return
                }

                if var profile = self.profile {
                    profile.currentStreak = newStreak
                    profile.lastStudyDate = lastDate
                    profile.totalXP = newTotalXP
                    profile.dailyXP = dailyXP
                    profile.dailyXPDate = dailyXPDate
                    profile.weeklyXP = weeklyXP
                    profile.weeklyXPWeekStart = weeklyXPWeekStart
                    self.profile = profile
                }
            }
        }
    }
}
