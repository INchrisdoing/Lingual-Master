import Foundation

class LearningViewModel: ObservableObject {
    @Published var lessons: [Lesson] = []

    init() {
        loadSampleLessons()
    }

    private func loadSampleLessons() {
        // Normal lesson: greetings
        let basicGreetings = Lesson(
            id: "lesson_greetings_en_es",
            title: "Basic Greetings",
            description: "Learn how to greet people in Spanish.",
            xpReward: 10,
            cards: [
                VocabularyCard(
                    id: "card_hola",
                    term: "Hola",
                    translation: "Hello",
                    example: "Hola, ¿cómo estás?"
                ),
                VocabularyCard(
                    id: "card_buenos_dias",
                    term: "Buenos días",
                    translation: "Good morning",
                    example: "Buenos días, señor."
                ),
                VocabularyCard(
                    id: "card_buenas_noches",
                    term: "Buenas noches",
                    translation: "Good night",
                    example: "Buenas noches, que descanses."
                )
            ],
            isMemoryGame: false
        )

        // Normal lesson: basic phrases
        let basicPhrases = Lesson(
            id: "lesson_basic_phrases",
            title: "Basic Phrases",
            description: "Common phrases for everyday situations.",
            xpReward: 15,
            cards: [
                VocabularyCard(
                    id: "card_por_favor",
                    term: "Por favor",
                    translation: "Please",
                    example: "Una mesa para dos, por favor."
                ),
                VocabularyCard(
                    id: "card_gracias",
                    term: "Gracias",
                    translation: "Thank you",
                    example: "Muchas gracias por tu ayuda."
                ),
                VocabularyCard(
                    id: "card_de_nada",
                    term: "De nada",
                    translation: "You're welcome",
                    example: "—Gracias. —De nada."
                )
            ],
            isMemoryGame: false
        )

        // Memory-game lesson: colors
        let colorMatch = Lesson(
            id: "lesson_memory_colors",
            title: "Color Match",
            description: "Match each color with its Spanish name.",
            xpReward: 20,
            cards: [
                VocabularyCard(
                    id: "color_red",
                    term: "Red",
                    translation: "Rojo",
                    example: "The apple is red. / La manzana es roja."
                ),
                VocabularyCard(
                    id: "color_blue",
                    term: "Blue",
                    translation: "Azul",
                    example: "The sky is blue. / El cielo es azul."
                ),
                VocabularyCard(
                    id: "color_green",
                    term: "Green",
                    translation: "Verde",
                    example: "The grass is green. / La hierba es verde."
                ),
                VocabularyCard(
                    id: "color_yellow",
                    term: "Yellow",
                    translation: "Amarillo",
                    example: "The sun is yellow. / El sol es amarillo."
                )
            ],
            isMemoryGame: true
        )

        self.lessons = [basicGreetings, basicPhrases, colorMatch]
    }
}
