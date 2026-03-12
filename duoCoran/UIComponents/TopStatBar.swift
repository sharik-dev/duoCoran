import SwiftUI

struct TopStatBar: View {
    let language: AppLanguage
    let streak: Int
    let gems: Int
    let hearts: Int
    
    var body: some View {
        HStack(spacing: 20) {
            // Language Flag
            HStack(spacing: 4) {
                Text(flagEmoji)
                    .font(.system(size: 24))
            }
            
            Spacer()
            
            // Streak
            HStack(spacing: 4) {
                Image(systemName: "flame.fill")
                    .foregroundColor(streak > 0 ? .orange : DuoTheme.textSecondary)
                Text("\(streak)")
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                    .foregroundColor(streak > 0 ? .orange : DuoTheme.textSecondary)
            }
            
            // Gems
            HStack(spacing: 4) {
                Image(systemName: "hexagon.fill")
                    .foregroundColor(DuoTheme.duoBlue)
                Text("\(gems)")
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                    .foregroundColor(DuoTheme.duoBlue)
            }
            
            // Hearts
            HStack(spacing: 4) {
                Image(systemName: "heart.fill")
                    .foregroundColor(DuoTheme.duoRed)
                Text("\(hearts)")
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                    .foregroundColor(DuoTheme.duoRed)
            }
        }
        .padding(.horizontal)
        .padding(.top, 10)
        .padding(.bottom, 10)
        .background(DuoTheme.bgDarkSecondary)
    }
    
    private var flagEmoji: String {
        switch language {
        case .en: return "🇬🇧"
        case .fr: return "🇫🇷"
        }
    }
}
