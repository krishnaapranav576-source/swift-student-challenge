import SwiftUI

struct ReadabilityView: View {
    @State private var previewText: String = "Accessibility improves the experience for everyone. Good design is inclusive design."
    @State private var textSize: Double = 18
    @State private var isHighContrast: Bool = false
    @State private var isBold: Bool = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(uiColor: .systemGroupedBackground)
                    .ignoresSafeArea()
                
                VStack(spacing: 24) {
                    // Controls
                    GlassCardView {
                        VStack(spacing: 20) {
                            // Size Slider
                            VStack(alignment: .leading) {
                                HStack {
                                    Image(systemName: "textformat.size")
                                    Text("Text Size: \(Int(textSize))")
                                }
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                                
                                Slider(value: $textSize, in: 14...36, step: 1)
                                    .accentColor(.blue)
                            }
                            
                            Divider()
                            
                            // Toggles
                            Toggle(isOn: $isHighContrast) {
                                Label("High Contrast", systemImage: "circle.lefthalf.filled")
                            }
                            
                            Toggle(isOn: $isBold) {
                                Label("Bold Text", systemImage: "bold")
                            }
                        }
                    }
                    
                    // Live Preview
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Preview")
                            .font(.headline)
                            .foregroundColor(.secondary)
                            .padding(.leading, 4)
                        
                        TextEditor(text: $previewText)
                            .font(.system(size: textSize, weight: isBold ? .bold : .regular))
                            .foregroundColor(isHighContrast ? .white : .primary)
                            .padding()
                            .background(isHighContrast ? Color.black : Color(uiColor: .secondarySystemGroupedBackground))
                            .cornerRadius(16)
                            .shadow(radius: 2)
                            .frame(maxHeight: .infinity)
                            .overlay(
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                            )
                    }
                }
                .padding()
            }
            .navigationTitle("Readability")
        }
    }
}
