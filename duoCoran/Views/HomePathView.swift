import SwiftUI

// MARK: - Path item types

private enum PathItem: Identifiable {
    case sectionBanner(surah: String, number: Int)
    case levelNode(level: Int)

    var id: String {
        switch self {
        case .sectionBanner(let s, _): return "banner_\(s)"
        case .levelNode(let n): return "level_\(n)"
        }
    }
}

// MARK: - Surah detail model

private struct SurahDetail: Identifiable {
    let id = UUID()
    let name: String
    let number: Int
    let arabicName: String
    let phonetic: String
    let ayahCount: Int
    let meaningFr: String
    let meaningEn: String
    let descriptionFr: String
    let descriptionEn: String
}

// MARK: - Surah metadata lookup

private let surahMeta: [String: (arabic: String, phonetic: String, ayahs: Int, meaningFr: String, meaningEn: String, descFr: String, descEn: String)] = [
    "Al-Fatiha": (
        arabic: "الْفَاتِحَة",
        phonetic: "Al-Fātiḥa",
        ayahs: 7,
        meaningFr: "L'Ouverture",
        meaningEn: "The Opening",
        descFr: "Sourate fondamentale récitée dans chaque unité de prière. Elle résume l'essentiel de la foi islamique.",
        descEn: "The foundational chapter recited in every prayer unit. It summarizes the essence of Islamic faith."
    ),
    "Al-Ikhlas": (
        arabic: "الْإِخْلَاص",
        phonetic: "Al-Ikhlāṣ",
        ayahs: 4,
        meaningFr: "La Sincérité",
        meaningEn: "Sincerity",
        descFr: "Déclare l'unicité absolue d'Allah. Réciter cette sourate équivaut au tiers du Coran.",
        descEn: "Declares the absolute oneness of Allah. Reciting this chapter equals one third of the Quran."
    ),
    "Al-Falaq": (
        arabic: "الْفَلَق",
        phonetic: "Al-Falaq",
        ayahs: 5,
        meaningFr: "L'Aube Naissante",
        meaningEn: "The Daybreak",
        descFr: "Chercher protection auprès d'Allah contre tous les maux de la création, de la nuit et de l'envie.",
        descEn: "Seeking refuge with Allah from all the evils of creation, darkness, and envy."
    ),
    "An-Nas": (
        arabic: "النَّاس",
        phonetic: "An-Nās",
        ayahs: 6,
        meaningFr: "Les Hommes",
        meaningEn: "Mankind",
        descFr: "Chercher protection contre les mauvaises suggestions du diable et des hommes.",
        descEn: "Seeking protection against the evil whispers of the devil and of people."
    ),
    "Al-Asr": (
        arabic: "الْعَصْر",
        phonetic: "Al-ʿAṣr",
        ayahs: 3,
        meaningFr: "Le Temps",
        meaningEn: "The Time",
        descFr: "Toute l'humanité est en perte, sauf ceux qui croient et font le bien. Imam Al-Shafi'i disait qu'elle seule suffirait comme guide.",
        descEn: "All mankind is in loss, except those who believe and do good. Imam Al-Shafi'i said this chapter alone would suffice as a guide."
    ),
]

// MARK: - Section banner

