import SwiftUI

struct CTAView: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("\u{1F680}")
                .font(.system(size: 48))

            Text("开始你的离岸之旅")
                .font(.title2)
                .fontWeight(.bold)

            Text("使用智能推荐工具，找到最适合你的注册地")
                .font(.subheadline)
                .foregroundColor(Color.secondary)
                .multilineTextAlignment(.center)

            HStack(spacing: 12) {
                Label("12个注册地", systemImage: "globe")
                Label("费用透明", systemImage: "dollarsign.circle")
                Label("一键对比", systemImage: "chart.bar")
            }
            .font(.caption)
            .foregroundColor(ThemeManager.accentColor)
        }
        .padding(24)
        .frame(maxWidth: .infinity)
        .background(ThemeManager.accentColor.opacity(0.05))
        .cornerRadius(20)
        .padding(.horizontal)
        .padding(.bottom, 32)
    }
}
