import SwiftUI

struct SeriesCardView: View {
    let items: [HomeImageItem]
    @Binding var myList: [HomeImageItem]

    var body: some View {
        if let item = items.first {
            ZStack {
                ContainerRelativeShape()
                    .fill(Color.black)
                    .ignoresSafeArea()

                ScrollView(.vertical, showsIndicators: false) {
                    VStack(spacing: 20) {
                        SeriesPosterView(item: item)
                        SeriesDescriptionView(item: item, myList: $myList)
                    }
                    .padding()
                }
            }
        } 
    }
}


