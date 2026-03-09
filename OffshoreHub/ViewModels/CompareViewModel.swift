import Foundation
import SwiftUI

class CompareViewModel: ObservableObject {
    @Published var selectedGroup: RegionGroup = .all

    var filteredRegions: [Region] {
        if selectedGroup == .all {
            return AppData.regions
        }
        return AppData.regions.filter { $0.regionGroup == selectedGroup }
    }
}
