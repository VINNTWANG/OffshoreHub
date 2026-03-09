import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject var favoritesManager: FavoritesManager
    @State private var selectedRegion: Region?

    var body: some View {
        Group {
            if favoritesManager.favoriteRegions.isEmpty {
                EmptyStateView(
                    icon: "heart.slash",
                    title: "暂无收藏",
                    message: "在「对比」页面点击心形图标收藏感兴趣的地区"
                )
            } else {
                List {
                    ForEach(Array(favoritesManager.favoriteRegions.enumerated()), id: \.element.id) { index, region in
                        favoriteCard(region)
                            .listRowInsets(EdgeInsets(top: 4, leading: 16, bottom: 4, trailing: 16))
                            .listRowSeparator(.hidden)
                            .onTapGesture { selectedRegion = region }
                            .scrollAppear(delay: Double(index) * 0.05)
                            .swipeActions(edge: .trailing) {
                                Button(role: .destructive) {
                                    withAnimation(.smooth) {
                                        favoritesManager.toggleFavorite(region.id)
                                        Haptics.light()
                                    }
                                } label: {
                                    Label("取消收藏", systemImage: "heart.slash")
                                }
                            }
                    }
                }
                .listStyle(.plain)
            }
        }
        .sheet(item: $selectedRegion) { region in
            RegionDetailSheet(region: region)
        }
    }

    private func favoriteCard(_ region: Region) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(region.flag)
                    .font(.title2)
                VStack(alignment: .leading, spacing: 2) {
                    Text(region.name)
                        .font(.headline)
                        .fontWeight(.bold)
                    Text(region.tag)
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(ThemeManager.hexColor(region.tagColor).opacity(0.15))
                        .foregroundColor(ThemeManager.hexColor(region.tagColor))
                        .cornerRadius(8)
                }
                Spacer()
                Image(systemName: "heart.fill")
                    .foregroundColor(.red)
            }

            HStack(spacing: 12) {
                VStack(spacing: 2) {
                    Text("注册")
                        .font(.caption2)
                        .foregroundColor(Color.secondary)
                    Text(region.registrationFeeDisplay)
                        .font(.caption)
                        .fontWeight(.semibold)
                }
                VStack(spacing: 2) {
                    Text("年费")
                        .font(.caption2)
                        .foregroundColor(Color.secondary)
                    Text(region.annualFeeDisplay)
                        .font(.caption)
                        .fontWeight(.semibold)
                }
                VStack(spacing: 2) {
                    Text("税率")
                        .font(.caption2)
                        .foregroundColor(Color.secondary)
                    Text(region.corporateTax)
                        .font(.caption)
                        .fontWeight(.semibold)
                }
                Spacer()
                Text(region.registrationTime)
                    .font(.caption)
                    .foregroundColor(Color.secondary)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(16)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(region.flag) \(region.name), \(region.tag)")
    }
}
