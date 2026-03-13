import Foundation

enum ExerciseType: String, Codable {
    case completeThePhrase    = "complete_the_phrase"
    case translateToLanguage  = "translate"
    case multipleChoice       = "multiple_choice"
    case listenChoosePhonetic = "listen_choose_phonetic"
    case rebuildVerse         = "rebuild_verse"
    case fillMissingPhonetic  = "fill_missing_phonetic"
}

struct Exercise: Codable, Identifiable {
    var id: UUID { UUID() }

    let level: Int
    let surah: String
    /// Plain Arabic without diacritics — used for exercise word matching
    let arabic: String
    /// Arabic with full tashkeel (vowel marks) — shown in reading phase and as reference
    let arabicTashkeel: String
    /// Latin phonetic transliteration — helps beginners pronounce before reading Arabic
    let phonetic: String
    let translationFr: String
    let translationEn: String
    let exerciseWords: [String]
    /// Latin phonetic versions of each exercise word, same order as exerciseWords
    let phoneticWords: [String]
    let exerciseType: ExerciseType

    enum CodingKeys: String, CodingKey {
        case level
        case surah
        case arabic
        case arabicTashkeel = "arabic_tashkeel"
        case phonetic
        case translationFr = "translation_fr"
        case translationEn = "translation_en"
        case exerciseWords = "exercise_words"
        case phoneticWords = "phonetic_words"
        case exerciseType = "exercise_type"
    }
}
