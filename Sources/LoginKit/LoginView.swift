import SwiftUI

public struct LoginView: View {

    @StateObject private var viewModel: LoginViewModel

    public init(
        onSuccess: @escaping (LoginCredentials) -> Void,
        onFailure: @escaping (String) -> Void = { _ in }
    ) {
        _viewModel = StateObject(wrappedValue: LoginViewModel(
            onSuccess: onSuccess,
            onFailure: onFailure
        ))
    }

    public var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                VStack(spacing: 8) {
                    Image(systemName: "person.circle.fill")
                        .font(.system(size: 72))
                        .foregroundStyle(.blue)

                    Text("Welcome Back")
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text("Sign in to your account")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding(.top, 40)

                VStack(spacing: 16) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Email")
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundStyle(.secondary)

                        HStack {
                            Image(systemName: "envelope")
                                .foregroundStyle(.secondary)
                            TextField("Enter your email", text: $viewModel.email)
                                .textContentType(.emailAddress)
                                .keyboardType(.emailAddress)
                                .autocorrectionDisabled()
                                .textInputAutocapitalization(.never)
                        }
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.accentColor.opacity(0.3), lineWidth: 1)
                        )
                    }

                    VStack(alignment: .leading, spacing: 6) {
                        Text("Password")
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundStyle(.secondary)

                        HStack {
                            Image(systemName: "lock")
                                .foregroundStyle(.secondary)
                            if viewModel.isPasswordVisible {
                                TextField("Enter your password", text: $viewModel.password)
                                    .textContentType(.password)
                            } else {
                                SecureField("Enter your password", text: $viewModel.password)
                                    .textContentType(.password)
                            }
                            Button {
                                viewModel.isPasswordVisible.toggle()
                            } label: {
                                Image(systemName: viewModel.isPasswordVisible ? "eye.slash" : "eye")
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.accentColor.opacity(0.3), lineWidth: 1)
                        )
                    }

                    if let error = viewModel.validationError {
                        HStack {
                            Image(systemName: "exclamationmark.circle.fill")
                                .foregroundStyle(.red)
                            Text(error)
                                .font(.caption)
                                .foregroundStyle(.red)
                            Spacer()
                        }
                        .padding(.horizontal, 4)
                        .transition(.opacity.combined(with: .move(edge: .top)))
                    }

                    Button {
                        withAnimation {
                            viewModel.login()
                        }
                    } label: {
                        Text("Sign In")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.accentColor)
                            .cornerRadius(12)
                    }
                    .padding(.top, 8)
                }
                .padding(.horizontal, 24)

                Spacer()
            }
        }
        .animation(.easeInOut(duration: 0.2), value: viewModel.validationError)
    }
}

#Preview {
    LoginView(
        onSuccess: { credentials in
            print("Login success: \(credentials.email)")
        },
        onFailure: { error in
            print("Login error: \(error)")
        }
    )
}
