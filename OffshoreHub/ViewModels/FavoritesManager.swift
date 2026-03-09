import Foundation
import SwiftUI

class FavoritesManager: ObservableObject {
    @Published var favoriteRegionIds: Set<String> {
        didSet { saveFavorites() }
    }

    private let key = "favorite_regions"

    init() {
        if let data = UserDefaults.standard.data(forKey: key),
           let ids = try? JSONDecoder().decode(Set<String>.self, from: data) {
            favoriteRegionIds = ids
        } else {
            favoriteRegionIds = []
        }
    }

    func isFavorite(_ regionId: String) -> Bool {
        favoriteRegionIds.contains(regionId)
    }

    func toggleFavorite(_ regionId: String) {
        if favoriteRegionIds.contains(regionId) {
            favoriteRegionIds.remove(regionId)
        } else {
            favoriteRegionIds.insert(regionId)
        }
    }

    var favoriteRegions: [Region] {
        AppData.regions.filter { favoriteRegionIds.contains($0.id) }
    }

    private func saveFavorites() {
        if let data = try? JSONEncoder().encode(favoriteRegionIds) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
}
