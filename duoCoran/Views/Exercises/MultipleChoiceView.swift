import SwiftUI

// MARK: - Choice button state

enum ChoiceState { case idle, selected, correct, wrong }

// MARK: - Multiple choice exercise

struct MultipleChoiceView: View {
    @Environment(AppState.self) private var appState

    let exercise: Exercise
    let onCheck: (Bool) -> Void

    private let audio = AudioService.shared

    @State private var choices: [String] = []
    @State private var correctIndex: Int = 0
    @State private var selectedIndex: Int? = nil
    @State private var hasChecked = false

    var body: some View {
        VStack(spacing: 20) {

            // Instruction
            HStack {
                Text(appState.language == .fr
                     ? "Quelle est la bonne traduction ?"
                     : "What is the correct translation?")
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                Spacer()
            }
            .padding(.horizontal)

            // Arabic reference card + play button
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

                VStack(alignment: .trailing, spacing: 3) {
                    Text(exercise.arabicTashkeel)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.trailing)
                        .environment(\.layoutDirection, .rightToLeft)
                    Text(exercise.phonetic)
                        .font(.system(size: 12, weight: .medium, design: .serif))
                        .italic()
                        .foregroundColor(DuoTheme.duoBlue)
                        .multilineTextAlignment(.trailing)
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .background(DuoTheme.bgDarkSecondary)
            .cornerRadius(14)
            .overlay(RoundedRectangle(cornerRadius: 14).stroke(DuoTheme.borderDark, lineWidth: 1.5))
            .padding(.horizontal)

            // 4 choice buttons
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

            // Verify button
            DuoButton(
                title: appState.language == .fr ? "VÉRIFIER" : "CHECK",
                style: selectedIndex != nil && !hasChecked ? .primary : .disabled
            ) {
                guard let sel = selectedIndex, !hasChecked else { return }
                hasChecked = true
                let isCorrect = sel == correctIndex
                // Delay so user sees the highlight before feedback sheet
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.7) {
                    onCheck(isCorrect)
                }
            }
            .padding(.horizontal)
            .padding(.bottom, 20)
        }
        .onAppear { buildChoices() }
    }

    // MARK: - Button state

    private func buttonState(for idx: Int) -> ChoiceState {
        guard let sel = selectedIndex else { return .idle }
        if !hasChecked { return idx == sel ? .selected : .idle }
        if idx == correctIndex { return .correct }
        if idx == sel { return .wrong }
        return .idle
    }

    // MARK: - Logic

    private func selectChoice(_ idx: Int) {
        guard !hasChecked else { return }
        withAnimation(.spring(response: 0.2)) { selectedIndex = idx }
    }

    private func buildChoices() {
        let correct = appState.language == .fr
            ? exercise.translationFr
            : exercise.translationEn

        let distractors = AppRepository.shared.allExercises
            .filter { $0.level != exercise.level }
            .shuffled()
            .prefix(3)
            .map { appState.language == .fr ? $0.translationFr : $0.translationEn }

        var all = [correct] + distractors
        all.shuffle()
        choices = all
        correctIndex = all.firstIndex(of: correct) ?? 0
    }
}

// MARK: - Choice button (shared across exercise types)

struct ChoiceButton: View {
    let text: String
    let state: ChoiceState
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Text(text)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(textColor)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                Spacer()
                if state == .correct {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(DuoTheme.duoGreen)
                        .font(.system(size: 18))
                } else if state == .wrong {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(DuoTheme.duoRed)
                        .font(.system(size: 18))
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .background(bgColor)
            .cornerRadius(14)
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(borderColor, lineWidth: 2)
            )
        }
        .buttonStyle(PlainButtonStyle())
        .disabled(hasChecked)
        .animation(.easeInOut(duration: 0.2), value: state)
    }

    private var hasChecked: Bool {
        state == .correct || state == .wrong
    }

    private var bgColor: Color {
        switch state {
        case .idle:     return DuoTheme.bgDarkSecondary
        case .selected: return DuoTheme.duoBlue.opacity(0.12)
        case .correct:  return DuoTheme.duoGreen.opacity(0.12)
        case .wrong:    return DuoTheme.duoRed.opacity(0.12)
        }
    }

    private var borderColor: Color {
        switch state {
        case .idle:     return DuoTheme.borderDark
        case .selected: return DuoTheme.duoBlue
        case .correct:  return DuoTheme.duoGreen
        case .wrong:    return DuoTheme.duoRed
        }
    }

    private var textColor: Color {
        switch state {
        case .idle, .selected: return .white
        case .correct:         return DuoTheme.duoGreen
        case .wrong:           return DuoTheme.duoRed
        }
    }
}
