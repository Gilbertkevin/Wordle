import Foundation
import Combine

final class AppState: ObservableObject {
    @Published var babyBirthDate: Date? {
        didSet {
            if let date = babyBirthDate {
                UserDefaults.standard.set(date, forKey: Keys.babyBirthDate)
            } else {
                UserDefaults.standard.removeObject(forKey: Keys.babyBirthDate)
            }
        }
    }

    @Published var hasCompletedOnboarding: Bool {
        didSet {
            UserDefaults.standard.set(hasCompletedOnboarding, forKey: Keys.hasCompletedOnboarding)
        }
    }

    init() {
        self.babyBirthDate = UserDefaults.standard.object(forKey: Keys.babyBirthDate) as? Date
        self.hasCompletedOnboarding = UserDefaults.standard.bool(forKey: Keys.hasCompletedOnboarding)
    }

    var weeksPostpartum: Int {
        guard let birthDate = babyBirthDate else { return 1 }
        let days = Calendar.current.dateComponents([.day], from: birthDate, to: Date()).day ?? 0
        return max(1, (days / 7) + 1)
    }

    var daysSinceBirth: Int {
        guard let birthDate = babyBirthDate else { return 1 }
        return max(1, (Calendar.current.dateComponents([.day], from: birthDate, to: Date()).day ?? 0) + 1)
    }

    func reset() {
        babyBirthDate = nil
        hasCompletedOnboarding = false
    }

    private enum Keys {
        static let babyBirthDate = "babyBirthDate"
        static let hasCompletedOnboarding = "hasCompletedOnboarding"
    }
}
