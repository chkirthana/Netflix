import SwiftUI

struct HomeView: View {
    @Binding var myList: [HomeImageItem]

    var body: some View {
        NavigationStack {
            ZStack {
                ContainerRelativeShape()
                    .fill(Color.black)
                    .ignoresSafeArea()
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(spacing: 20) {
                        NavbarView()
                        CarouselView()
                        HomeCardDataView(myList: $myList)
                    }
                }
            }
            .navigationDestination(for: HomeImageItem.self) { item in
                SeriesCardView(items: [item], myList: $myList)
                    .navigationBarBackButtonHidden()
            }
        }
    }
}