private struct SectionBannerView: View {
    let surah: String
    let number: Int
    let arabicName: String
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            ZStack {
                // Gradient background
                LinearGradient(
                    colors: [Color(hex: "#1A3A2A"), Color(hex: "#2D6A4F")],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .cornerRadius(18)

                // Decorative geometric overlay (right)
                ZStack {
                    Image(systemName: "moon.stars.fill")
                        .font(.system(size: 58))
                        .foregroundColor(.white.opacity(0.06))
                        .offset(x: 60, y: -8)
                    Image(systemName: "sparkle")
                        .font(.system(size: 20))
                        .foregroundColor(.white.opacity(0.08))
                        .offset(x: 30, y: 18)
                    Image(systemName: "star.fill")
                        .font(.system(size: 10))
                        .foregroundColor(.white.opacity(0.1))
                        .offset(x: 50, y: 14)
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
                .clipped()

                // Decorative sparkle (left side)
                Image(systemName: "sparkles")
                    .font(.system(size: 24))
                    .foregroundColor(.white.opacity(0.06))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .offset(x: -80, y: 8)

                // Content row
                HStack(spacing: 0) {
                    // Left: number badge + name
                    HStack(spacing: 12) {
                        ZStack {
                            Circle()
                                .fill(.white.opacity(0.15))
                                .frame(width: 34, height: 34)
                            Text("\(number)")
                                .font(.system(size: 14, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                        }
                        VStack(alignment: .leading, spacing: 2) {
                            Text("SOURATE \(number)")
                                .font(.system(size: 10, weight: .bold))
                                .foregroundColor(.white.opacity(0.6))
                                .kerning(1.2)
                            Text(surah)
                                .font(.system(size: 17, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                        }
                    }

                    Spacer()

                    // Right: Arabic calligraphy
                    HStack(spacing: 8) {
                        Text(arabicName)
                            .font(.system(size: 26, weight: .bold))
                            .foregroundColor(.white.opacity(0.9))
                            .environment(\.layoutDirection, .rightToLeft)
                        Image(systemName: "info.circle")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.white.opacity(0.5))
                    }
                }
                .padding(.horizontal, 18)
                .padding(.vertical, 16)
            }
        }
        .buttonStyle(PlainButtonStyle())
        .shadow(color: Color(hex: "#1A3A2A").opacity(0.8), radius: 0, x: 0, y: 5)
        .padding(.horizontal, 24)
    }
}

// MARK: - Surah detail sheet

private struct SurahDetailSheet: View {
    let detail: SurahDetail
    let language: AppLanguage

    var body: some View {
        VStack(spacing: 0) {
            // Handle
            Capsule()
                .fill(DuoTheme.borderDark)
                .frame(width: 40, height: 4)
                .padding(.top, 12)
                .padding(.bottom, 24)

            // Decorative crescent row
            HStack(spacing: 6) {
                Image(systemName: "moon.stars.fill")
                    .font(.system(size: 18))
                    .foregroundColor(DuoTheme.duoGreen.opacity(0.6))
                Text("بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ")
                    .font(.system(size: 13))
                    .foregroundColor(DuoTheme.textSecondary.opacity(0.7))
                    .environment(\.layoutDirection, .rightToLeft)
                Image(systemName: "moon.stars.fill")
                    .font(.system(size: 18))
                    .foregroundColor(DuoTheme.duoGreen.opacity(0.6))
                    .scaleEffect(x: -1)
            }
            .padding(.bottom, 16)

            // Arabic calligraphy name
            Text(detail.arabicName)
                .font(.system(size: 52, weight: .bold))
                .foregroundColor(.white)
                .environment(\.layoutDirection, .rightToLeft)
                .padding(.bottom, 4)

            Text(detail.phonetic)
                .font(.system(size: 14, weight: .medium, design: .serif))
                .italic()
                .foregroundColor(DuoTheme.duoBlue)
                .padding(.bottom, 4)

            Text(language == .fr ? detail.meaningFr : detail.meaningEn)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(DuoTheme.textSecondary)
                .padding(.bottom, 20)

            // Stats row
            HStack(spacing: 48) {
                statPill(label: language == .fr ? "Sourate" : "Chapter", value: "\(detail.number)")
                statPill(label: language == .fr ? "Versets" : "Verses", value: "\(detail.ayahCount)")
                statPill(label: language == .fr ? "Lieu" : "Type", value: language == .fr ? "Mecquoise" : "Meccan")
            }
            .padding(.bottom, 20)

            // Divider
            Rectangle()
                .fill(DuoTheme.borderDark)
                .frame(height: 1)
                .padding(.horizontal, 32)
                .padding(.bottom, 16)

            // Description
            Text(language == .fr ? detail.descriptionFr : detail.descriptionEn)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(DuoTheme.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 28)
                .fixedSize(horizontal: false, vertical: true)

            Spacer()
        }
        .frame(maxWidth: .infinity)
    }

    private func statPill(label: String, value: String) -> some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.system(size: 24, weight: .bold, design: .rounded))
                .foregroundColor(.white)
            Text(label)
                .font(.system(size: 11, weight: .medium))
                .foregroundColor(DuoTheme.textSecondary)
        }
    }
}

