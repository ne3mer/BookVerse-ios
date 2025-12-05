import Foundation

struct UserProfile: Identifiable {
    let id: UUID
    let name: String
    let bio: String
    let totalSummaries: Int
    let totalStarsReceived: Int
    let favoriteGenres: [String: Double]
    let identityLabel: String // e.g. "Thinker"
}
