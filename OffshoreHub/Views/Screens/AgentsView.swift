import SwiftUI

struct AgentsView: View {
    @State private var selectedFilter: String = "all"
    @State private var searchText: String = ""
    @State private var selectedAgent: Agent?

    private let filterOptions: [(label: String, value: String)] = [
        ("全部", "all"),
        ("新加坡", "singapore"),
        ("香港", "hongkong"),
        ("美国", "us"),
        ("传统离岸", "offshore")
    ]

    private var filteredAgents: [Agent] {
        var agents: [Agent]
        if selectedFilter == "all" {
            agents = AppData.agents
        } else if selectedFilter == "us" {
            agents = AppData.agents.filter { agent in
                agent.regionIds.contains("delaware") || agent.regionIds.contains("wyoming") || agent.regionIds.contains("all")
            }
        } else if selectedFilter == "offshore" {
            agents = AppData.agents.filter { agent in
                agent.regionIds.contains("bvi") || agent.regionIds.contains("cayman") || agent.regionIds.contains("seychelles") || agent.regionIds.contains("all")
            }
        } else {
            agents = AppData.agents.filter { agent in
                agent.regionIds.contains(selectedFilter) || agent.regionIds.contains("all")
            }
        }

        if searchText.isEmpty {
            return agents
        }
        return agents.filter {
            $0.name.localizedCaseInsensitiveContains(searchText) ||
            $0.services.localizedCaseInsensitiveContains(searchText) ||
            $0.tags.contains(where: { $0.localizedCaseInsensitiveContains(searchText) })
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            FilterBar(
                options: filterOptions,
                selected: $selectedFilter
            )
            .padding(.vertical, 8)
            .accessibilityLabel("筛选代理类别")

            // Search bar
            HStack(spacing: DS.Spacing.sm) {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(.secondary)
                TextField("搜索代理...", text: $searchText)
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
            .accessibilityLabel("搜索注册代理")

            if filteredAgents.isEmpty {
                Spacer()
                EmptyStateView(
                    icon: "person.2.slash",
                    title: "未找到匹配代理",
                    message: "试试其他关键词或筛选条件",
                    actionTitle: "清除搜索",
                    action: {
                        withAnimation(.smooth) {
                            searchText = ""
                            selectedFilter = "all"
                        }
                    }
                )
                Spacer()
            } else {
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(Array(filteredAgents.enumerated()), id: \.element.id) { index, agent in
                            agentCard(agent)
                                .onTapGesture { selectedAgent = agent }
                                .scrollAppear(delay: Double(index) * 0.05)
                        }
                    }
                    .padding()
                }
            }
        }
        .navigationTitle("注册代理")
        .sheet(item: $selectedAgent) { agent in
            AgentDetailSheet(agent: agent)
        }
    }

    private func agentCard(_ agent: Agent) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(agent.name)
                        .font(.headline)
                        .fontWeight(.bold)
                    HStack(spacing: 4) {
                        ForEach(0..<5) { index in
                            Image(systemName: Double(index) < agent.rating ? "star.fill" : "star")
                                .foregroundColor(Color.yellow)
                                .font(.caption2)
                        }
                        Text(String(format: "%.1f", agent.rating))
                            .font(.caption)
                            .foregroundColor(Color.secondary)
                    }
                }
                Spacer()
                Text(agent.priceRange)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(ThemeManager.accentColor)
            }

            Text(agent.services)
                .font(.subheadline)
                .foregroundColor(Color.secondary)

            HStack(spacing: 6) {
                ForEach(agent.tags, id: \.self) { tag in
                    Text(tag)
                        .font(.caption2)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(ThemeManager.accentColor.opacity(0.1))
                        .foregroundColor(ThemeManager.accentColor)
                        .cornerRadius(8)
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(16)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(agent.name), 评分\(String(format: "%.1f", agent.rating)), \(agent.priceRange)")
    }
}
