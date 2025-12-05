import Foundation

class MockDataService {
    static let shared = MockDataService()
    
    let books: [Book] = [
        Book(id: UUID(), title: "The Midnight Library", author: "Matt Haig", genres: ["Fiction", "Fantasy"], coverImageName: "book1"),
        Book(id: UUID(), title: "Atomic Habits", author: "James Clear", genres: ["Self-Help", "Productivity"], coverImageName: "book2"),
        Book(id: UUID(), title: "Project Hail Mary", author: "Andy Weir", genres: ["Sci-Fi", "Space"], coverImageName: "book3"),
        Book(id: UUID(), title: "Sapiens", author: "Yuval Noah Harari", genres: ["History", "Non-fiction"], coverImageName: "book4")
    ]
    
    let currentUser = UserProfile(
        id: UUID(),
        name: "Alex Reader",
        bio: "Exploring the universe one page at a time.",
        totalSummaries: 12,
        totalStarsReceived: 450,
        favoriteGenres: ["Sci-Fi": 0.4, "Philosophy": 0.3, "Fiction": 0.3],
        identityLabel: "Dreamer"
    )
    
    var summaries: [Summary] = []
    
    init() {
        summaries = [
            Summary(
                id: UUID(),
                book: books[0],
                tldr: "A library between life and death where you can try out all the lives you never lived. Ultimately about regret and self-acceptance.",
                keyIdeas: [
                    "Regrets are just perspective.",
                    "You don't need to understand life to live it.",
                    "Small choices can lead to vastly different outcomes."
                ],
                deepDive: "Nora Seed finds herself in the Midnight Library, a place between life and death. The librarian, Mrs. Elm, guides her through books that are portals to her alternate lives. She tries being a rock star, a glaciologist, an Olympian. In each life, she finds something missing. The core message is that there is no 'perfect' life, and the one we have is worth fighting for because of its potential.",
                moodEmoji: "✨",
                popularityScore: 95,
                authorId: UUID()
            ),
            Summary(
                id: UUID(),
                book: books[1],
                tldr: "Small changes, remarkable results. Focus on systems, not goals.",
                keyIdeas: [
                    "1% better every day.",
                    "Identity-based habits.",
                    "The 4 laws of behavior change."
                ],
                deepDive: "James Clear argues that habits are the compound interest of self-improvement. He breaks down habit formation into a loop: Cue, Craving, Response, Reward. By optimizing each step (Make it Obvious, Attractive, Easy, Satisfying), you can build good habits and break bad ones.",
                moodEmoji: "🚀",
                popularityScore: 88,
                authorId: UUID()
            )
        ]
    }
    
    func getComments(for summaryId: UUID) -> [DiscussionComment] {
        return [
            DiscussionComment(id: UUID(), userName: "BookWorm99", text: "This summary totally changed how I see this book!", emojiReactions: ["🔥": 2], timestamp: Date().addingTimeInterval(-3600)),
            DiscussionComment(id: UUID(), userName: "SciFiFan", text: "Great insights on the ending.", emojiReactions: ["💡": 5], timestamp: Date().addingTimeInterval(-7200))
        ]
    }
}
