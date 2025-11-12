import SwiftUI

struct AuthFlowView: View {
    @State private var currentScreen: AuthScreen = .signIn

    // Shared models
    @StateObject private var user = UserModel()
    @State private var selectedBooks: [Book] = []
    @State private var purchasedBooks: [Book] = []

    var body: some View {
        switch currentScreen {
        case .signOut:
            SignOutView(currentScreen: $currentScreen)

        case .signIn:
            SignInView(currentScreen: $currentScreen)
            
        case .signUp:
            SignUpView(currentScreen: $currentScreen)
            
        case .home:
            HomeView(currentScreen: $currentScreen)
            
        case .collection:
            CollectionView(currentScreen: $currentScreen)

        case .cart:
            CartView(currentScreen: $currentScreen)

        case .checkout(let books):
            CheckOutView(
                currentScreen: $currentScreen,
                user: user,
                selectedBooks: .constant(books),
                purchasedBooks: $purchasedBooks
            )

        case .submit:
            SubmitView(currentScreen: $currentScreen, purchasedBooks: purchasedBooks)

        case .profile:
            ProfileView(currentScreen: $currentScreen, user: user)

        case .editProfile:
            EditProfileView(currentScreen: $currentScreen, user: user)

        case .search:
            SearchView(currentScreen: $currentScreen)
        }
    }
}
