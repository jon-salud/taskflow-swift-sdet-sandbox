import Foundation

public struct TaskIdValidator {
    public static let prefix = "TF"

    public static func isValid(_ raw: String) -> Bool {
        let trimmed = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        let parts = trimmed.split(separator: "-", omittingEmptySubsequences: false)
        guard parts.count == 2, parts[0] == prefix else { return false }
        let digits = parts[1]
        return digits.count >= 3 && digits.allSatisfy { $0.isNumber }
    }

    public static func extractPrefix(from raw: String) -> String? {
        guard isValid(raw) else { return nil }
        return raw
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .split(separator: "-")
            .first
            .map(String.init)
    }
}
