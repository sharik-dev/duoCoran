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

// MARK: - Section banner

private struct SectionBannerView: View {
    let surah: String
    let number: Int

    var body: some View {
        HStack(spacing: 16) {
            VStack(alignment: .leading, spacing: 2) {
                Text("SOURATE \(number)")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(.white.opacity(0.75))
                    .kerning(1)
                Text(surah)
                    .font(.system(size: 17, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
            }
            Spacer()
            Image(systemName: "list.bullet")
                .foregroundColor(.white)
                .font(.system(size: 22, weight: .semibold))
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 14)
        .background(DuoTheme.duoGreen)
        .cornerRadius(16)
        .shadow(color: DuoTheme.duoGreenDark.opacity(0.6), radius: 0, x: 0, y: 4)
        .padding(.horizontal, 24)
    }
}

// MARK: - Home path view

struct HomePathView: View {
    @Environment(AppState.self) private var appState
    @State private var selectedLevel: Int? = nil

    // Surah section boundaries: level that is the TOP (highest) of each surah group
    // These are the levels before which a section banner is inserted in the reversed list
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
                    language: appState.language,
                    streak: appState.streak,
                    gems: appState.gems,
                    hearts: appState.hearts
                )

                ScrollViewReader { proxy in
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 0) {
                            Spacer().frame(height: 24)

                            ForEach(pathItems) { item in
                                switch item {
                                case .sectionBanner(let surah, let number):
                                    SectionBannerView(surah: surah, number: number)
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

    /// Winding sine-wave offset so nodes snake left-right like Duolingo
    private func xOffset(for level: Int) -> CGFloat {
        let angle = Double(level) * (Double.pi / 2.5)
        return CGFloat(sin(angle)) * 65
    }

    private func startLesson(_ level: Int) {
        if appState.hearts > 0 {
            selectedLevel = level
        }
    }
}

struct LevelWrapper: Identifiable {
    let id = UUID()
    let level: Int
}
