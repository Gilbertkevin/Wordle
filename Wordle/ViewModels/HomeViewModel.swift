import Foundation
import Combine

final class HomeViewModel: ObservableObject {
    @Published private(set) var currentWeek: PostpartumWeek
    @Published private(set) var todaysTip: Tip

    private let appState: AppState
    private var cancellables = Set<AnyCancellable>()

    init(appState: AppState) {
        self.appState = appState
        let week = PostpartumContent.week(for: appState.weeksPostpartum)
        self.currentWeek = week
        self.todaysTip = HomeViewModel.pickTip(from: week.dadTips)

        appState.$babyBirthDate
            .sink { [weak self] _ in self?.refresh() }
            .store(in: &cancellables)
    }

    func refresh() {
        let week = PostpartumContent.week(for: appState.weeksPostpartum)
        currentWeek = week
        todaysTip = HomeViewModel.pickTip(from: week.dadTips)
    }

    private static func pickTip(from tips: [Tip]) -> Tip {
        guard !tips.isEmpty else { return TipContent.fallbackTip }
        let dayOfYear = Calendar.current.ordinality(of: .day, in: .year, for: Date()) ?? 1
        return tips[(dayOfYear - 1) % tips.count]
    }
}
