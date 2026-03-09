import SwiftUI

struct RegionDetailSheet: View {
    let region: Region

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: DS.Spacing.xxl) {
                    // Header
                    HStack(spacing: DS.Spacing.md) {
                        Text(region.flag)
                            .font(.system(size: 48))
                        VStack(alignment: .leading, spacing: DS.Spacing.xs) {
                            Text(region.name)
                                .font(.title2.bold())
                            Text(region.tag)
                                .font(.caption.bold())
                                .padding(.horizontal, DS.Spacing.sm)
                                .padding(.vertical, DS.Spacing.xs)
                                .background(ThemeManager.hexColor(region.tagColor).opacity(0.15))
                                .foregroundColor(ThemeManager.hexColor(region.tagColor))
                                .clipShape(Capsule())
                        }
                    }
                    .scrollAppear(delay: 0)

                    // Key metrics
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: DS.Spacing.md) {
                        metricCard(icon: "dollarsign.circle", title: "注册费", value: region.registrationFeeDisplay)
                        metricCard(icon: "calendar", title: "年维护费", value: region.annualFeeDisplay)
                        metricCard(icon: "percent", title: "企业税率", value: region.corporateTax)
                        metricCard(icon: "clock", title: "注册时间", value: region.registrationTime)
                        metricCard(icon: "lock.fill", title: "隐私保护", value: region.privacy.rawValue)
                        metricCard(icon: "building.columns", title: "银行开户", value: region.banking.rawValue)
                    }
                    .scrollAppear(delay: 0.1)

                    // Features
                    VStack(alignment: .leading, spacing: DS.Spacing.sm) {
                        Text("核心特点")
                            .font(.headline)
                            .accessibilityAddTraits(.isHeader)
                        ForEach(region.features, id: \.self) { feature in
                            HStack(spacing: DS.Spacing.sm) {
                                Image(systemName: "star.fill")
                                    .font(.caption2)
                                    .foregroundStyle(.orange)
                                Text(feature)
                                    .font(.subheadline)
                            }
                        }
                    }
                    .scrollAppear(delay: 0.2)

                    // Suitable for
                    VStack(alignment: .leading, spacing: DS.Spacing.sm) {
                        Text("适合场景")
                            .font(.headline)
                            .accessibilityAddTraits(.isHeader)
                        FlowLayout(spacing: DS.Spacing.sm) {
                            ForEach(region.suitableFor, id: \.self) { use in
                                StatusBadge(text: use, color: ThemeManager.accentColor)
                            }
                        }
                    }
                    .scrollAppear(delay: 0.3)

                    // Pros
                    VStack(alignment: .leading, spacing: DS.Spacing.sm) {
                        Text("优势")
                            .font(.headline)
                            .foregroundStyle(.green)
                            .accessibilityAddTraits(.isHeader)
                        ForEach(region.pros, id: \.self) { pro in
                            HStack(spacing: DS.Spacing.sm) {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundStyle(.green)
                                    .font(.caption)
                                Text(pro).font(.subheadline)
                            }
                        }
                    }
                    .scrollAppear(delay: 0.4)

                    // Cons
                    VStack(alignment: .leading, spacing: DS.Spacing.sm) {
                        Text("劣势")
                            .font(.headline)
                            .foregroundStyle(.red)
                            .accessibilityAddTraits(.isHeader)
                        ForEach(region.cons, id: \.self) { con in
                            HStack(spacing: DS.Spacing.sm) {
                                Image(systemName: "exclamationmark.triangle.fill")
                                    .foregroundStyle(.red)
                                    .font(.caption)
                                Text(con).font(.subheadline)
                            }
                        }
                    }
                    .scrollAppear(delay: 0.5)
                }
                .padding(DS.Spacing.xxl)
            }
            .navigationTitle(region.name)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("完成") { }
                }
            }
        }
        .presentationDetents([.large])
    }

    private func metricCard(icon: String, title: String, value: String) -> some View {
        VStack(spacing: DS.Spacing.sm) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(ThemeManager.accentColor)
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.subheadline.bold())
        }
        .frame(maxWidth: .infinity)
        .cardStyle(padding: DS.Spacing.md, radius: DS.Radius.md)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(title): \(value)")
    }
}
