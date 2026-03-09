import SwiftUI

struct FAQListView: View {
    let faqs: [FAQ]
    @State private var expandedID: UUID?
    @State private var searchText = ""

    private var filteredItems: [FAQ] {
        searchText.isEmpty ? faqs : faqs.filter {
            $0.question.localizedCaseInsensitiveContains(searchText) ||
            $0.answer.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        VStack(spacing: DS.Spacing.md) {
            HStack(spacing: DS.Spacing.sm) {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(.secondary)
                TextField("搜索问题...", text: $searchText)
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
            .accessibilityLabel("搜索常见问题")

            if filteredItems.isEmpty {
                EmptyStateView(
                    icon: "questionmark.circle",
                    title: "未找到相关问题",
                    message: "试试其他关键词"
                )
                .padding(.vertical, DS.Spacing.xxl)
            } else {
                ForEach(Array(filteredItems.enumerated()), id: \.element.id) { index, item in
                    DisclosureGroup(
                        isExpanded: Binding(
                            get: { expandedID == item.id },
                            set: { newVal in
                                withAnimation(.smooth) { expandedID = newVal ? item.id : nil }
                                if newVal { Haptics.light() }
                            }
                        )
                    ) {
                        Text(item.answer)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .padding(.top, DS.Spacing.sm)
                    } label: {
                        Text(item.question)
                            .font(.body.weight(.semibold))
                            .foregroundStyle(.primary)
                    }
                    .padding(DS.Spacing.lg)
                    .background(Color(.secondarySystemGroupedBackground))
                    .clipShape(RoundedRectangle(cornerRadius: DS.Radius.md))
                    .scrollAppear(delay: Double(index) * 0.05)
                    .accessibilityLabel(item.question)
                    .accessibilityHint("点击展开答案")
                }
            }
        }
    }
}
