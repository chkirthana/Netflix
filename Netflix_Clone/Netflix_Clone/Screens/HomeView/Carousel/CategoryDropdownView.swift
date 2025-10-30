import SwiftUI

struct CategoryDropdownView: View {
    @StateObject var viewModel = CarouselDropdownViewModel()

    var body: some View {
        Menu {
            ForEach(categories) { category in
                Button(action: {
                    viewModel.selectedCategory = category.title
                }) {
                    Text(category.title)
                }
            }
        } label: {
            Label(viewModel.selectedCategory, systemImage: "chevron.down")
                .frame(width: 150, height: 35)
                .background(Color.black)
                .font(.system(size: 15, weight: .bold, design: .default))
                .foregroundStyle(.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.white, lineWidth: 2)
                )
        }
    }
}
