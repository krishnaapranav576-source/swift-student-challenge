import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            SimplifyView()
                .tabItem {
                    Label("Simplify", systemImage: "wand.and.stars")
                }
            
            ReadabilityView()
                .tabItem {
                    Label("Preview", systemImage: "eye")
                }
            
            AboutView()
                .tabItem {
                    Label("About", systemImage: "info.circle")
                }
        }
        .accentColor(.blue)
    }
}

// MARK: - About View
// Included here for simplicity as part of the tab structure requirements.

struct AboutView: View {
    var body: some View {
        NavigationStack {
            List {
                Section {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Image(systemName: "hand.raised.fingers.spread")
                                .foregroundColor(.blue)
                                .font(.largeTitle)
                            Text("AccessAI")
                                .font(.title.bold())
                        }
                        .padding(.vertical, 4)
                        
                        Text("Empowering everyone with accessible communication tools. This app runs completely offline to protect your privacy.")
                            .font(.body)
                            .foregroundColor(.secondary)
                    }
                    .padding(.vertical, 8)
                } header: {
                    Text("About")
                }
                
                Section {
                    Label("Offline Capable", systemImage: "wifi.slash")
                    Label("Privacy Focused", systemImage: "lock.shield")
                    Label("No Data Collection", systemImage: "person.badge.shield.checkmark")
                } header: {
                    Text("Features")
                }
                
                Section {
                    Text("Version 1.0.0")
                        .foregroundColor(.secondary)
                } footer: {
                    Text("Designed with care for accessibility.")
                }
            }
            .navigationTitle("About")
        }
    }
}
