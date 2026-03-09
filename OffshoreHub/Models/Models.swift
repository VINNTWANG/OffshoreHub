import Foundation

// MARK: - Region

struct Region: Identifiable {
    let id: String
    let name: String
    let flag: String
    let regionGroup: RegionGroup
    let registrationFee: Int
    let registrationFeeDisplay: String
    let annualFee: Int
    let annualFeeDisplay: String
    let corporateTax: String
    let privacy: PrivacyLevel
    let banking: BankingDifficulty
    let registrationTime: String
    let features: [String]
    let suitableFor: [String]
    let pros: [String]
    let cons: [String]
    let tag: String
    let tagColor: String
}

enum RegionGroup: String, CaseIterable {
    case all = "全部"
    case asia = "亚洲"
    case caribbean = "加勒比"
    case europe = "欧洲"
    case middleEast = "中东"
    case us = "美国"
}

enum PrivacyLevel: String {
    case veryHigh = "极高"
    case high = "高"
    case medium = "中"
}

enum BankingDifficulty: String {
    case easy = "容易"
    case medium = "中等"
    case hard = "较难"
}

// MARK: - Agent

struct Agent: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let rating: Double
    let priceRange: String
    let services: String
    let regionIds: [String]
    let tags: [String]
    let website: String
    let email: String

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }

    static func == (lhs: Agent, rhs: Agent) -> Bool {
        lhs.id == rhs.id
    }
}

// MARK: - FAQ

struct FAQ: Identifiable {
    let id = UUID()
    let question: String
    let answer: String
}

// MARK: - Quiz

enum QuizPurpose: String, CaseIterable {
    case ecommerce = "跨境电商"
    case freelance = "自由职业"
    case investment = "投资控股"
    case crypto = "加密货币"
    case trading = "国际贸易"
    case tax = "税务优化"
}

enum QuizBudget: String, CaseIterable {
    case low = "< $500"
    case medium = "$500 - $2000"
    case high = "$2000 - $5000"
    case premium = "$5000+"
}

enum QuizPriority: String, CaseIterable {
    case tax = "低税率"
    case privacy = "高隐私"
    case banking = "开户容易"
    case reputation = "国际声誉"
    case speed = "注册快速"
}

enum QuizMarket: String, CaseIterable {
    case global = "全球市场"
    case us = "美国市场"
    case eu = "欧盟市场"
    case asia = "亚洲市场"
    case china = "中国市场"
}

// MARK: - Cost Data

struct CostData: Identifiable {
    let id: String
    let regionName: String
    let flag: String
    let registrationFee: Int
    let annualFee: Int
    var year1: Int { registrationFee + annualFee }
    var fiveYearTotal: Int { year1 + annualFee * 4 }
}

// MARK: - Quiz Result

struct QuizResult: Identifiable {
    let id: String
    let region: Region
    let score: Int
    let reason: String
}
