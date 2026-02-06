import SwiftUI

struct WelcomeView: View {
    @Binding var isFirstLaunch: Bool
    
    var body: some View {
        ZStack {
            // Background Gradient
            AppGradients.primary
                .ignoresSafeArea()
            
            VStack(spacing: 40) {
                Spacer()
                
                // Animated Icon
                PulsingSymbol(systemName: "sparkles")
                
                // Welcome Text
                VStack(spacing: 16) {
                    Text("Welcome to AccessAI")
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                    
                    Text("Simplifying communication for everyone.")
                        .font(.title3)
                        .foregroundColor(.white.opacity(0.9))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                
                Spacer()
                
                // Start Button
                Button(action: {
                    isFirstLaunch = false
                }) {
                    Text("Get Started")
                        .font(.headline)
                        .foregroundColor(.blue)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.white)
                        .cornerRadius(16)
                        .shadow(radius: 10)
                        .contentShape(Rectangle())
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 50)
            }
        }
    }
}
