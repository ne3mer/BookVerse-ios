import Foundation

struct DiscussionComment: Identifiable {
    let id: UUID
    let userName: String
    let text: String
    let emojiReactions: [String: Int] // e.g. ["🔥": 3, "💡": 5]
    let timestamp: Date
}
