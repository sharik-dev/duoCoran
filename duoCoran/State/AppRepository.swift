import Foundation

class AppRepository {
    static let shared = AppRepository()
    
    var allExercises: [Exercise] = []
    
    // Group exercises by level
    // Level -> Exercise
    var exerciseByLevel: [Int: Exercise] = [:]
    
    // Surahs ordered
    var surahList: [String] = []
    
    private init() {
        loadData()
    }
    
    private func loadData() {
        guard let data = quranDataJSON.data(using: .utf8) else { return }
        do {
            let decoded = try JSONDecoder().decode([Exercise].self, from: data)
            self.allExercises = decoded
            
            for exercise in decoded {
                exerciseByLevel[exercise.level] = exercise
                if !surahList.contains(exercise.surah) {
                    surahList.append(exercise.surah)
                }
            }
        } catch {
            print("Failed to decode Quran Data: \(error)")
        }
    }
    
    func getExercise(for level: Int) -> Exercise? {
        return exerciseByLevel[level]
    }
}
