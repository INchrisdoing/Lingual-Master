import SwiftUI

private struct MemoryCard: Identifiable {
    let id = UUID()
    let pairID: UUID
    let text: String
    let isTerm: Bool   // true = original term, false = translation
}

struct MemoryGameLessonView: View {
    @EnvironmentObject var authViewModel: AuthViewModel

    let lesson: Lesson

    @State private var cards: [MemoryCard] = []
    @State private var selectedIndices: [Int] = []
    @State private var matchedPairIDs: Set<UUID> = []
    @State private var isCompleted: Bool = false

    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        VStack(spacing: 16) {
            Text(lesson.title)
                .font(.title2.bold())
                .padding(.top, 12)

            Text("Tap to flip and match each word with its translation.")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            if isCompleted {
                VStack(spacing: 12) {
                    Text("Great job! 🎉")
                        .font(.title.bold())

                    Text("You matched all pairs and earned \(lesson.xpReward) XP.")
                        .multilineTextAlignment(.center)
                }
                .padding(.top, 16)
            }

            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(cards.indices, id: \.self) { index in
                    let card = cards[index]
                    let isMatched = matchedPairIDs.contains(card.pairID)
                    let isSelected = selectedIndices.contains(index)

                    cardView(
                        text: card.text,
                        isFaceUp: isMatched || isSelected,
                        isMatched: isMatched
                    )
                    .onTapGesture {
                        handleTap(on: index)
                    }
                }
            }
            .padding(.horizontal)

            Spacer()
        }
        .onAppear {
            if cards.isEmpty {
                setupGame()
            }
        }
        .navigationTitle("Memory Game")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func cardView(text: String, isFaceUp: Bool, isMatched: Bool) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(isMatched ? Color.green.opacity(0.3) : Color.blue.opacity(isFaceUp ? 0.25 : 0.1))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.blue.opacity(0.4), lineWidth: 1)
                )

            if isFaceUp {
                Text(text)
                    .font(.headline)
                    .multilineTextAlignment(.center)
                    .padding()
            } else {
                Text("?")
                    .font(.title.bold())
                    .foregroundColor(.blue)
            }
        }
        .frame(height: 80)
        .animation(.easeInOut(duration: 0.2), value: isFaceUp)
    }

    private func setupGame() {
        var allCards: [MemoryCard] = []

        for vocab in lesson.cards {
            let pairID = UUID()

            let termCard = MemoryCard(
                pairID: pairID,
                text: vocab.term,
                isTerm: true
            )

            let translationCard = MemoryCard(
                pairID: pairID,
                text: vocab.translation,
                isTerm: false
            )

            allCards.append(termCard)
            allCards.append(translationCard)
        }

        cards = allCards.shuffled()
    }

    private func handleTap(on index: Int) {
        guard !isCompleted else { return }
        guard index >= 0 && index < cards.count else { return }

        let card = cards[index]
        let pairID = card.pairID

        if matchedPairIDs.contains(pairID) { return }
        if selectedIndices.contains(index) { return }

        selectedIndices.append(index)

        if selectedIndices.count == 2 {
            checkForMatch()
        }
    }

    private func checkForMatch() {
        guard selectedIndices.count == 2 else { return }

        let firstIndex = selectedIndices[0]
        let secondIndex = selectedIndices[1]

        let firstCard = cards[firstIndex]
        let secondCard = cards[secondIndex]

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
            if firstCard.pairID == secondCard.pairID,
               firstCard.isTerm != secondCard.isTerm {
                self.matchedPairIDs.insert(firstCard.pairID)

                let totalPairs = lesson.cards.count
                if self.matchedPairIDs.count == totalPairs {
                    self.isCompleted = true
                    self.authViewModel.recordStudySession(xpGained: self.lesson.xpReward)
                }
            }

            self.selectedIndices.removeAll()
        }
    }
}
