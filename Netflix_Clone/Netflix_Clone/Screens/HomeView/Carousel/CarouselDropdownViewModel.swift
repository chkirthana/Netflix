import Foundation
import SwiftUI
import Combine
class CarouselDropdownViewModel: ObservableObject {
    @Published var selectedCategory: String = "Categories"
}
