import Foundation

struct PostpartumWeek: Identifiable {
    let id: Int
    let weekLabel: String
    let momExperiences: [String]
    let dadTips: [Tip]
    let emotionalFocus: String
    let physicalFocus: String
}
