import SwiftUI

struct AgentDetailSheet: View {
    let agent: Agent
    @Environment(\.dismiss) private var dismiss
    @Environment(\.openURL) private var openURL

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Header
                    headerSection
                        .scrollAppear(delay: 0)

                    // Services
                    servicesSection
                        .scrollAppear(delay: 0.08)

                    // Regions
                    regionsSection
                        .scrollAppear(delay: 0.16)

                    // Contact Actions
                    contactSection
                        .scrollAppear(delay: 0.24)
                }
                .padding()
            }
            .navigationTitle(agent.name)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("关闭") { dismiss() }
                }
            }
        }
        .presentationDetents([.medium, .large])
    }

    private var headerSection: some View {
        VStack(spacing: 12) {
            // Agent icon
            ZStack {
                Circle()
                    .fill(ThemeManager.accentColor.opacity(0.15))
                    .frame(width: 80, height: 80)
                Text(String(agent.name.prefix(1)))
                    .font(.system(size: 36, weight: .bold))
                    .foregroundColor(ThemeManager.accentColor)
            }

            Text(agent.name)
                .font(.title2.weight(.bold))

            // Rating
            HStack(spacing: 4) {
                ForEach(0..<5) { index in
                    Image(systemName: Double(index) < agent.rating ? "star.fill" : "star")
                        .foregroundColor(Color.yellow)
                        .font(.body)
                }
                Text(String(format: "%.1f", agent.rating))
                    .font(.subheadline)
                    .foregroundColor(Color.secondary)
            }

            Text(agent.priceRange)
                .font(.title3.weight(.semibold))
                .foregroundColor(ThemeManager.accentColor)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }

    private var servicesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("服务介绍")
                .font(.headline)

            Text(agent.services)
                .font(.body)
                .foregroundColor(Color.secondary)

            // Tags
            FlowLayout(spacing: 8) {
                ForEach(agent.tags, id: \.self) { tag in
                    Text(tag)
                        .font(.caption)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(ThemeManager.accentColor.opacity(0.1))
                        .foregroundColor(ThemeManager.accentColor)
                        .cornerRadius(8)
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }

    private var regionsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("服务地区")
                .font(.headline)

            let regions: [Region] = {
                if agent.regionIds.contains("all") {
                    return AppData.regions
                }
                return AppData.regions.filter { agent.regionIds.contains($0.id) }
            }()

            ForEach(regions) { region in
                HStack(spacing: 12) {
                    Text(region.flag)
                        .font(.title3)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(region.name)
                            .font(.subheadline.weight(.medium))
                        Text(region.tag)
                            .font(.caption)
                            .foregroundColor(Color.secondary)
                    }
                    Spacer()
                    Text(region.registrationFeeDisplay)
                        .font(.caption)
                        .foregroundColor(Color.secondary)
                }
                .padding(.vertical, 4)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }

    private var contactSection: some View {
        VStack(spacing: 12) {
            Text("联系方式")
                .font(.headline)
                .frame(maxWidth: .infinity, alignment: .leading)

            // Website
            Button {
                if let url = URL(string: agent.website) {
                    openURL(url)
                }
            } label: {
                HStack {
                    Image(systemName: "globe")
                        .font(.title3)
                        .foregroundColor(Color.white)
                        .frame(width: 40, height: 40)
                        .background(ThemeManager.accentColor)
                        .clipShape(Circle())

                    VStack(alignment: .leading, spacing: 2) {
                        Text("访问官网")
                            .font(.body.weight(.medium))
                        Text(agent.website)
                            .font(.caption)
                            .foregroundColor(Color.secondary)
                            .lineLimit(1)
                    }

                    Spacer()
                    Image(systemName: "arrow.up.right.square")
                        .foregroundColor(Color.secondary)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
            }
            .buttonStyle(.plain)

            // Email
            Button {
                if let url = URL(string: "mailto:\(agent.email)") {
                    openURL(url)
                }
            } label: {
                HStack {
                    Image(systemName: "envelope.fill")
                        .font(.title3)
                        .foregroundColor(Color.white)
                        .frame(width: 40, height: 40)
                        .background(.blue)
                        .clipShape(Circle())

                    VStack(alignment: .leading, spacing: 2) {
                        Text("发送邮件")
                            .font(.body.weight(.medium))
                        Text(agent.email)
                            .font(.caption)
                            .foregroundColor(Color.secondary)
                    }

                    Spacer()
                    Image(systemName: "arrow.up.right.square")
                        .foregroundColor(Color.secondary)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
            }
            .buttonStyle(.plain)
        }
    }
}