// MARK: - Home path view

struct HomePathView: View {
    @Environment(AppState.self) private var appState
    @State private var selectedLevel: Int? = nil
    @State private var selectedSurah: SurahDetail? = nil

    // Surah section boundaries
    private let sectionBannerAtLevel: [Int: (String, Int)] = [
        7:  ("Al-Fatiha", 1),
        11: ("Al-Ikhlas", 2),
        16: ("Al-Falaq", 3),
        22: ("An-Nas", 4),
        25: ("Al-Asr", 5)
    ]

    private var pathItems: [PathItem] {
        var items: [PathItem] = []
        for level in stride(from: 25, through: 1, by: -1) {
            if let banner = sectionBannerAtLevel[level] {
                items.append(.sectionBanner(surah: banner.0, number: banner.1))
            }
            items.append(.levelNode(level: level))
        }
        return items
    }

    var body: some View {
        ZStack {
            DuoTheme.bgDark.ignoresSafeArea()

            VStack(spacing: 0) {
                TopStatBar(
                    streak: appState.streak,
                    hearts: appState.hearts
                )

                ScrollViewReader { proxy in
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 0) {
                            Spacer().frame(height: 24)

                            ForEach(pathItems) { item in
                                switch item {
                                case .sectionBanner(let surah, let number):
                                    let meta = surahMeta[surah]
                                    SectionBannerView(
                                        surah: surah,
                                        number: number,
                                        arabicName: meta?.arabic ?? surah
                                    ) {
                                        if let m = meta {
                                            selectedSurah = SurahDetail(
                                                name: surah,
                                                number: number,
                                                arabicName: m.arabic,
                                                phonetic: m.phonetic,
                                                ayahCount: m.ayahs,
                                                meaningFr: m.meaningFr,
                                                meaningEn: m.meaningEn,
                                                descriptionFr: m.descFr,
                                                descriptionEn: m.descEn
                                            )
                                        }
                                    }
                                    .padding(.vertical, 16)

                                case .levelNode(let level):
                                    let state = levelState(for: level)
                                    HStack {
                                        Spacer(minLength: 0)
                                        LevelNodeView(level: level, state: state) {
                                            startLesson(level)
                                        }
                                        Spacer(minLength: 0)
                                    }
                                    .offset(x: xOffset(for: level))
                                    .padding(.vertical, 10)
                                    .id(level)
                                }
                            }

                            Spacer().frame(height: 100)
                        }
                    }
                    .onAppear {
                        let activeLevel = min(appState.maxCompletedLevel + 1, 25)
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                            withAnimation {
                                proxy.scrollTo(activeLevel, anchor: .center)
                            }
                        }
                    }
                }
            }
        }
        .fullScreenCover(item: selectedLevelWrapper) { wrapper in
            LessonContainerView(levelToPlay: wrapper.level)
                .environment(appState)
        }
        .sheet(item: $selectedSurah) { detail in
            SurahDetailSheet(detail: detail, language: appState.language)
                .presentationDetents([.fraction(0.62)])
                .presentationBackground(DuoTheme.bgDarkSecondary)
        }
    }

    // MARK: - Helpers

    private var selectedLevelWrapper: Binding<LevelWrapper?> {
        Binding(
            get: { selectedLevel.map { LevelWrapper(level: $0) } },
            set: { selectedLevel = $0?.level }
        )
    }

    private func levelState(for level: Int) -> LevelState {
        if level <= appState.maxCompletedLevel {
            return .completed
        } else if level == appState.maxCompletedLevel + 1 {
            return .current
        } else {
            return .locked
        }
    }

    private func xOffset(for level: Int) -> CGFloat {
        let angle = Double(level) * (Double.pi / 2.5)
        return CGFloat(sin(angle)) * 65
    }

    private func startLesson(_ level: Int) {
        guard appState.hearts > 0 else { return }
        if let ex = AppRepository.shared.getExercise(for: level) {
            AudioService.shared.speak(ex.arabicTashkeel)
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            selectedLevel = level
        }
    }
}

struct LevelWrapper: Identifiable {
    let id = UUID()
    let level: Int
}
