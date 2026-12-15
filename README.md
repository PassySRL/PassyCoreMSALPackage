# PassyCoreMSAL

PassyCoreMSAL adds Microsoft sign-in and token acquisition to the Passy Apple SDK.

## Requirements

- iOS 15.6 or later.
- A Microsoft app registration with a redirect URI for the host app.
- Swift Package Manager resolves Microsoft MSAL and the exact PassyCore version declared for this release.

## Install in Xcode

1. Choose **File → Add Package Dependencies** and paste the package URL from the release details.
2. Select the version for your integration and add the `PassyCoreMSAL` product to your iOS target.
3. Use `import PassyCoreMSAL` in Swift files that handle Microsoft sign-in.

If the app also declares Core directly, use a version requirement that includes the Core version shown in the release details.

See the [integration guide](Documentation/Integration.md) for app configuration, redirect handling, and token acquisition.

## Release details

- Package URL `https://github.com/PassySRL/PassyCoreMSALPackage.git`
- SwiftPM version [1.0.114](https://github.com/PassySRL/PassyCoreMSALPackage/releases/tag/1.0.114)
- Requires [PassyCorePackage 1.0.57](https://github.com/PassySRL/PassyCorePackage/releases/tag/1.0.57) exactly
