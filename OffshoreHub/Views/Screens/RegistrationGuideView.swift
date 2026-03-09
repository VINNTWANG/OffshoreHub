import SwiftUI

struct RegistrationGuideView: View {
    private let steps: [(number: Int, title: String, description: String, icon: String)] = [
        (1, "选择注册地", "根据业务需求、税务规划、银行开户难度选择", "mappin.circle.fill"),
        (2, "准备文件", "护照、地址证明、业务说明等", "doc.text.fill"),
        (3, "选择代理", "比较价格和服务，选择靠谱代理", "person.fill.checkmark"),
        (4, "提交申请", "填写表格、支付费用、等待审批", "paperplane.fill"),
        (5, "获得证书", "收到注册证书、章程等文件", "checkmark.seal.fill"),
        (6, "银行开户", "选择银行、提交材料、完成开户", "building.columns.fill")
    ]

    var body: some View {
        VStack(spacing: 16) {
            SectionHeader(
                title: "注册流程",
                subtitle: "6步完成离岸公司注册",
                icon: "\u{1F4CB}"
            )

            VStack(spacing: 0) {
                ForEach(Array(steps.enumerated()), id: \.element.number) { index, step in
                    HStack(alignment: .top, spacing: 16) {
                        // Timeline
                        VStack(spacing: 0) {
                            ZStack {
                                Circle()
                                    .fill(ThemeManager.accentColor)
                                    .frame(width: 36, height: 36)
                                Text("\(step.number)")
                                    .font(.subheadline)
                                    .fontWeight(.bold)
                                    .foregroundColor(Color.white)
                            }

                            if index < steps.count - 1 {
                                Rectangle()
                                    .fill(ThemeManager.accentColor.opacity(0.3))
                                    .frame(width: 2, height: 50)
                            }
                        }

                        // Content
                        VStack(alignment: .leading, spacing: 6) {
                            HStack(spacing: 8) {
                                Image(systemName: step.icon)
                                    .foregroundColor(ThemeManager.accentColor)
                                Text(step.title)
                                    .font(.subheadline)
                                    .fontWeight(.bold)
                            }
                            Text(step.description)
                                .font(.caption)
                                .foregroundColor(Color.secondary)
                        }
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color(.systemGray6))
                        .cornerRadius(12)

                        Spacer()
                    }
                }
            }
            .padding(.horizontal)
        }
    }
}
