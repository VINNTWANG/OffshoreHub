import SwiftUI

struct ContentView: View {
    @StateObject private var themeManager = ThemeManager()
    @StateObject private var favoritesManager = FavoritesManager()

    var body: some View {
        TabView {
            // Tab 1: Home
            NavigationStack {
                ScrollView {
                    VStack(spacing: 32) {
                        HeroView()
                        CostCalculatorView()
                        VSCompareView()
                        RegistrationGuideView()
                        FAQSectionView()
                        CTAView()
                    }
                }
                .navigationTitle("首页")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            themeManager.isDarkMode.toggle()
                        } label: {
                            Image(systemName: themeManager.isDarkMode ? "sun.max.fill" : "moon.fill")
                                .foregroundColor(ThemeManager.accentColor)
                        }
                    }
                }
            }
            .tabItem {
                Label("首页", systemImage: "house.fill")
            }

            // Tab 2: Compare
            NavigationStack {
                RegionCompareView()
                    .navigationTitle("对比")
                    .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem {
                Label("对比", systemImage: "chart.bar.doc.horizontal")
            }

            // Tab 3: Favorites
            NavigationStack {
                FavoritesView()
                    .navigationTitle("收藏")
                    .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem {
                Label("收藏", systemImage: "heart.fill")
            }

            // Tab 4: Quiz
            NavigationStack {
                QuizView()
            }
            .tabItem {
                Label("推荐", systemImage: "sparkles")
            }

            // Tab 5: Banking
            NavigationStack {
                BankingGuideView()
            }
            .tabItem {
                Label("银行", systemImage: "building.columns")
            }

            // Tab 6: Agents
            NavigationStack {
                AgentsView()
            }
            .tabItem {
                Label("代理", systemImage: "person.2")
            }
        }
        .tint(ThemeManager.accentColor)
        .preferredColorScheme(themeManager.isDarkMode ? .dark : .light)
        .environmentObject(favoritesManager)
    }
}
