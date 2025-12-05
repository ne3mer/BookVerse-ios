import Foundation

struct Summary: Identifiable {
    let id: UUID
    let book: Book
    let tldr: String
    let keyIdeas: [String]
    let deepDive: String
    let moodEmoji: String
    let popularityScore: Int
    let authorId: UUID
}
