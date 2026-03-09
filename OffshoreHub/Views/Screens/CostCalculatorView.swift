import SwiftUI
import Charts

struct CostCalculatorView: View {
    @StateObject private var viewModel = CalculatorViewModel()

    private var shareText: String {
        var text = "离岸公司5年成本对比:\n"
        for item in viewModel.costData {
            text += "\(item.flag) \(item.regionName): $\(item.fiveYearTotal) (注册 $\(item.registrationFee) + 年费 $\(item.annualFee))\n"
        }
        text += "\n— 来自 离岸通 OffshoreHub"
        return text
    }

    var body: some View {
        VStack(spacing: 16) {
            SectionHeader(
                title: "5年成本计算器",
                subtitle: "选择1-4个地区，对比5年总费用",
                icon: "\u{1F4B0}"
            )

            // Region selection toggles
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(AppData.regions) { region in
                        let isSelected = viewModel.isSelected(region.id)
                        Button {
                            Haptics.selection()
                            withAnimation(.smooth) {
                                viewModel.toggleRegion(region.id)
                            }
                        } label: {
                            HStack(spacing: 4) {
                                Text(region.flag)
                                    .font(.caption)
                                Text(String(region.name.prefix(3)))
                                    .font(.caption)
                                    .lineLimit(1)
                            }
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(
                                isSelected
                                    ? ThemeManager.accentColor
                                    : Color(.systemGray5)
                            )
                            .foregroundColor(
                                isSelected
                                    ? Color.white
                                    : Color.primary
                            )
                            .cornerRadius(16)
                            .scaleEffect(isSelected ? 1.05 : 1.0)
                            .animation(.smooth, value: isSelected)
                        }
                        .accessibilityLabel("\(region.name) \(isSelected ? "已选中" : "未选中")")
                    }
                }
                .padding(.horizontal)
            }

            // Bar Chart
            if !viewModel.costData.isEmpty {
                Chart(viewModel.costData) { item in
                    BarMark(
                        x: .value("地区", "\(item.flag) \(item.regionName)"),
                        y: .value("费用", item.fiveYearTotal)
                    )
                    .foregroundStyle(ThemeManager.accentColor.gradient)
                    .annotation(position: .top) {
                        Text("$\(item.fiveYearTotal)")
                            .font(.caption2)
                            .fontWeight(.semibold)
                            .contentTransition(.numericText())
                    }
                }
                .frame(height: 220)
                .padding(.horizontal)
                .chartYAxis {
                    AxisMarks(position: .leading) { value in
                        AxisValueLabel {
                            if let intValue = value.as(Int.self) {
                                Text("$\(intValue / 1000)k")
                                    .font(.caption2)
                            }
                        }
                    }
                }
                .animation(.smooth, value: viewModel.costData.map(\.id))
                .accessibilityLabel("五年成本对比图")
            }

            // Detail cards
            VStack(spacing: 8) {
                ForEach(viewModel.costData) { item in
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("\(item.flag) \(item.regionName)")
                                .font(.subheadline)
                                .fontWeight(.semibold)
                            Text("注册费 $\(item.registrationFee) + 年费 $\(item.annualFee)")
                                .font(.caption)
                                .foregroundColor(Color.secondary)
                        }
                        Spacer()
                        VStack(alignment: .trailing, spacing: 4) {
                            Text("$\(item.fiveYearTotal)")
                                .font(.headline)
                                .fontWeight(.bold)
                                .foregroundColor(ThemeManager.accentColor)
                                .contentTransition(.numericText())
                            Text("5年总计")
                                .font(.caption2)
                                .foregroundColor(Color.secondary)
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                }
            }
            .padding(.horizontal)
            .animation(.smooth, value: viewModel.costData.map(\.id))

            // Share button
            if !viewModel.costData.isEmpty {
                ShareLink(item: shareText) {
                    Label("分享对比结果", systemImage: "square.and.arrow.up")
                        .font(.subheadline.weight(.medium))
                        .foregroundColor(ThemeManager.accentColor)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 10)
                        .background(ThemeManager.accentColor.opacity(0.1))
                        .cornerRadius(20)
                }
                .accessibilityLabel("分享成本对比结果")
            }
        }
    }
}
