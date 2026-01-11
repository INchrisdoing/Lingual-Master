import SwiftUI

struct LessonListView: View {
    @EnvironmentObject var learningViewModel: LearningViewModel

    var body: some View {
        List {
            ForEach(learningViewModel.lessons) { lesson in
                NavigationLink(destination: destinationView(for: lesson)) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(lesson.title)
                            .font(.headline)

                        Text(lesson.description)
                            .font(.subheadline)
                            .foregroundColor(.secondary)

                        Text("+\(lesson.xpReward) XP")
                            .font(.caption)
                            .foregroundColor(lesson.isMemoryGame ? .purple : .blue)
                    }
                    .padding(.vertical, 6)
                }
            }
        }
        .navigationTitle("Lessons")
    }

    @ViewBuilder
    private func destinationView(for lesson: Lesson) -> some View {
        if lesson.isMemoryGame {
            MemoryGameLessonView(lesson: lesson)
        } else {
            LessonSessionView(lesson: lesson)
        }
    }
}
