import SwiftUI

struct SimplifyView: View {
    @State private var inputText: String = ""
    @State private var outputText: String = ""
    @State private var isSimplifying: Bool = false
    @FocusState private var isInputFocused: Bool
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(uiColor: .systemGroupedBackground)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Input Area
                        VStack(alignment: .leading) {
                            Text("Input Text")
                                .font(.headline)
                                .foregroundColor(.secondary)
                                .padding(.leading, 4)
                            
                            TextEditor(text: $inputText)
                                .frame(minHeight: 150)
                                .padding()
                                .background(Color(uiColor: .secondarySystemGroupedBackground))
                                .cornerRadius(16)
                                .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 2)
                                .focused($isInputFocused)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(Color.blue.opacity(0.3), lineWidth: 1)
                                )
                        }
                        
                        // Action Button
                        StyledButton(title: "Simplify Text", icon: "wand.and.stars") {
                            simplifyText()
                        }
                        .disabled(inputText.isEmpty)
                        .opacity(inputText.isEmpty ? 0.6 : 1)
                        
                        // Result Area
                        if !outputText.isEmpty {
                            GlassCardView {
                                VStack(alignment: .leading, spacing: 12) {
                                    HStack {
                                        Image(systemName: "text.quote")
                                            .foregroundColor(.blue)
                                        Text("Simplified Result")
                                            .font(.headline)
                                        Spacer()
                                        Button(action: copyToClipboard) {
                                            Image(systemName: "doc.on.doc")
                                                .foregroundColor(.secondary)
                                        }
                                    }
                                    
                                    Divider()
                                    
                                    Text(outputText)
                                        .font(.system(.body, design: .rounded))
                                        .padding(.top, 4)
                                }
                            }
                            .transition(.scale.combined(with: .opacity))
                        }
                        
                        Spacer()
                    }
                    .padding()
                }
            }
            .navigationTitle("Simplify")
            .toolbar {
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()
                    Button("Done") {
                        isInputFocused = false
                    }
                }
            }
        }
    }
    
    private func simplifyText() {
        // Haptic feedback
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.impactOccurred()
        
        withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
            outputText = SimplifierEngine.simplify(inputText)
        }
    }
    
    private func copyToClipboard() {
        UIPasteboard.general.string = outputText
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
    }
}
