import SwiftUI

enum DuoButtonStyle {
    case primary    // Green
    case secondary  // Blue
    case danger     // Red
    case outline    // Transparent with border
    case disabled   // Gray matching Duo
}

struct DuoButton: View {
    let title: String
    let style: DuoButtonStyle
    let action: () -> Void
    
    @State private var isPressed = false
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 16, weight: .bold, design: .rounded))
                .foregroundColor(textColor)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(
                    ZStack {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(bottomColor)
                            .offset(y: isPressed ? 0 : 5)
                        
                        RoundedRectangle(cornerRadius: 16)
                            .fill(topColor)
                            .offset(y: isPressed ? 4 : 0)
                    }
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(borderColor, lineWidth: 2)
                        .offset(y: isPressed ? 4 : 0)
                )
        }
        .buttonStyle(PlainButtonStyle())
        .padding(.bottom, 5) // Space for the 3d offset
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in
                    if style != .disabled {
                        withAnimation(.interactiveSpring(response: 0.2, dampingFraction: 0.5)) {
                            isPressed = true
                        }
                    }
                }
                .onEnded { _ in
                    if style != .disabled {
                        withAnimation(.interactiveSpring(response: 0.2, dampingFraction: 0.5)) {
                            isPressed = false
                        }
                    }
                }
        )
        .disabled(style == .disabled)
    }
    
    // MARK: Colors
    private var topColor: Color {
        switch style {
        case .primary: return DuoTheme.duoGreen
        case .secondary: return DuoTheme.duoBlue
        case .danger: return DuoTheme.duoRed
        case .outline: return Color.clear
        case .disabled: return DuoTheme.buttonBgDisabled
        }
    }
    
    private var bottomColor: Color {
        switch style {
        case .primary: return DuoTheme.duoGreenDark
        case .secondary: return DuoTheme.duoBlueDark
        case .danger: return DuoTheme.duoRedDark
        case .outline: return DuoTheme.borderDark // A bit darker border for outline
        case .disabled: return DuoTheme.borderDark
        }
    }
    
    private var borderColor: Color {
        switch style {
        case .outline: return DuoTheme.borderDark
        case .disabled: return DuoTheme.borderDark
        default: return .clear
        }
    }
    
    private var textColor: Color {
        switch style {
        case .outline: return DuoTheme.textSecondary
        case .disabled: return DuoTheme.textSecondary
        default: return .white
        }
    }
}
