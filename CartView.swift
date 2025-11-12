import SwiftUI

struct CartView: View {
    @Binding var currentScreen: AuthScreen
    @Environment(\.dismiss) var dismiss

    // initial sample items (use your own asset names)
    @State private var cartBooks: [Book] = [
        Book(image: "Harry-Potter", title: "Harry Potter and the Cursed Child", author: "J.K. Rowling", price: 1140.79),
        Book(image: "tb3", title: "The Lord of the Rings: The Return of the King", author: "J.R.R Tolkien", price: 857.88),
        Book(image: "the-fault-in-our-stars", title: "The Fault In Our Stars", author: "John Green", price: 597.35),
        Book(image: "the-ballad-of-never-after", title: "The Ballad of Never After", author: "Stephanie Garber", price: 597.95),
        Book(image: "Chamber-of-Secrets", title: "Harry Potter and the Goblet of Fire", author: "J.K. Rowling", price: 889.21)
    ]

    // compute selected books and total dynamically
    private var selectedBooks: [Book] {
        cartBooks.filter { $0.isSelected }
    }

    private var totalPrice: Double {
        selectedBooks.reduce(0) { $0 + (Double($1.quantity) * $1.price) }
    }

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 24/255, green: 0/255, blue: 64/255),
                    Color(red: 15/255, green: 0/255, blue: 96/255)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 16) {
                // Top Bar
                HStack {
                    Button(action: { currentScreen = .home }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.white)
                            .font(.system(size: 22, weight: .medium))
                    }
                    Text("CART")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                    Spacer()
                    Image("booksmart-logo")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 40)
                }
                .padding(.horizontal)
                .padding(.top, 8)

                // Book list (binding to each Book so changes are persistent)
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 18) {
                        ForEach($cartBooks) { $book in
                            CartBookRow(book: $book)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 8)
                }

                // Bottom Section
                HStack {
                    Button(action: {
                        let willSelect = !selectedBooks.isEmpty ? false : true
                        for i in cartBooks.indices {
                            cartBooks[i].isSelected = willSelect
                            if willSelect && cartBooks[i].quantity < 1 {
                                cartBooks[i].quantity = 1
                            }
                        }
                    }) {
                        HStack(spacing: 6) {
                            Image(systemName: selectedBooks.count == cartBooks.count && !cartBooks.isEmpty ? "checkmark.square.fill" : "square")
                                .foregroundColor(.white)
                            Text("All")
                                .foregroundColor(.white)
                                .fontWeight(.medium)
                        }
                    }

                    Spacer()

                    Text("Total: ₱\(totalPrice, specifier: "%.2f")")
                        .foregroundColor(.white)
                        .fontWeight(.bold)

                    Button(action: {
                        let chosen = selectedBooks
                        if !chosen.isEmpty {
                            // pass the selected books properly to the checkout screen
                            currentScreen = .checkout(selectedBooks: chosen)
                        } else {
                            // optionally show an alert or feedback
                        }
                    }) {
                        Text("CHECK OUT")
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 10)
                            .background(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.white, lineWidth: 1)
                            )
                    }

                }
                .padding()
            }
        }
    }
}


// Row for each book in the cart (binding so we can toggle selection and quantity)
private struct CartBookRow: View {
    @Binding var book: Book

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .center, spacing: 12) {

                // Checkbox vertically centered along the cover's left
                VStack {
                    Spacer()
                    Button(action: {
                        book.isSelected.toggle()
                        if book.isSelected && book.quantity < 1 {
                            book.quantity = 1
                        }
                    }) {
                        Image(systemName: book.isSelected ? "checkmark.circle.fill" : "circle")
                            .foregroundColor(.white)
                            .font(.system(size: 20))
                    }
                    Spacer()
                }

                // Book image + rating stars beneath
                VStack(spacing: 6) {
                    Image(book.image)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 60, height: 90)
                        .cornerRadius(8)
                    HStack(spacing: 2) {
                        ForEach(0..<5) { _ in
                            Image(systemName: "star.fill")
                                .foregroundColor(.yellow)
                                .font(.system(size: 10))
                        }
                    }
                }

                // Details
                VStack(alignment: .leading, spacing: 6) {
                    Text(book.title)
                        .font(.headline)
                        .foregroundColor(.white)
                        .lineLimit(2)
                    Text(book.author)
                        .font(.subheadline)
                        .italic()
                        .foregroundColor(.gray)

                    // price (left) and stepper (right)
                    HStack {
                        Text("₱\(book.price, specifier: "%.2f")")
                            .foregroundColor(.yellow)
                            .fontWeight(.bold)

                        Spacer()

                        HStack(spacing: 8) {
                            Button(action: {
                                if book.quantity > 1 { book.quantity -= 1 }
                                // if quantity becomes 0 you might want to unselect — we keep it >=1
                            }) {
                                Image(systemName: "minus")
                                    .padding(6)
                                    .background(RoundedRectangle(cornerRadius: 6).stroke(Color.white))
                                    .foregroundColor(.white)
                            }
                            Text("\(book.quantity)")
                                .foregroundColor(.white)
                                .frame(minWidth: 20)
                            Button(action: { book.quantity += 1 }) {
                                Image(systemName: "plus")
                                    .padding(6)
                                    .background(RoundedRectangle(cornerRadius: 6).stroke(Color.white))
                                    .foregroundColor(.white)
                            }
                        }
                    }
                    .padding(.top, 4)
                }
                Spacer()
            }
            Divider().background(Color.white.opacity(0.2))
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.white.opacity(0.3))
        )
    }
}
