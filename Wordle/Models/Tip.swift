import SwiftUI

enum TipCategory: String, CaseIterable, Identifiable {
    case emotional     = "Emotional Support"
    case physical      = "Physical Help"
    case selfCare      = "Your Self-Care"
    case watchFor      = "When to Seek Help"
    case bonding       = "Baby Bonding"
    case communication = "Communication"

    var id: String { rawValue }

    var systemImage: String {
        switch self {
        case .emotional:     return "heart.fill"
        case .physical:      return "hands.sparkles.fill"
        case .selfCare:      return "figure.mind.and.body"
        case .watchFor:      return "cross.circle.fill"
        case .bonding:       return "figure.2.and.child.holdinghands"
        case .communication: return "bubble.left.and.bubble.right.fill"
        }
    }

    var color: Color {
        switch self {
        case .emotional:     return Color("deepRose")
        case .physical:      return Color("softSage")
        case .selfCare:      return Color("warmAmber")
        case .watchFor:      return Color("gentleBlue")
        case .bonding:       return Color("deepRose")
        case .communication: return Color("softSage")
        }
    }
}

struct Tip: Identifiable {
    let id = UUID()
    let title: String
    let body: String
    let category: TipCategory
    let postpartumWeeks: [Int]

    init(title: String, body: String, category: TipCategory, weeks: [Int] = []) {
        self.title = title
        self.body = body
        self.category = category
        self.postpartumWeeks = weeks
    }
}
