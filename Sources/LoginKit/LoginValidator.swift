import Foundation

public struct LoginValidator {

    public static func validate(email: String, password: String) -> ValidationResult {
        if email.trimmingCharacters(in: .whitespaces).isEmpty {
            return .failure("Email cannot be empty.")
        }
        if !isValidEmail(email) {
            return .failure("Please enter a valid email address.")
        }
        if password.isEmpty {
            return .failure("Password cannot be empty.")
        }
        return .success
    }

    private static func isValidEmail(_ email: String) -> Bool {
        let pattern = "[A-Z0-9a-z._%+\\-]+@[A-Za-z0-9.\\-]+\\.[A-Za-z]{2,}"
        let regex = try? NSRegularExpression(pattern: pattern)
        let range = NSRange(email.startIndex..., in: email)
        return regex?.firstMatch(in: email, range: range) != nil
    }

    public enum ValidationResult: Equatable {
        case success
        case failure(String)
    }
}
