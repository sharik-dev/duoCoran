import Foundation
import SwiftUI

enum AppLanguage: String, Codable, CaseIterable {
    case en = "English"
    case fr = "Français"
}

@Observable
class AppState {
    var gems: Int = 170
    var hearts: Int = 5
    var streak: Int = 0
    var language: AppLanguage = .fr
    
    // Progress is measured by the maximum level completed
    var maxCompletedLevel: Int = 0
    
    init() {}
    
    func completeLevel(_ level: Int) {
        if level > maxCompletedLevel {
            maxCompletedLevel = level
        }
    }
    
    func loseHeart() {
        if hearts > 0 {
            hearts -= 1
        }
    }
    
    func addGems(_ amount: Int) {
        gems += amount
    }
}
