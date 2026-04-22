# LoginKit

A reusable Swift Package (SPM) that provides a fully-formed SwiftUI login screen with local field validation and a callback-based result API. The host app is responsible for actual authentication — the package stays decoupled.

---

## Requirements

- iOS 16+
- Xcode 15+
- Swift 5.9+

---

## Adding LoginKit to your project

### Local package (same machine / monorepo)

1. In Xcode, open your project.
2. **File → Add Package Dependencies… → Add Local…**
3. Select the `login/` folder (this repository root).
4. Choose the `LoginKit` library product and add it to your app target.

### Remote package (hosted on Git)

```
https://github.com/your-org/login
```

In `Package.swift`:

```swift
.package(url: "https://github.com/your-org/login", from: "1.0.0")
```

---

## Usage

```swift
import LoginKit

struct ContentView: View {
    @State private var credentials: LoginCredentials?

    var body: some View {
        if let creds = credentials {
            Text("Logged in as \(creds.email)")
        } else {
            LoginView(
                onSuccess: { creds in
                    // credentials validated — perform your own auth here
                    credentials = creds
                },
                onFailure: { errorMessage in
                    // field-level validation error; already shown inline in the UI
                    print(errorMessage)
                }
            )
        }
    }
}
```

---

## Public API

| Symbol | Kind | Description |
|---|---|---|
| `LoginView` | `View` | Drop-in SwiftUI login screen |
| `LoginCredentials` | `struct` | Value type holding `email` and `password` |
| `LoginValidator` | `struct` | Static `validate(email:password:)` returning `ValidationResult` |
| `LoginViewModel` | `ObservableObject` | Backing view model; expose directly for custom UIs |

### Validation rules

- Email must not be blank.
- Email must match `[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}`.
- Password must not be blank.

---

## Demo app

`../LoginDemo/` is a companion Xcode project that consumes `LoginKit` as a local SPM dependency and demonstrates the full login → welcome → sign-out flow.
Open `LoginDemo/LoginDemo.xcodeproj` in Xcode to run it on the simulator.
