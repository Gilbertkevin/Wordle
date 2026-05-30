import SwiftUI

struct BrowseView: View {
    private let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        NavigationStack {
            ZStack {
                Color.appBackground.ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Find tips by the kind of support you want to offer.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .padding(.horizontal, 16)
                            .padding(.top, 8)

                        LazyVGrid(columns: columns, spacing: 12) {
                            ForEach(TipCategory.allCases) { category in
                                NavigationLink(destination: CategoryTipsView(category: category)) {
                                    categoryCard(category)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.bottom, 24)
                    }
                }
            }
            .navigationTitle("Browse")
            .navigationBarTitleDisplayMode(.large)
        }
    }

    private func categoryCard(_ category: TipCategory) -> some View {
        let tipCount = TipContent.allTips.filter { $0.category == category }.count

        return VStack(spacing: 12) {
            Image(systemName: category.systemImage)
                .font(.title)
                .foregroundStyle(category.color)
                .frame(width: 56, height: 56)
                .background(category.color.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 14))

            VStack(spacing: 4) {
                Text(category.rawValue)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.primary)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                Text("\(tipCount) tip\(tipCount == 1 ? "" : "s")")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
        .padding(.horizontal, 12)
        .cardStyle()
    }
}

#Preview {
    BrowseView()
}
