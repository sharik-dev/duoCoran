import SwiftUI

struct ListenChoosePhoneticView: View {
    @Environment(AppState.self) private var appState

    let exercise: Exercise
    let onCheck: (Bool) -> Void

    private let audio = AudioService.shared

    @State private var choices: [String] = []
    @State private var correctIndex: Int = 0
    @State private var selectedIndex: Int? = nil
    @State private var hasChecked = false

    var body: some View {
        VStack(spacing: 24) {

            // Instruction
            HStack {
                Text(appState.language == .fr
                     ? "Écoute et choisis la phonétique"
                     : "Listen and choose the phonetic")
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                Spacer()
            }
            .padding(.horizontal)

            // Big play button
            VStack(spacing: 10) {
                Button {
                    audio.speak(exercise.arabicTashkeel)
                } label: {
                    ZStack {
                        Circle()
                            .fill(audio.isPlaying ? DuoTheme.duoGreenDark : DuoTheme.duoGreen)
                            .frame(width: 90, height: 90)
                            .shadow(color: DuoTheme.duoGreen.opacity(0.5),
                                    radius: audio.isPlaying ? 18 : 6)
                            .scaleEffect(audio.isPlaying ? 1.06 : 1.0)
                            .animation(
                                .easeInOut(duration: 0.7).repeatForever(autoreverses: true),
                                value: audio.isPlaying
                            )
                        Image(systemName: audio.isPlaying ? "waveform" : "speaker.wave.3.fill")
                            .font(.system(size: 34, weight: .bold))
                            .foregroundColor(.white)
                    }
                }
                .buttonStyle(PlainButtonStyle())

                Text(appState.language == .fr ? "Appuie pour écouter" : "Tap to listen")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(DuoTheme.textSecondary)
            }
            .padding(.vertical, 4)

            // Arabic display (small, below player)
            Text(exercise.arabicTashkeel)
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(.white.opacity(0.5))
                .environment(\.layoutDirection, .rightToLeft)
                .multilineTextAlignment(.center)

            // 3 phonetic choice buttons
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
                let isCorrect = sel == correctIndex
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.7) {
                    onCheck(isCorrect)
                }
            }
            .padding(.horizontal)
            .padding(.bottom, 20)
        }
        .onAppear {
            buildChoices()
            // Auto-play after a short delay
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                audio.speak(exercise.arabicTashkeel)
            }
        }
    }

    // MARK: - State

    private func buttonState(for idx: Int) -> ChoiceState {
        guard let sel = selectedIndex else { return .idle }
        if !hasChecked { return idx == sel ? .selected : .idle }
        if idx == correctIndex { return .correct }
        if idx == sel { return .wrong }
        return .idle
    }

    private func selectChoice(_ idx: Int) {
        guard !hasChecked else { return }
        withAnimation(.spring(response: 0.2)) { selectedIndex = idx }
    }

    // MARK: - Build choices

    private func buildChoices() {
        let correct = exercise.phonetic
        let distractors = AppRepository.shared.allExercises
            .filter { $0.level != exercise.level && !$0.phonetic.isEmpty }
            .shuffled()
            .prefix(2)
            .map { $0.phonetic }

        var all = [correct] + distractors
        all.shuffle()
        choices = all
        correctIndex = all.firstIndex(of: correct) ?? 0
    }
}
