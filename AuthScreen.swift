import SwiftUI

// Make sure you have exactly one AuthScreen enum in your project — remove duplicates.
// Example AuthScreen -- adjust to match your app's cases and associated values:
enum AuthScreen {
    case signOut
    case signIn
    case signUp
    case home
    case search
    case profile
    case collection
    case cart
    case editProfile
    case checkout(selectedBooks: [Book])
    case submit([Book])        // carries purchased books to submit/confirmation
}
