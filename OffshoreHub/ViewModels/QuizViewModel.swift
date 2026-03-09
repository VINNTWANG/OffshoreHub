import Foundation
import SwiftUI

class QuizViewModel: ObservableObject {
    @Published var currentStep: Int = 1
    @Published var selectedPurpose: QuizPurpose?
    @Published var selectedBudget: QuizBudget?
    @Published var selectedPriority: QuizPriority?
    @Published var selectedMarket: QuizMarket?
    @Published var results: [QuizResult] = []
    @Published var showResults: Bool = false

    var progress: Double {
        Double(currentStep - 1) / 4.0
    }

    func nextStep() {
        if currentStep < 4 {
            currentStep += 1
        } else {
            calculateResults()
        }
    }

    func canProceed() -> Bool {
        switch currentStep {
        case 1: return selectedPurpose != nil
        case 2: return selectedBudget != nil
        case 3: return selectedPriority != nil
        case 4: return selectedMarket != nil
        default: return false
        }
    }

    func restart() {
        currentStep = 1
        selectedPurpose = nil
        selectedBudget = nil
        selectedPriority = nil
        selectedMarket = nil
        results = []
        showResults = false
    }

    func calculateResults() {
        var scores: [(region: Region, score: Int, reasons: [String])] = []

        for region in AppData.regions {
            var score = 0
            var reasons: [String] = []

            // Purpose scoring (+30)
            if let purpose = selectedPurpose {
                let purposeMap: [QuizPurpose: [String]] = [
                    .ecommerce: ["singapore", "hongkong", "delaware"],
                    .crypto: ["wyoming", "malta", "dubai", "singapore"],
                    .investment: ["bvi", "cayman", "singapore"],
                    .freelance: ["estonia", "delaware", "wyoming"],
                    .trading: ["hongkong", "singapore", "dubai"],
                    .tax: []
                ]

                if purpose == .tax {
                    if region.corporateTax.contains("0%") {
                        score += 30
                        reasons.append("零税率地区")
                    }
                } else if let ids = purposeMap[purpose], ids.contains(region.id) {
                    score += 30
                    reasons.append("适合\(purpose.rawValue)")
                }
            }

            // Budget scoring
            if let budget = selectedBudget {
                switch budget {
                case .low:
                    if region.registrationFee <= 700 {
                        score += 20
                        reasons.append("注册费用低")
                    }
                case .medium:
                    if region.registrationFee <= 2000 {
                        score += 15
                        reasons.append("费用适中")
                    }
                case .high:
                    if region.registrationFee <= 5000 {
                        score += 10
                        reasons.append("预算充足")
                    }
                case .premium:
                    score += 5
                    reasons.append("不限预算")
                }
            }

            // Priority scoring (+25)
            if let priority = selectedPriority {
                switch priority {
                case .tax:
                    if region.corporateTax.contains("0%") {
                        score += 25
                        reasons.append("零/低税率")
                    }
                case .privacy:
                    if region.privacy == .high || region.privacy == .veryHigh {
                        score += 25
                        reasons.append("高隐私保护")
                    }
                case .banking:
                    if region.banking == .easy {
                        score += 25
                        reasons.append("开户容易")
                    }
                case .reputation:
                    if ["singapore", "ireland", "delaware", "hongkong"].contains(region.id) {
                        score += 25
                        reasons.append("国际声誉好")
                    }
                case .speed:
                    if region.registrationTime.hasPrefix("1-") {
                        score += 25
                        reasons.append("注册快速")
                    }
                }
            }

            // Market scoring (+20)
            if let market = selectedMarket {
                let marketMap: [QuizMarket: [String]] = [
                    .us: ["delaware", "wyoming"],
                    .eu: ["ireland", "estonia", "cyprus", "malta"],
                    .asia: ["singapore", "hongkong"],
                    .china: ["hongkong", "singapore"],
                    .global: ["singapore", "delaware", "bvi"]
                ]

                if let ids = marketMap[market], ids.contains(region.id) {
                    let points = market == .global ? 15 : 20
                    score += points
                    reasons.append("匹配目标市场")
                }
            }

            scores.append((region: region, score: score, reasons: reasons))
        }

        // Sort by score descending, take top 3
        let topResults = scores
            .sorted { $0.score > $1.score }
            .prefix(3)
            .map { item in
                QuizResult(
                    id: item.region.id,
                    region: item.region,
                    score: item.score,
                    reason: item.reasons.isEmpty ? "综合匹配" : item.reasons.joined(separator: "、")
                )
            }

        results = Array(topResults)
        showResults = true
    }
}
