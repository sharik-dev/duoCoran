import SwiftUI

struct ProfileView: View {
    @Environment(AppState.self) private var appState
    
    var body: some View {
        ZStack {
            DuoTheme.bgDark.ignoresSafeArea()
            
            VStack(spacing: 20) {
                HStack {
                    Text("Profile")
                        .font(.system(size: 24, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                    Spacer()
                    Image(systemName: "gearshape")
                        .font(.system(size: 24))
                        .foregroundColor(DuoTheme.textSecondary)
                }
                .padding()
                
                // Avatar Placeholder
                Circle()
                    .fill(DuoTheme.duoBlue)
                    .frame(width: 100, height: 100)
                    .overlay(
                        Circle().stroke(DuoTheme.duoBlueDark, lineWidth: 4)
                    )
                    .shadow(radius: 5)
                
                Text(appState.language == .fr ? "Utilisateur" : "User")
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                
                // Stats Card
                VStack(spacing: 15) {
                    HStack {
                        StatItem(icon: "flame.fill", color: .orange, value: "\(appState.streak)", label: appState.language == .fr ? "Série" : "Streak")
                        Spacer()
                        StatItem(icon: "bolt.fill", color: .yellow, value: "\(appState.maxCompletedLevel * 15) XP", label: "XP Total")
                    }
                    HStack {
                        StatItem(icon: "crown.fill", color: DuoTheme.duoYellow, value: "\(appState.maxCompletedLevel)", label: appState.language == .fr ? "Niveaux" : "Levels")
                        Spacer()
                    }
                }
                .padding()
                .background(DuoTheme.bgDarkSecondary)
                .cornerRadius(16)
                .padding(.horizontal)
                
                // Settings Section
                VStack(alignment: .leading, spacing: 15) {
                    Text(appState.language == .fr ? "Paramètres" : "Settings")
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    HStack {
                        Text(appState.language == .fr ? "Langue de l'application" : "App Language")
                            .foregroundColor(.white)
                        Spacer()
                        
                        Picker("Language", selection: Bindable(appState).language) {
                            ForEach(AppLanguage.allCases, id: \.self) { lang in
                                Text(lang.rawValue).tag(lang)
                            }
                        }
                        .tint(DuoTheme.duoBlue)
                    }
                }
                .padding()
                .background(DuoTheme.bgDarkSecondary)
                .cornerRadius(16)
                .padding(.horizontal)
                
                Spacer()
            }
        }
    }
}

struct StatItem: View {
    let icon: String
    let color: Color
    let value: String
    let label: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(color)
                .font(.system(size: 20))
            VStack(alignment: .leading) {
                Text(value)
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                Text(label)
                    .font(.system(size: 12, design: .rounded))
                    .foregroundColor(DuoTheme.textSecondary)
            }
        }
        .frame(minWidth: 120, alignment: .leading)
    }
}
