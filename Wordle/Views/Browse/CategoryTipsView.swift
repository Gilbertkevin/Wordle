import SwiftUI

struct CategoryTipsView: View {
    let category: TipCategory

    private var tips: [Tip] {
        TipContent.allTips.filter { $0.category == category }
    }

    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    categoryHeader
                        .padding(.horizontal, 16)
                        .padding(.top, 8)

                    LazyVStack(spacing: 8) {
                        ForEach(tips) { tip in
                            TipRowView(tip: tip)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.bottom, 24)
                }
            }
        }
        .navigationTitle(category.rawValue)
        .navigationBarTitleDisplayMode(.large)
    }

    private var categoryHeader: some View {
        HStack(spacing: 12) {
            Image(systemName: category.systemImage)
                .font(.title2)
                .foregroundStyle(category.color)
                .frame(width: 44, height: 44)
                .background(category.color.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 10))

            VStack(alignment: .leading, spacing: 2) {
                Text(category.rawValue)
                    .font(.headline)
                    .foregroundStyle(.primary)
                Text("\(tips.count) tip\(tips.count == 1 ? "" : "s")")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer()
        }
        .padding(16)
        .cardStyle()
    }
}

#Preview {
    NavigationStack {
        CategoryTipsView(category: .emotional)
    }
}
