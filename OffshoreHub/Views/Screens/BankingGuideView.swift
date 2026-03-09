import SwiftUI

struct BankingGuideView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                SectionHeader(
                    title: "银行开户指南",
                    subtitle: "了解各地区银行开户难度和要求",
                    icon: "\u{1F3E6}"
                )

                // Easy section
                bankingSection(
                    title: "容易开户",
                    color: Color.green,
                    icon: "checkmark.circle.fill",
                    sectionIndex: 0,
                    banks: [
                        BankItem(flag: "\u{1F1FA}\u{1F1F8}", name: "Mercury / Relay", subtitle: "美国", desc: "线上申请，1-3天开户"),
                        BankItem(flag: "\u{1F1F8}\u{1F1EC}", name: "DBS / OCBC / UOB", subtitle: "新加坡本地银行", desc: "面签，1-2周开户"),
                        BankItem(flag: "\u{1F30D}", name: "Wise Business", subtitle: "多币种", desc: "线上申请，多币种账户")
                    ]
                )

                // Medium section
                bankingSection(
                    title: "中等难度",
                    color: Color.orange,
                    icon: "exclamationmark.circle.fill",
                    sectionIndex: 1,
                    banks: [
                        BankItem(flag: "\u{1F1ED}\u{1F1F0}", name: "汇丰 / 渣打 / 星展", subtitle: "香港银行", desc: "面签 + 业务证明"),
                        BankItem(flag: "\u{1F1E6}\u{1F1EA}", name: "迪拜银行", subtitle: "迪拜", desc: "本地办公地址，面签"),
                        BankItem(flag: "\u{1F1E8}\u{1F1ED}", name: "瑞士银行", subtitle: "瑞士", desc: "门槛高，最低存款要求")
                    ]
                )

                // Hard section
                bankingSection(
                    title: "较难开户",
                    color: Color.red,
                    icon: "xmark.circle.fill",
                    sectionIndex: 2,
                    banks: [
                        BankItem(flag: "\u{1F1FB}\u{1F1EC}", name: "BVI公司开户", subtitle: "BVI", desc: "审核严格，建议搭配新加坡/美国银行"),
                        BankItem(flag: "\u{1F1F0}\u{1F1FE}", name: "开曼公司开户", subtitle: "开曼", desc: "主要用于基金，建议搭配香港/新加坡银行")
                    ]
                )

                // Tips
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: "lightbulb.fill")
                            .foregroundColor(Color.yellow)
                        Text("开户小贴士")
                            .font(.headline)
                            .fontWeight(.bold)
                    }

                    let tips = [
                        "准备完整业务说明",
                        "提供真实业务证明",
                        "个人背景清白",
                        "首次存款 $5,000 - $10,000+",
                        "选择有经验的代理协助"
                    ]

                    ForEach(Array(tips.enumerated()), id: \.element) { index, tip in
                        HStack(alignment: .top, spacing: 8) {
                            Image(systemName: "checkmark")
                                .foregroundColor(ThemeManager.accentColor)
                                .font(.caption)
                                .padding(.top, 2)
                            Text(tip)
                                .font(.subheadline)
                        }
                        .scrollAppear(delay: Double(index) * 0.05)
                    }
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(16)
                .padding(.horizontal)
                .scrollAppear(delay: 0.3)
            }
            .padding(.bottom, 24)
        }
        .navigationTitle("银行开户")
    }

    private func bankingSection(title: String, color: Color, icon: String, sectionIndex: Int, banks: [BankItem]) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            // Color-coded section header
            HStack {
                Image(systemName: icon)
                    .foregroundColor(Color.white)
                Text(title)
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(Color.white)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(color)
            .cornerRadius(12)
            .padding(.horizontal)
            .scrollAppear(delay: Double(sectionIndex) * 0.1)

            ForEach(Array(banks.enumerated()), id: \.element.id) { bankIndex, bank in
                HStack(spacing: 12) {
                    Text(bank.flag)
                        .font(.title2)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(bank.name)
                            .font(.subheadline)
                            .fontWeight(.semibold)
                        Text(bank.subtitle)
                            .font(.caption)
                            .foregroundColor(Color.secondary)
                        Text(bank.desc)
                            .font(.caption)
                            .foregroundColor(color)
                    }
                    Spacer()
                }
                .padding()
                .background(color.opacity(0.05))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(color.opacity(0.2), lineWidth: 1)
                )
                .cornerRadius(12)
                .padding(.horizontal)
                .scrollAppear(delay: Double(sectionIndex) * 0.1 + Double(bankIndex + 1) * 0.05)
            }
        }
    }
}

private struct BankItem: Identifiable {
    let id = UUID()
    let flag: String
    let name: String
    let subtitle: String
    let desc: String
}
