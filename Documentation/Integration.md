# Integrate PassyCoreMSAL

## Configure the host app

1. Get the client ID, authority URL, API resource identifier, and redirect URI from your Microsoft app registration and tenant configuration. The SDK requests the `<resourceID>/.default` scope.
2. Register the redirect URI's scheme under **URL Types** in your iOS target. Forward the authentication redirect URL from your app or scene handler to `MSALServices.handleCallbackURI(url:)`.
3. Configure the keychain access group for the app's MSAL token cache. If you use `MSALServices.keyChainName`, set it to the group provisioned for the app before initialization.

## Request a token interactively

Keep the `MSALServices` instance for subsequent token requests. Construct it with the visible view controller that will present the sign-in flow.

```swift
import PassyCoreMSAL
import UIKit

@MainActor
func startSignIn(resourceID: String,
                 clientID: String,
                 authority: String,
                 redirectURI: String,
                 presenter: UIViewController,
                 completion: @escaping (Result<AuthenticationTokenResult, Error>) -> Void) throws -> MSALServices? {
    let service = MSALServices(resourceID: resourceID,
                               clientID: clientID,
                               authority: authority,
                               redirectURI: redirectURI,
                               with: presenter)
    guard try service.initialize() else { return nil }
    try service.getTokenInteractiveAsync(with: completion)
    return service
}
```

Call this from the sign-in action. Handle thrown setup errors, a `nil` return when initialization fails, and the callback's `Result`. Inspect the returned `AuthenticationTokenResult` for `canceled`, `isFaulted`, and a usable `token` before authenticating API requests. Perform UI updates on the main actor.

When an account is available in `userAccount`, use it with `tryGetTokenSilentForAccountAsync(account:with:)` for a later silent acquisition. Keep authentication tokens out of application logs.
