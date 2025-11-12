import Foundation

// Single canonical model used across Cart & Checkout (only one declaration allowed)
struct Book: Identifiable, Hashable {
    let id: UUID
    var image: String      // asset name
    var title: String
    var author: String
    var price: Double
    var quantity: Int
    var isSelected: Bool

    init(id: UUID = UUID(),
         image: String,
         title: String,
         author: String,
         price: Double,
         quantity: Int = 1,
         isSelected: Bool = false)
    {
        self.id = id
        self.image = image
        self.title = title
        self.author = author
        self.price = price
        self.quantity = quantity
        self.isSelected = isSelected
    }
}
