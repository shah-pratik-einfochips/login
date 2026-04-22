import Foundation
import Combine

@MainActor
public final class LoginViewModel: ObservableObject {

    @Published public var email: String = ""
    @Published public var password: String = ""
    @Published public var isPasswordVisible: Bool = false
    @Published public var validationError: String? = nil

    public var onSuccess: ((LoginCredentials) -> Void)?
    public var onFailure: ((String) -> Void)?

    public init(
        onSuccess: ((LoginCredentials) -> Void)? = nil,
        onFailure: ((String) -> Void)? = nil
    ) {
        self.onSuccess = onSuccess
        self.onFailure = onFailure
    }

    public func login() {
        validationError = nil
        let result = LoginValidator.validate(email: email, password: password)
        switch result {
        case .success:
            let credentials = LoginCredentials(email: email, password: password)
            onSuccess?(credentials)
        case .failure(let message):
            validationError = message
            onFailure?(message)
        }
    }

    public func clearFields() {
        email = ""
        password = ""
        validationError = nil
        isPasswordVisible = false
    }
}
