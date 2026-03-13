import SwiftUI

struct FillMissingPhoneticView: View {
    @Environment(AppState.self) private var appState

    let exercise: Exercise
    let onCheck: (Bool) -> Void

    private let audio = AudioService.shared

    @State private var hiddenWord: String = ""
    @State private var hiddenIndex: Int = 0
    @State private var choices: [String] = []
    @State private var correctChoiceIndex: Int = 0
    @State private var selectedIndex: Int? = nil
    @State private var hasChecked = false

    private var words: [String] {
        exercise.phonetic.components(separatedBy: " ").filter { !$0.isEmpty }
    }

    var body: some View {
        VStack(spacing: 20) {

            // Instruction
            HStack {
                Text(appState.language == .fr
                     ? "Complète la phonétique"
                     : "Complete the phonetic")
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                Spacer()
            }
            .padding(.horizontal)

            // Arabic reference + play
            HStack(spacing: 12) {
                Button { audio.speak(exercise.arabicTashkeel) } label: {
                    ZStack {
                        Circle()
                            .fill(audio.isPlaying
                                  ? DuoTheme.duoGreenDark
                                  : DuoTheme.duoGreen.opacity(0.2))
                            .frame(width: 44, height: 44)
                        Image(systemName: audio.isPlaying ? "stop.fill" : "speaker.wave.2.fill")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(DuoTheme.duoGreen)
                    }
                }
                .buttonStyle(PlainButtonStyle())

                Text(exercise.arabicTashkeel)
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.trailing)
                    .environment(\.layoutDirection, .rightToLeft)
                    .frame(maxWidth: .infinity, alignment: .trailing)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .background(DuoTheme.bgDarkSecondary)
            .cornerRadius(14)
            .overlay(RoundedRectangle(cornerRadius: 14).stroke(DuoTheme.borderDark, lineWidth: 1.5))
            .padding(.horizontal)

            // Phonetic with gap
            phoneticDisplay
                .padding(.horizontal)

            // 3 choices
            VStack(spacing: 12) {
                ForEach(choices.indices, id: \.self) { idx in
                    ChoiceButton(
                        text: choices[idx],
                        state: buttonState(for: idx),
                        action: { selectChoice(idx) }
                    )
                }
            }
            .padding(.horizontal)

            Spacer()

            DuoButton(
                title: appState.language == .fr ? "VÉRIFIER" : "CHECK",
                style: selectedIndex != nil && !hasChecked ? .primary : .disabled
            ) {
                guard let sel = selectedIndex, !hasChecked else { return }
                hasChecked = true
                let isCorrect = sel == correctChoiceIndex
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.7) {
                    onCheck(isCorrect)
                }
            }
            .padding(.horizontal)
            .padding(.bottom, 20)
        }
        .onAppear { setup() }
    }

    // MARK: - Phonetic display with inline gap

    private var phoneticDisplay: some View {
        let ws = words
        return VStack {
            HStack(spacing: 6) {
                ForEach(ws.indices, id: \.self) { idx in
                    if idx == hiddenIndex {
                        Text("_______")
                            .font(.system(size: 18, weight: .bold, design: .serif))
                            .italic()
                            .foregroundColor(DuoTheme.duoBlue)
                            .underline()
                    } else {
                        Text(ws[idx])
                            .font(.system(size: 18, weight: .medium, design: .serif))
                            .italic()
                            .foregroundColor(.white)
                    }
                }
            }
            .padding(.vertical, 14)
            .padding(.horizontal, 18)
            .frame(maxWidth: .infinity)
            .background(DuoTheme.bgDarkSecondary)
            .cornerRadius(14)
            .overlay(RoundedRectangle(cornerRadius: 14).stroke(DuoTheme.borderDark, lineWidth: 1.5))
        }
    }

    // MARK: - Button state

    private func buttonState(for idx: Int) -> ChoiceState {
        guard let sel = selectedIndex else { return .idle }
        if !hasChecked { return idx == sel ? .selected : .idle }
        if idx == correctChoiceIndex { return .correct }
        if idx == sel { return .wrong }
        return .idle
    }

    private func selectChoice(_ idx: Int) {
        guard !hasChecked else { return }
        withAnimation(.spring(response: 0.2)) { selectedIndex = idx }
    }

    // MARK: - Setup

    private func setup() {
        let ws = words
        guard !ws.isEmpty else { return }

        // Pick a substantive word to hide (length > 2, deterministic by level)
        let candidates = ws.indices.filter { ws[$0].count > 2 }
        let pickOffset = candidates.isEmpty ? 0 : exercise.level % candidates.count
        hiddenIndex = candidates.isEmpty ? 0 : candidates[pickOffset]
        hiddenWord = ws[hiddenIndex]

        // Build 3 choices: correct + 2 distractors from other levels
        let distractors: [String] = AppRepository.shared.allExercises
            .filter { $0.level != exercise.level }
            .compactMap { ex -> String? in
                let ws2 = ex.phonetic.components(separatedBy: " ").filter { $0.count > 2 }
                return ws2.randomElement()
            }
            .filter { $0 != hiddenWord }
            .shuffled()
            .prefix(2)
            .map { $0 }

        var all = [hiddenWord] + distractors
        all.shuffle()
        choices = all
        correctChoiceIndex = all.firstIndex(of: hiddenWord) ?? 0
    }
}
