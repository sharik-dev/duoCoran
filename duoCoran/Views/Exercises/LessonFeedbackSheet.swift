import SwiftUI

struct LessonFeedbackSheet: View {
    let isCorrect: Bool
    let onContinue: () -> Void
    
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
                
                // Share and Flag icons (from screenshot)
                HStack(spacing: 15) {
                    Image(systemName: "square.and.arrow.up")
                    Image(systemName: "flag")
                }
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(isCorrect ? DuoTheme.duoGreenDark : DuoTheme.duoRedDark)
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
