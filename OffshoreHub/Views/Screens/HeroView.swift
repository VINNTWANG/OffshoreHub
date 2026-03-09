import SwiftUI

struct HeroView: View {
    @State private var animatedRegionCount: Int = 0
    @State private var animatedAgentCount: Int = 0
    @State private var isAppeared = false

    var body: some View {
        VStack(spacing: 20) {
            // Animated globe
            Text("\u{1F30D}")
                .font(.system(size: 72))
                .scaleEffect(isAppeared ? 1.0 : 0.5)
                .opacity(isAppeared ? 1 : 0)
                .animation(.spring(duration: 0.6, bounce: 0.3), value: isAppeared)

            // Title with gradient
            VStack(spacing: 4) {
                Text("离岸通")
                    .font(.system(size: 36, weight: .heavy))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [ThemeManager.accentColor, ThemeManager.accentColor.opacity(0.7)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                Text("OffshoreHub")
                    .font(.title3.weight(.medium))
                    .foregroundColor(Color.secondary)
            }
            .scrollAppear(delay: 0.05)

            Text("全球离岸公司注册比较平台")
                .font(.body)
                .foregroundColor(Color.secondary)
                .scrollAppear(delay: 0.1)

            // Animated stats
            HStack(spacing: 32) {
                VStack(spacing: 4) {
                    Text("\(animatedRegionCount)")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(ThemeManager.accentColor)
                        .contentTransition(.numericText())
                    Text("注册地")
                        .font(.caption)
                        .foregroundColor(Color.secondary)
                }

                Rectangle()
                    .fill(Color.secondary.opacity(0.3))
                    .frame(width: 1, height: 40)

                VStack(spacing: 4) {
                    Text("\(animatedAgentCount)")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(ThemeManager.accentColor)
                        .contentTransition(.numericText())
                    Text("服务商")
                        .font(.caption)
                        .foregroundColor(Color.secondary)
                }

                Rectangle()
                    .fill(Color.secondary.opacity(0.3))
                    .frame(width: 1, height: 40)

                VStack(spacing: 4) {
                    Text("5年")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(ThemeManager.accentColor)
                    Text("成本对比")
                        .font(.caption)
                        .foregroundColor(Color.secondary)
                }
            }
            .scrollAppear(delay: 0.15)

            // Features pills
            Text("12个热门注册地 | 费用对比 | 智能推荐")
                .font(.subheadline)
                .foregroundColor(ThemeManager.accentColor)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(ThemeManager.accentColor.opacity(0.1))
                .cornerRadius(20)
                .scrollAppear(delay: 0.2)

            // Region flags row
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(AppData.regions) { region in
                        VStack(spacing: 4) {
                            Text(region.flag)
                                .font(.system(size: 28))
                            Text(String(region.name.prefix(2)))
                                .font(.caption2)
                                .foregroundColor(Color.secondary)
                        }
                        .frame(width: 50)
                    }
                }
                .padding(.horizontal)
            }
            .scrollAppear(delay: 0.25)
        }
        .padding(.vertical, 24)
        .onAppear {
            isAppeared = true
            // Animate counters
            animateCounter(to: 12, binding: $animatedRegionCount, duration: 0.8)
            animateCounter(to: 10, binding: $animatedAgentCount, duration: 1.0)
        }
    }

    private func animateCounter(to target: Int, binding: Binding<Int>, duration: Double) {
        let steps = target
        let interval = duration / Double(steps)
        for i in 1...steps {
            DispatchQueue.main.asyncAfter(deadline: .now() + interval * Double(i)) {
                withAnimation(.easeOut(duration: 0.1)) {
                    binding.wrappedValue = i
                }
            }
        }
    }
}
