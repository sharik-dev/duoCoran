import SwiftUI

struct RebuildVerseView: View {
    @Environment(AppState.self) private var appState

    let exercise: Exercise
    let onCheck: (Bool) -> Void

    private let audio = AudioService.shared

    @State private var shuffledWords: [String] = []
    @State private var selectedIndices: [Int] = []
    @State private var hasChecked = false

    /// Phonetic split into individual words
    private var words: [String] {
        exercise.phonetic.components(separatedBy: " ").filter { !$0.isEmpty }
    }

    var body: some View {
        VStack(spacing: 20) {

            // Instruction
            HStack {
                Text(appState.language == .fr
                     ? "Remets les mots dans l'ordre"
                     : "Put the words in the right order")
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                Spacer()
            }
            .padding(.horizontal)

            // Arabic reference card + play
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

            // Answer assembly area
            VStack(alignment: .leading) {
                FlowLayout(spacing: 8) {
                    ForEach(Array(selectedIndices.enumerated()), id: \.offset) { pos, idx in
                        PhoneticChip(word: shuffledWords[idx], style: .selected)
                            .onTapGesture {
                                if !hasChecked { deselectAt(position: pos) }
                            }
                    }
                    let blanks = words.count - selectedIndices.count
                    if blanks > 0 {
                        ForEach(0..<blanks, id: \.self) { _ in
                            PhoneticBlank()
                        }
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(14)
            .background(DuoTheme.bgDarkSecondary)
            .cornerRadius(16)
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(DuoTheme.borderDark, lineWidth: 1.5))
            .padding(.horizontal)

            Spacer()

            // Word bank
            FlowLayout(spacing: 10) {
                ForEach(Array(shuffledWords.enumerated()), id: \.offset) { idx, word in
                    let isUsed = selectedIndices.contains(idx)
                    PhoneticChip(word: word, style: isUsed ? .used : .available)
                        .onTapGesture {
                            if !isUsed && !hasChecked { selectIndex(idx) }
                        }
                }
            }
            .padding(.horizontal)

            Spacer()

            DuoButton(
                title: appState.language == .fr ? "VÉRIFIER" : "CHECK",
                style: selectedIndices.count == words.count ? .primary : .disabled
            ) {
                checkAnswer()
            }
            .padding(.horizontal)
            .padding(.bottom, 20)
        }
        .onAppear {
            shuffledWords = words.shuffled()
        }
    }

    // MARK: - Logic

    private func selectIndex(_ idx: Int) {
        withAnimation(.spring(response: 0.3)) {
            selectedIndices.append(idx)
        }
    }

    private func deselectAt(position: Int) {
        withAnimation(.spring(response: 0.3)) {
            selectedIndices.remove(at: position)
        }
    }

    private func checkAnswer() {
        hasChecked = true
        let userAnswer = selectedIndices.map { shuffledWords[$0] }.joined(separator: " ")
        let isCorrect = userAnswer == exercise.phonetic
        onCheck(isCorrect)

        if !isCorrect {
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                withAnimation {
                    selectedIndices.removeAll()
                    hasChecked = false
                }
            }
        }
    }
}

// MARK: - Phonetic word chip

struct PhoneticChip: View {
    let word: String
    let style: WordChipStyle

    var body: some View {
        Text(word)
            .font(.system(size: 15, weight: .medium, design: .serif))
            .italic()
            .foregroundColor(textColor)
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background(bgColor)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(borderColor, lineWidth: 2)
            )
            .shadow(color: shadowColor, radius: 0, x: 0, y: 3)
            .opacity(style == .used ? 0 : 1)
    }

    private var textColor: Color {
        switch style {
        case .available: return .white
        case .selected:  return DuoTheme.duoBlue
        case .used:      return .clear
        }
    }

    private var bgColor: Color {
        switch style {
        case .available: return DuoTheme.bgDarkSecondary
        case .selected:  return DuoTheme.duoBlue.opacity(0.1)
        case .used:      return .clear
        }
    }

    private var borderColor: Color {
        switch style {
        case .available: return DuoTheme.borderDark
        case .selected:  return DuoTheme.duoBlue
        case .used:      return DuoTheme.borderDark.opacity(0.4)
        }
    }

    private var shadowColor: Color {
        switch style {
        case .available: return .black.opacity(0.25)
        case .selected:  return DuoTheme.duoBlue.opacity(0.3)
        case .used:      return .clear
        }
    }
}

// MARK: - Phonetic dashed blank

struct PhoneticBlank: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 8)
            .stroke(DuoTheme.borderDark, style: StrokeStyle(lineWidth: 2, dash: [6, 4]))
            .frame(width: 64, height: 38)
    }
}
