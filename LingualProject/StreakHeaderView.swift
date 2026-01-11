import SwiftUI

struct StreakHeaderView: View {
    let streak: Int
    let totalXP: Int
    let dailyGoalXP: Int

    var body: some View {
        HStack(spacing: 16) {
            VStack(alignment: .leading) {
                Text("Streak")
                    .font(.caption)
                    .foregroundColor(.secondary)
                Text("\(streak) 🔥")
                    .font(.title2.bold())
            }

            Divider()
                .frame(height: 40)

            VStack(alignment: .leading) {
                Text("Total XP")
                    .font(.caption)
                    .foregroundColor(.secondary)
                Text("\(totalXP)")
                    .font(.title2.bold())
            }

            Spacer()

            VStack(alignment: .trailing) {
                Text("Daily Goal")
                    .font(.caption)
                    .foregroundColor(.secondary)
                Text("\(dailyGoalXP) XP")
                    .font(.title3.bold())
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(16)
    }
}
