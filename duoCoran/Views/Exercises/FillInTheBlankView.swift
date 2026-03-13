import SwiftUI

struct FillInTheBlankView: View {
    @Environment(AppState.self) private var appState

    let exercise: Exercise
    let onCheck: (Bool) -> Void

    private let audio = AudioService.shared

    private struct WordPair {
        let arabic: String
        let phonetic: String
    }

    /// Word pairs (arabic + phonetic) shuffled once on appear
    @State private var shuffledPairs: [WordPair] = []
    /// Indices into shuffledPairs that the user has selected, in tap order
    @State private var selectedIndices: [Int] = []
    @State private var hasChecked = false

    var body: some View {
        VStack(spacing: 20) {

            // Instruction
            HStack {
                Text(appState.language == .fr ? "Complète la phrase" : "Complete the sentence")
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                Spacer()
            }
            .padding(.horizontal)

            // ── Arabic reference card: tashkeel + phonetic + play ──
            HStack(spacing: 12) {
                // Play button
                Button { audio.speak(exercise.arabicTashkeel) } label: {
                    ZStack {
                        Circle()
                            .fill(audio.isPlaying ? DuoTheme.duoGreenDark : DuoTheme.duoGreen.opacity(0.2))
                            .frame(width: 44, height: 44)
                        Image(systemName: audio.isPlaying ? "stop.fill" : "speaker.wave.2.fill")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(DuoTheme.duoGreen)
                    }
                }
                .buttonStyle(PlainButtonStyle())

                VStack(alignment: .trailing, spacing: 3) {
                    // Arabic with tashkeel
                    Text(exercise.arabicTashkeel)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.trailing)
                        .environment(\.layoutDirection, .rightToLeft)
                    // Phonetic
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

            // Character + translation bubble
            HStack(alignment: .top, spacing: 12) {
                Circle()
                    .fill(DuoTheme.duoPurple.opacity(0.3))
                    .frame(width: 64, height: 64)
                    .overlay(
                        Text("👳‍♂️")
                            .font(.system(size: 38))
                    )

                VStack(alignment: .leading, spacing: 4) {
                    Text(appState.language == .fr ? exercise.translationFr : exercise.translationEn)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(DuoTheme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(12)
                .background(DuoTheme.bgDarkSecondary)
                .cornerRadius(14)
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(DuoTheme.borderDark, lineWidth: 1.5)
                )

                Spacer()
            }
            .padding(.horizontal)

            // Answer assembly area
            VStack(alignment: .trailing, spacing: 10) {
                // Selected words (RTL)
                FlowLayout(spacing: 8) {
                    ForEach(Array(selectedIndices.enumerated()), id: \.offset) { pos, idx in
                        WordChip(word: shuffledPairs[idx].arabic, phonetic: shuffledPairs[idx].phonetic, style: .selected)
                            .onTapGesture {
                                if !hasChecked { deselectAt(position: pos) }
                            }
                    }
                    // Remaining blank slots
                    let blanks = exercise.exerciseWords.count - selectedIndices.count
                    if blanks > 0 {
                        ForEach(0..<blanks, id: \.self) { _ in
                            DashedBlank()
                        }
                    }
                }
                .environment(\.layoutDirection, .rightToLeft)
            }
            .frame(maxWidth: .infinity, alignment: .trailing)
            .padding(14)
            .background(DuoTheme.bgDarkSecondary)
            .cornerRadius(16)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(DuoTheme.borderDark, lineWidth: 1.5)
            )
            .padding(.horizontal)

            Spacer()

            // Word bank
            FlowLayout(spacing: 10) {
                ForEach(Array(shuffledPairs.enumerated()), id: \.offset) { idx, pair in
                    let isUsed = selectedIndices.contains(idx)
                    WordChip(word: pair.arabic, phonetic: pair.phonetic, style: isUsed ? .used : .available)
                        .onTapGesture {
                            if !isUsed && !hasChecked { selectIndex(idx) }
                        }
                }
            }
            .environment(\.layoutDirection, .rightToLeft)
            .padding(.horizontal)

            Spacer()

            // Check button
            DuoButton(
                title: appState.language == .fr ? "VÉRIFIER" : "CHECK",
                style: selectedIndices.count == exercise.exerciseWords.count ? .primary : .disabled
            ) {
                checkAnswer()
            }
            .padding(.horizontal)
            .padding(.bottom, 20)
        }
        .onAppear {
            shuffledPairs = zip(exercise.exerciseWords, exercise.phoneticWords)
                .map { WordPair(arabic: $0.0, phonetic: $0.1) }
                .shuffled()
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
        let userAnswer = selectedIndices.map { shuffledPairs[$0].arabic }.joined(separator: " ")
        let isCorrect = userAnswer == exercise.arabic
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

// MARK: - Word chip

enum WordChipStyle { case available, selected, used }

struct WordChip: View {
    let word: String
    let phonetic: String
    let style: WordChipStyle

    var body: some View {
        VStack(spacing: 2) {
            Text(word)
                .font(.system(size: 19, weight: .bold))
                .foregroundColor(textColor)
            Text(phonetic)
                .font(.system(size: 10, weight: .medium, design: .serif))
                .italic()
                .foregroundColor(phoneticColor)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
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

    private var phoneticColor: Color {
        switch style {
        case .available: return DuoTheme.textSecondary
        case .selected:  return DuoTheme.duoBlue.opacity(0.7)
        case .used:      return .clear
        }
    }

    private var bgColor: Color {
        switch style {
        case .available: return DuoTheme.bgDarkSecondary
        case .selected:  return DuoTheme.duoBlue.opacity(0.1)
        case .used:      return Color.clear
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

// MARK: - Dashed blank placeholder

struct DashedBlank: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 8)
            .stroke(DuoTheme.borderDark, style: StrokeStyle(lineWidth: 2, dash: [6, 4]))
            .frame(width: 52, height: 56)
    }
}

// MARK: - Flow layout

struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let rows = computeRows(proposal: proposal, subviews: subviews)
        var height: CGFloat = 0
        for row in rows {
            let rowHeight = row.map { $0.sizeThatFits(.unspecified).height }.max() ?? 0
            height += rowHeight + spacing
        }
        return CGSize(width: proposal.width ?? 0, height: max(0, height - spacing))
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let rows = computeRows(proposal: proposal, subviews: subviews)
        var y = bounds.minY
        for row in rows {
            let rowHeight = row.map { $0.sizeThatFits(.unspecified).height }.max() ?? 0
            var x = bounds.minX
            for subview in row {
                let size = subview.sizeThatFits(.unspecified)
                subview.place(at: CGPoint(x: x, y: y), proposal: ProposedViewSize(size))
                x += size.width + spacing
            }
            y += rowHeight + spacing
        }
    }

    private func computeRows(proposal: ProposedViewSize, subviews: Subviews) -> [[LayoutSubview]] {
        var rows: [[LayoutSubview]] = [[]]
        var width: CGFloat = 0
        let maxWidth = proposal.width ?? .infinity
        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if width + size.width > maxWidth && !rows.last!.isEmpty {
                rows.append([subview])
                width = size.width + spacing
            } else {
                rows[rows.count - 1].append(subview)
                width += size.width + spacing
            }
        }
        return rows
    }
}
