import Foundation

/// A simple rule-based engine for simplifying complex text.
/// Designed for offline use on iOS.
struct SimplifierEngine {
    
    /// A dictionary mapping complex words to their simpler synonyms.
    private static let replacements: [String: String] = [
        "utilize": "use",
        "approximately": "about",
        "individuals": "people",
        "assistance": "help",
        "numerous": "many",
        "demonstrate": "show",
        "terminate": "end",
        "facilitate": "help",
        "objective": "goal",
        "subsequently": "later",
        "nevertheless": "however",
        "commence": "start",
        "endeavor": "try",
        "prior to": "before",
        "regarding": "about",
        "procure": "get",
        "sufficient": "enough"
    ]
    
    /// Simplifies the input text by replacing complex words with simpler alternatives.
    /// - Parameter text: The text to be simplified.
    /// - Returns: The simplified text.
    static func simplify(_ text: String) -> String {
        var processedText = text
        
        // Iterate through the replacement dictionary
        for (complex, simple) in replacements {
            // Case-insensitive replacement
            if let regex = try? NSRegularExpression(pattern: "\\b\(complex)\\b", options: .caseInsensitive) {
                let range = NSRange(location: 0, length: processedText.utf16.count)
                processedText = regex.stringByReplacingMatches(in: processedText, options: [], range: range, withTemplate: simple)
            }
        }
        
        // Capitalize the first letter of the result for better presentation
        return processedText.prefix(1).capitalized + processedText.dropFirst()
    }
}
