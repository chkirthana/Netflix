import SwiftUI

struct HomeCardview: View {
    let items: [HomeImageItem]

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(items) { item in
                    NavigationLink(value: item) {
                        Image(item.imageName)
                            .resizable()
                            .frame(width: 140, height: 200)
                            .cornerRadius(8)
                    }
                }
            }
            .padding(.horizontal)
        }
    }
}
