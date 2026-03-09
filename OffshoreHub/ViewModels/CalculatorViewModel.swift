import Foundation
import SwiftUI

class CalculatorViewModel: ObservableObject {
    @Published var selectedRegionIds: Set<String> = ["singapore", "hongkong"]

    var costData: [CostData] {
        AppData.regions
            .filter { selectedRegionIds.contains($0.id) }
            .map { region in
                CostData(
                    id: region.id,
                    regionName: region.name,
                    flag: region.flag,
                    registrationFee: region.registrationFee,
                    annualFee: region.annualFee
                )
            }
            .sorted { $0.fiveYearTotal < $1.fiveYearTotal }
    }

    func toggleRegion(_ id: String) {
        if selectedRegionIds.contains(id) {
            if selectedRegionIds.count > 1 {
                selectedRegionIds.remove(id)
            }
        } else {
            if selectedRegionIds.count < 4 {
                selectedRegionIds.insert(id)
            }
        }
    }

    func isSelected(_ id: String) -> Bool {
        selectedRegionIds.contains(id)
    }
}
