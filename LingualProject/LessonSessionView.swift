import SwiftUI

struct LessonSessionView: View {
    @EnvironmentObject var authViewModel: AuthViewModel

    let lesson: Lesson

    @State private var currentIndex: Int = 0
    @State private var showTranslation: Bool = false
    @State private var isCompleted: Bool = false

    var currentCard: VocabularyCard {
        lesson.cards[currentIndex]
    }

    var body: some View {
        VStack(spacing: 24) {
            if isCompleted {
                VStack(spacing: 16) {
                    Text("Nice work! 🎉")
                        .font(.largeTitle.bold())

                    Text("You finished \(lesson.title) and earned \(lesson.xpReward) XP.")
                        .multilineTextAlignment(.center)
                }
                .onAppear {
                    authViewModel.recordStudySession(xpGained: lesson.xpReward)
                }
            } else {
                Text(lesson.title)
                    .font(.title2.bold())
                    .padding(.top, 16)

                Text("Card \(currentIndex + 1) of \(lesson.cards.count)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                Spacer()

                VStack(spacing: 16) {
                    Text(currentCard.term)
                        .font(.largeTitle.bold())

                    if showTranslation {
                        VStack(spacing: 8) {
                            Text(currentCard.translation)
                                .font(.title3)
                            Text(currentCard.example)
                                .font(.body)
                                .foregroundColor(.secondary)
                                .multilineTextAlignment(.center)
                        }
                        .transition(.opacity)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color(.secondarySystemBackground))
                .cornerRadius(20)
                .padding(.horizontal)

                Spacer()

                Button(action: {
                    withAnimation {
                        showTranslation.toggle()
                    }
                }) {
                    Text(showTranslation ? "Hide translation" : "Show translation")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
                .padding(.horizontal)

                Button(action: goToNextCard) {
                    Text("Next")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
                .padding([.horizontal, .bottom])
            }
        }
        .padding(.top)
        .navigationTitle(lesson.title)
        .navigationBarTitleDisplayMode(.inline)
    }

    private func goToNextCard() {
        if currentIndex < lesson.cards.count - 1 {
            currentIndex += 1
            showTranslation = false
        } else {
            isCompleted = true
        }
    }
}
