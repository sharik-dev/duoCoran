import SwiftUI

struct LessonFeedbackSheet: View {
    let isCorrect: Bool
    let onContinue: () -> Void

    @State private var showShareInfo = false
    @State private var showFlagInfo = false

    var body: some View {
        VStack(spacing: 20) {
            HStack {
                // Icon and Status text
                if isCorrect {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(DuoTheme.duoGreenDark)
                        .font(.system(size: 30))
                    Text("Amazing!")
                        .font(.system(size: 24, weight: .bold, design: .rounded))
                        .foregroundColor(DuoTheme.duoGreenDark)
                } else {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(DuoTheme.duoRedDark)
                        .font(.system(size: 30))
                    Text("Incorrect")
                        .font(.system(size: 24, weight: .bold, design: .rounded))
                        .foregroundColor(DuoTheme.duoRedDark)
                }

                Spacer()

                // Share and Flag icons
                HStack(spacing: 15) {
                    Button { showShareInfo = true } label: {
                        Image(systemName: "square.and.arrow.up")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(isCorrect ? DuoTheme.duoGreenDark : DuoTheme.duoRedDark)
                    }
                    .buttonStyle(PlainButtonStyle())

                    Button { showFlagInfo = true } label: {
                        Image(systemName: "flag")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(isCorrect ? DuoTheme.duoGreenDark : DuoTheme.duoRedDark)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .padding(.horizontal)
            
            DuoButton(
                title: "CONTINUE",
                style: isCorrect ? .primary : .danger,
                action: onContinue
            )
            .padding(.horizontal)
            .padding(.bottom, 20)
        }
        .padding(.top, 24)
        .background(isCorrect ? DuoTheme.duoGreen.opacity(0.15) : DuoTheme.duoRed.opacity(0.15))
        .background(.ultraThinMaterial)
        .cornerRadius(24, corners: [.topLeft, .topRight])
        .sheet(isPresented: $showShareInfo) {
            FeedbackActionSheet(
                icon: "square.and.arrow.up",
                color: DuoTheme.duoBlue,
                title: "Partager / Share",
                message: "Partage ta progression avec tes amis et invite-les à apprendre le Coran !\nShare your progress with friends and invite them to learn the Quran!"
            )
            .presentationDetents([.fraction(0.38)])
            .presentationBackground(DuoTheme.bgDarkSecondary)
        }
        .sheet(isPresented: $showFlagInfo) {
            FeedbackActionSheet(
                icon: "flag",
                color: DuoTheme.duoYellow,
                title: "Signaler / Report",
                message: "Tu penses qu'il y a une erreur dans cet exercice ? Signale-le pour nous aider à améliorer l'application.\nThink there's a mistake in this exercise? Report it to help us improve."
            )
            .presentationDetents([.fraction(0.38)])
            .presentationBackground(DuoTheme.bgDarkSecondary)
        }
    }
}

// MARK: - Feedback action sheet

private struct FeedbackActionSheet: View {
    let icon: String
    let color: Color
    let title: String
    let message: String

    var body: some View {
        VStack(spacing: 16) {
            Capsule()
                .fill(DuoTheme.borderDark)
                .frame(width: 40, height: 4)
                .padding(.top, 12)

            Image(systemName: icon)
                .font(.system(size: 40))
                .foregroundColor(color)
                .padding(.top, 4)

            Text(title)
                .font(.system(size: 20, weight: .bold, design: .rounded))
                .foregroundColor(.white)

            Text(message)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(DuoTheme.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 28)

            Spacer()
        }
    }
}

// Helper for rounded specific corners
extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        return Path(path.cgPath)
    }
}
