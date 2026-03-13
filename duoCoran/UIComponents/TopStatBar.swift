import SwiftUI

// MARK: - Top stat bar

struct TopStatBar: View {
    let streak: Int
    let hearts: Int

    @State private var activeModal: StatInfoKind?

    var body: some View {
        HStack(spacing: 20) {
            Spacer()

            // Streak
            Button { activeModal = .streak } label: {
                HStack(spacing: 4) {
                    Image(systemName: "flame.fill")
                        .foregroundColor(streak > 0 ? .orange : DuoTheme.textSecondary)
                    Text("\(streak)")
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundColor(streak > 0 ? .orange : DuoTheme.textSecondary)
                }
            }
            .buttonStyle(PlainButtonStyle())

            // Hearts
            Button { activeModal = .hearts } label: {
                HStack(spacing: 4) {
                    Image(systemName: "heart.fill")
                        .foregroundColor(DuoTheme.duoRed)
                    Text("\(hearts)")
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundColor(DuoTheme.duoRed)
                }
            }
            .buttonStyle(PlainButtonStyle())
        }
        .padding(.horizontal)
        .padding(.top, 10)
        .padding(.bottom, 10)
        .background(DuoTheme.bgDarkSecondary)
        .sheet(item: $activeModal) { kind in
            StatInfoSheet(kind: kind, streak: streak, hearts: hearts)
                .presentationDetents([.fraction(0.38)])
                .presentationBackground(DuoTheme.bgDarkSecondary)
        }
    }
}

// MARK: - Modal kind

enum StatInfoKind: Identifiable {
    case streak, hearts
    var id: Self { self }
}

// MARK: - Stat info sheet

struct StatInfoSheet: View {
    let kind: StatInfoKind
    let streak: Int
    let hearts: Int

    var body: some View {
        VStack(spacing: 16) {
            Capsule()
                .fill(DuoTheme.borderDark)
                .frame(width: 40, height: 4)
                .padding(.top, 12)

            Image(systemName: iconName)
                .font(.system(size: 40))
                .foregroundColor(iconColor)
                .padding(.top, 4)

            Text(title)
                .font(.system(size: 20, weight: .bold, design: .rounded))
                .foregroundColor(.white)

            Text(infoText)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(DuoTheme.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)

            Spacer()
        }
    }

    private var iconName: String {
        switch kind {
        case .streak:  return "flame.fill"
        case .hearts:  return "heart.fill"
        }
    }

    private var iconColor: Color {
        switch kind {
        case .streak:  return .orange
        case .hearts:  return DuoTheme.duoRed
        }
    }

    private var title: String {
        switch kind {
        case .streak:
            return "Série · \(streak) jour\(streak != 1 ? "s" : "")"
        case .hearts:
            return "Vies · \(hearts)"
        }
    }

    private var infoText: String {
        switch kind {
        case .streak:
            return "Pratique chaque jour pour maintenir ta série. Une série perdue repart à zéro !"
        case .hearts:
            return "Tu perds une vie à chaque mauvaise réponse. À 0 vie, tu ne peux plus jouer."
        }
    }
}
