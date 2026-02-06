import SwiftUI

@main
struct AccessAIApp: App {
    @State private var isFirstLaunch: Bool = true
    
    var body: some Scene {
        WindowGroup {
            MainTabView()
                .fullScreenCover(isPresented: $isFirstLaunch) {
                    WelcomeView(isFirstLaunch: $isFirstLaunch)
                }
        }
    }
}
