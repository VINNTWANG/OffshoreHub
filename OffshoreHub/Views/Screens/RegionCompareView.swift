import SwiftUI

struct RegionCompareView: View {
    @StateObject private var viewModel = CompareViewModel()
    @EnvironmentObject var favoritesManager: FavoritesManager
    @State private var selectedRegion: Region?
    @State private var searchText: String = ""

    private var displayedRegions: [Region] {
        let filtered = viewModel.filteredRegions
        if searchText.isEmpty {
            return filtered
        }
        return filtered.filter {
            $0.name.localizedCaseInsensitiveContains(searchText) ||
            $0.tag.localizedCaseInsensitiveContains(searchText) ||
            $0.suitableFor.contains(where: { $0.localizedCaseInsensitiveContains(searchText) })
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            // Filter bar
            FilterBar(
                options: RegionGroup.allCases.map { (label: $0.rawValue, value: $0) },
                selected: $viewModel.selectedGroup
            )
            .padding(.vertical, 8)
            .accessibilityLabel("筛选地区分组")

            // Search bar
            HStack(spacing: DS.Spacing.sm) {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(.secondary)
                TextField("搜索地区...", text: $searchText)
                    .textFieldStyle(.plain)
                if !searchText.isEmpty {
                    Button {
                        withAnimation(.quick) { searchText = "" }
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .padding(DS.Spacing.md)
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: DS.Radius.sm))
            .padding(.horizontal)
            .padding(.bottom, 8)
            .accessibilityLabel("搜索地区")

            if displayedRegions.isEmpty {
                Spacer()
                EmptyStateView(
                    icon: "globe",
                    title: "未找到匹配地区",
                    message: "试试其他关键词或筛选条件",
                    actionTitle: "清除搜索",
                    action: {
                        withAnimation(.smooth) {
                            searchText = ""
                            viewModel.selectedGroup = .all
                        }
                    }
                )
                Spacer()
            } else {
                List {
                    ForEach(Array(displayedRegions.enumerated()), id: \.element.id) { index, region in
                        regionCard(region)
                            .listRowInsets(EdgeInsets(top: 4, leading: 16, bottom: 4, trailing: 16))
                            .listRowSeparator(.hidden)
                            .onTapGesture {
                                selectedRegion = region
                            }
                            .scrollAppear(delay: Double(index) * 0.05)
                            .accessibilityLabel("\(region.flag) \(region.name), \(region.tag)")
                            .accessibilityHint("点击查看详情")
                    }
                }
                .listStyle(.plain)
            }
        }
        .sheet(item: $selectedRegion) { region in
            RegionDetailSheet(region: region)
        }
    }

    private func regionCard(_ region: Region) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            // Header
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
                Button {
                    withAnimation(.smooth) {
                        favoritesManager.toggleFavorite(region.id)
                        Haptics.light()
                    }
                } label: {
                    Image(systemName: favoritesManager.isFavorite(region.id) ? "heart.fill" : "heart")
                        .foregroundColor(favoritesManager.isFavorite(region.id) ? .red : Color.secondary)
                        .font(.body)
                }
                .buttonStyle(.plain)
            }

            // Stats grid
            HStack(spacing: 12) {
                statBadge(label: "注册", value: region.registrationFeeDisplay)
                statBadge(label: "年费", value: region.annualFeeDisplay)
                statBadge(label: "税率", value: region.corporateTax)
            }

            HStack(spacing: 12) {
                privacyBadge(region.privacy)
                bankingBadge(region.banking)
                HStack(spacing: 4) {
                    Image(systemName: "clock")
                        .font(.caption2)
                    Text(region.registrationTime)
                        .font(.caption)
                }
                .foregroundColor(Color.secondary)
            }

            // Suitable for tags
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 6) {
                    ForEach(region.suitableFor, id: \.self) { use in
                        Text(use)
                            .font(.caption2)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(ThemeManager.accentColor.opacity(0.1))
                            .foregroundColor(ThemeManager.accentColor)
                            .cornerRadius(8)
                    }
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }

    private func statBadge(label: String, value: String) -> some View {
        VStack(spacing: 2) {
            Text(label)
                .font(.caption2)
                .foregroundColor(Color.secondary)
            Text(value)
                .font(.caption)
                .fontWeight(.semibold)
        }
    }

    private func privacyBadge(_ level: PrivacyLevel) -> some View {
        HStack(spacing: 4) {
            Image(systemName: "lock.fill")
                .font(.caption2)
            Text(level.rawValue)
                .font(.caption)
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 3)
        .background(privacyColor(level).opacity(0.15))
        .foregroundColor(privacyColor(level))
        .cornerRadius(8)
    }

    private func bankingBadge(_ difficulty: BankingDifficulty) -> some View {
        HStack(spacing: 4) {
            Image(systemName: "building.columns")
                .font(.caption2)
            Text(difficulty.rawValue)
                .font(.caption)
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 3)
        .background(bankingColor(difficulty).opacity(0.15))
        .foregroundColor(bankingColor(difficulty))
        .cornerRadius(8)
    }

    private func privacyColor(_ level: PrivacyLevel) -> Color {
        switch level {
        case .veryHigh: return Color.green
        case .high: return Color.blue
        case .medium: return Color.orange
        }
    }

    private func bankingColor(_ difficulty: BankingDifficulty) -> Color {
        switch difficulty {
        case .easy: return Color.green
        case .medium: return Color.orange
        case .hard: return Color.red
        }
    }
}
