import SwiftUI

struct QuizView: View {
    @StateObject private var viewModel = QuizViewModel()
    @State private var slideDirection: Edge = .trailing

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                if viewModel.showResults {
                    resultsView
                } else {
                    quizStepsView
                }
            }
            .padding()
        }
        .navigationTitle("智能推荐")
    }

    // MARK: - Quiz Steps

    private var quizStepsView: some View {
        VStack(spacing: 24) {
            SectionHeader(
                title: "找到最适合你的注册地",
                subtitle: "回答4个问题，获取个性化推荐",
                icon: "\u{2728}"
            )

            // Progress bar
            VStack(spacing: 8) {
                ProgressView(value: viewModel.progress)
                    .tint(ThemeManager.accentColor)
                    .animation(.smooth, value: viewModel.progress)
                Text("步骤 \(viewModel.currentStep) / 4")
                    .font(.caption)
                    .foregroundColor(Color.secondary)
                    .accessibilityValue("第\(viewModel.currentStep)步")
            }

            // Step content with slide transition
            Group {
                switch viewModel.currentStep {
                case 1:
                    stepView(title: "你的主要业务类型是？") { purposeOptions }
                        .accessibilityLabel("问题一：你的主要业务类型是？")
                case 2:
                    stepView(title: "你的预算范围是？") { budgetOptions }
                        .accessibilityLabel("问题二：你的预算范围是？")
                case 3:
                    stepView(title: "你最看重什么？") { priorityOptions }
                        .accessibilityLabel("问题三：你最看重什么？")
                case 4:
                    stepView(title: "你的目标市场在哪里？") { marketOptions }
                        .accessibilityLabel("问题四：你的目标市场在哪里？")
                default:
                    EmptyView()
                }
            }
            .id(viewModel.currentStep)
            .transition(.asymmetric(
                insertion: .move(edge: .trailing).combined(with: .opacity),
                removal: .move(edge: .leading).combined(with: .opacity)
            ))

            // Next button
            Button {
                withAnimation(.smooth) {
                    viewModel.nextStep()
                    if viewModel.showResults {
                        Haptics.success()
                    }
                }
            } label: {
                Text(viewModel.currentStep == 4 ? "查看推荐" : "下一步")
                    .font(.headline)
                    .foregroundColor(Color.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        viewModel.canProceed()
                            ? ThemeManager.accentColor
                            : Color.gray
                    )
                    .cornerRadius(12)
            }
            .disabled(!viewModel.canProceed())
            .accessibilityLabel(viewModel.currentStep == 4 ? "查看推荐结果" : "下一步")
        }
    }

    private func stepView<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)
                .fontWeight(.bold)
            content()
        }
    }

    @ViewBuilder
    private var purposeOptions: some View {
        let icons = ["\u{1F6D2}", "\u{1F4BB}", "\u{1F4C8}", "\u{20BF}", "\u{1F6A2}", "\u{1F4B0}"]
        ForEach(Array(QuizPurpose.allCases.enumerated()), id: \.element) { index, purpose in
            optionButton(
                label: "\(icons[index]) \(purpose.rawValue)",
                isSelected: viewModel.selectedPurpose == purpose
            ) {
                Haptics.selection()
                viewModel.selectedPurpose = purpose
            }
            .accessibilityLabel(purpose.rawValue)
            .accessibilityHint("点击选择")
        }
    }

    @ViewBuilder
    private var budgetOptions: some View {
        let icons = ["\u{1F4B5}", "\u{1F4B0}", "\u{1F4B3}", "\u{1F48E}"]
        ForEach(Array(QuizBudget.allCases.enumerated()), id: \.element) { index, budget in
            optionButton(
                label: "\(icons[index]) \(budget.rawValue)",
                isSelected: viewModel.selectedBudget == budget
            ) {
                Haptics.selection()
                viewModel.selectedBudget = budget
            }
            .accessibilityLabel(budget.rawValue)
            .accessibilityHint("点击选择")
        }
    }

    @ViewBuilder
    private var priorityOptions: some View {
        let icons = ["\u{1F4B0}", "\u{1F512}", "\u{1F3E6}", "\u{2B50}", "\u{26A1}"]
        ForEach(Array(QuizPriority.allCases.enumerated()), id: \.element) { index, priority in
            optionButton(
                label: "\(icons[index]) \(priority.rawValue)",
                isSelected: viewModel.selectedPriority == priority
            ) {
                Haptics.selection()
                viewModel.selectedPriority = priority
            }
            .accessibilityLabel(priority.rawValue)
            .accessibilityHint("点击选择")
        }
    }

    @ViewBuilder
    private var marketOptions: some View {
        let icons = ["\u{1F30D}", "\u{1F1FA}\u{1F1F8}", "\u{1F1EA}\u{1F1FA}", "\u{1F30F}", "\u{1F1E8}\u{1F1F3}"]
        ForEach(Array(QuizMarket.allCases.enumerated()), id: \.element) { index, market in
            optionButton(
                label: "\(icons[index]) \(market.rawValue)",
                isSelected: viewModel.selectedMarket == market
            ) {
                Haptics.selection()
                viewModel.selectedMarket = market
            }
            .accessibilityLabel(market.rawValue)
            .accessibilityHint("点击选择")
        }
    }

    private func optionButton(label: String, isSelected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack {
                Text(label)
                    .font(.subheadline)
                Spacer()
                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(ThemeManager.accentColor)
                }
            }
            .padding()
            .background(
                isSelected
                    ? ThemeManager.accentColor.opacity(0.1)
                    : Color(.systemGray6)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(
                        isSelected ? ThemeManager.accentColor : Color.clear,
                        lineWidth: 2
                    )
            )
            .cornerRadius(12)
        }
        .buttonStyle(.plain)
    }

    // MARK: - Results View

    private var resultsView: some View {
        VStack(spacing: 20) {
            SectionHeader(
                title: "推荐结果",
                subtitle: "根据你的需求，这些地区最适合你",
                icon: "\u{1F3AF}"
            )

            let medals = ["\u{1F947}", "\u{1F948}", "\u{1F949}"]
            ForEach(Array(viewModel.results.enumerated()), id: \.element.id) { index, result in
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text(medals[index])
                            .font(.title)
                        VStack(alignment: .leading, spacing: 4) {
                            Text("\(result.region.flag) \(result.region.name)")
                                .font(.headline)
                                .fontWeight(.bold)
                            Text(result.region.tag)
                                .font(.caption)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 2)
                                .background(ThemeManager.hexColor(result.region.tagColor).opacity(0.15))
                                .foregroundColor(ThemeManager.hexColor(result.region.tagColor))
                                .cornerRadius(8)
                        }
                        Spacer()
                        VStack(alignment: .trailing) {
                            Text("\(result.score)分")
                                .font(.title3)
                                .fontWeight(.bold)
                                .foregroundColor(ThemeManager.accentColor)
                        }
                    }

                    Text("推荐理由: \(result.reason)")
                        .font(.subheadline)
                        .foregroundColor(Color.secondary)

                    HStack {
                        Label("注册 \(result.region.registrationFeeDisplay)", systemImage: "dollarsign.circle")
                        Spacer()
                        Label("年费 \(result.region.annualFeeDisplay)", systemImage: "calendar")
                        Spacer()
                        Label(result.region.corporateTax, systemImage: "percent")
                    }
                    .font(.caption)
                    .foregroundColor(Color.secondary)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(16)
                .scrollAppear(delay: Double(index) * 0.2)
                .accessibilityElement(children: .combine)
                .accessibilityLabel("第\(index + 1)名: \(result.region.name), \(result.score)分, \(result.reason)")
            }

            ShareLink(item: quizShareText) {
                Label("分享推荐结果", systemImage: "square.and.arrow.up")
                    .font(.headline)
                    .foregroundColor(ThemeManager.accentColor)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(ThemeManager.accentColor.opacity(0.1))
                    .cornerRadius(12)
            }

            Button {
                withAnimation(.smooth) {
                    viewModel.restart()
                }
            } label: {
                Label("重新测试", systemImage: "arrow.counterclockwise")
                    .font(.headline)
                    .foregroundColor(Color.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(ThemeManager.accentColor)
                    .cornerRadius(12)
            }
        }
    }

    private var quizShareText: String {
        var text = "\u{1F4CA} OffshoreHub 智能推荐结果\n\n"
        let medals = ["\u{1F947}", "\u{1F948}", "\u{1F949}"]
        for (index, result) in viewModel.results.enumerated() {
            text += "\(medals[index]) \(result.region.flag) \(result.region.name) \u{2014} \(result.score)分\n"
            text += "   \(result.reason)\n\n"
        }
        text += "\u{1F4A1} 下载 OffshoreHub 获取你的个性化推荐"
        return text
    }
}
