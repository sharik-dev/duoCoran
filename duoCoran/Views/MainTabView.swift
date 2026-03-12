import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    
    // We will inject AppState here
    @State private var appState = AppState()
    
    init() {
        // Customize tab bar appearance
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(DuoTheme.bgDarkSecondary)
        
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
        UITabBar.appearance().unselectedItemTintColor = UIColor(DuoTheme.textSecondary)
        UITabBar.appearance().tintColor = UIColor(DuoTheme.duoBlue)
    }
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HomePathView()
                .environment(appState)
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }
                .tag(0)
            
            ProfileView()
                .environment(appState)
                .tabItem {
                    Image(systemName: "person.fill")
                    Text("Profile")
                }
                .tag(1)
        }
        .accentColor(DuoTheme.duoBlue)
    }
}
