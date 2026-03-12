import SwiftUI

enum LevelState {
    case locked
    case current
    case completed
}

struct LevelNodeView: View {
    let level: Int
    let state: LevelState
    let action: () -> Void

    @State private var isBouncing = false

    var body: some View {
        VStack(spacing: 8) {
            Button(action: action) {
                ZStack {
                    // 3D shadow layer
                    Circle()
                        .fill(bottomColor)
                        .frame(width: 72, height: 72)
                        .offset(y: 6)

                    // Main circle
                    Circle()
                        .fill(topColor)
                        .frame(width: 72, height: 72)

                    // Inner icon
                    Image(systemName: iconSystemName)
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(iconColor)
                }
            }
            .buttonStyle(PlainButtonStyle())
            .disabled(state == .locked)
            .offset(y: state == .current && isBouncing ? -8 : 0)
            .animation(
                state == .current
                    ? Animation.easeInOut(duration: 0.9).repeatForever(autoreverses: true)
                    : .default,
                value: isBouncing
            )
            .onAppear {
                if state == .current { isBouncing = true }
            }

            // Stars rating below node
            HStack(spacing: 4) {
                ForEach(0..<3, id: \.self) { _ in
                    Image(systemName: state == .completed ? "star.fill" : "star")
                        .foregroundColor(state == .completed ? DuoTheme.duoYellow : DuoTheme.borderDark)
                        .font(.system(size: 11))
                }
            }
        }
    }

    // MARK: - Styling

    private var topColor: Color {
        switch state {
        case .locked: return DuoTheme.buttonBgDisabled
        case .current, .completed: return DuoTheme.duoGreen
        }
    }

    private var bottomColor: Color {
        switch state {
        case .locked: return DuoTheme.borderDark
        case .current, .completed: return DuoTheme.duoGreenDark
        }
    }

    private var iconColor: Color {
        switch state {
        case .locked: return DuoTheme.textSecondary
        case .current, .completed: return .white
        }
    }

    private var iconSystemName: String {
        switch state {
        case .locked: return "lock.fill"
        case .completed: return "checkmark"
        case .current: return currentIcon
        }
    }

    /// Cycles through 5 icon types to give visual variety like Duolingo
    private var currentIcon: String {
        switch level % 5 {
        case 1: return "star.fill"
        case 2: return "headphones"
        case 3: return "repeat"
        case 4: return "book.fill"
        default: return "sparkles"
        }
    }
}
