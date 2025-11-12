import SwiftUI

// MARK: - SearchView
struct SearchView: View {
    @Binding var currentScreen: AuthScreen
    @State private var searchText: String = ""
    @State private var categories: [String] = ["Mystery", "Comedy", "Horror", "Fantasy", "Romance"]

    var body: some View {
        ZStack {
            LinearGradient.bookSmartBackground
                .ignoresSafeArea()

            VStack(spacing: 0) {
                // ========== MAIN CONTENT ==========
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        // Top Bar
                        HStack {
                            Button(action: {
                                currentScreen = .home
                            }) {
                                Image(systemName: "chevron.left")
                                    .foregroundColor(.white)
                                    .font(.system(size: 22, weight: .medium))
                            }

                            Spacer()

                            Image("booksmart-logo")
                                .resizable()
                                .scaledToFit()
                                .frame(height: 60)
                        }
                        .padding(.horizontal)
                        .padding(.top, 20)

                        // Search Bar
                        HStack {
                            ZStack(alignment: .leading) {
                                if searchText.isEmpty {
                                    Text("Search Book")
                                        .foregroundColor(.white.opacity(0.7))
                                        .padding(.leading, 18)
                                }
                                TextField("", text: $searchText)
                                    .padding(.leading, 15)
                                    .foregroundColor(.white)
                                    .font(.system(size: 16, weight: .medium))
                            }

                            Button(action: {}) {
                                Image(systemName: "magnifyingglass")
                                    .foregroundColor(.black)
                                    .padding()
                                    .background(Color.white)
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                            }
                        }
                        .padding(.vertical, 10)
                        .background(Color.white.opacity(0.1))
                        .cornerRadius(25)
                        .padding(.horizontal, 20)

                        // Categories
                        WrapHStack(items: categories, spacing: 12) { category in
                            HStack {
                                Text(category)
                                    .foregroundColor(.white)
                                    .font(.system(size: 13, weight: .medium))
                                Button(action: {
                                    categories.removeAll { $0 == category }
                                }) {
                                    Image(systemName: "xmark")
                                        .foregroundColor(.white)
                                        .font(.system(size: 12, weight: .bold))
                                }
                            }
                            .padding(.vertical, 8)
                            .padding(.horizontal, 14)
                            .background(Color.white.opacity(0.15))
                            .cornerRadius(12)
                        }
                        .padding(.horizontal, 20)

                        Spacer(minLength: 100) // Give scroll space before the nav bar
                    }
                    .padding(.bottom, 80) // Prevent content from overlapping nav bar
                }

                // ========== BOTTOM NAVIGATION ==========
                HStack(spacing: 40) {
                    Button {
                        currentScreen = .collection
                    } label: {
                        Image(systemName: "square.grid.2x2")
                    }

                    Button {
                        currentScreen = .search
                    } label: {
                        Image(systemName: "magnifyingglass")
                    }

                    Button {
                        currentScreen = .home
                    } label: {
                        Image(systemName: "house.fill")
                    }

                    Button {
                        currentScreen = .cart
                    } label: {
                        Image(systemName: "cart.fill")
                    }

                    Button {
                        currentScreen = .profile
                    } label: {
                        Image(systemName: "person.fill")
                    }
                }
                .font(.system(size: 22))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 18)
                .background(Color.white.opacity(0.08))
            }
        }
    }
}

// MARK: - Custom Wrap Layout for Categories
struct WrapHStack<Data: RandomAccessCollection, Content: View>: View where Data.Element: Hashable {
    let items: Data
    let spacing: CGFloat
    let content: (Data.Element) -> Content

    init(items: Data, spacing: CGFloat = 8, @ViewBuilder content: @escaping (Data.Element) -> Content) {
        self.items = items
        self.spacing = spacing
        self.content = content
    }

    var body: some View {
        var width = CGFloat.zero
        var height = CGFloat.zero

        return GeometryReader { geometry in
            ZStack(alignment: .topLeading) {
                ForEach(Array(items), id: \.self) { item in
                    content(item)
                        .padding([.horizontal, .vertical], spacing / 2)
                        .alignmentGuide(.leading) { d in
                            if abs(width - d.width) > geometry.size.width {
                                width = 0
                                height -= d.height + spacing
                            }
                            let result = width
                            if item == items.last {
                                width = 0
                            } else {
                                width -= d.width + spacing
                            }
                            return result
                        }
                        .alignmentGuide(.top) { _ in
                            let result = height
                            if item == items.last {
                                height = 0
                            }
                            return result
                        }
                }
            }
        }
        .frame(height: 150)
    }
}

// MARK: - Preview
struct SearchView_Previews: PreviewProvider {
    static var previews: some View {
        SearchView(currentScreen: .constant(.search))
    }
}
