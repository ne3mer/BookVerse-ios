import SwiftUI

struct RootView: View {
    init() {
        UITabBar.appearance().unselectedItemTintColor = UIColor.gray
        UITabBar.appearance().barTintColor = UIColor(Color.Theme.background)
    }
    
    var body: some View {
        TabView {
            GalaxyView()
                .tabItem {
                    Label("Galaxy", systemImage: "sparkles")
                }
            
            SummaryComposerFlowView()
                .tabItem {
                    Label("Add", systemImage: "plus.circle.fill")
                }
            
            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.fill")
                }
        }
        .accentColor(Color.Theme.accentCyan)
    }
}
