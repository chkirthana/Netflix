import SwiftUI

struct EpisodesView: View {
    let item: HomeImageItem
    @StateObject var viewModel = EpisodesViewModel()

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 20) {
                    SeriesPosterView(item: item)
                    SeriesDescriptionView(item: item, myList: $viewModel.myListItems)
                }
            }
        }
    }
}

#Preview {
    EpisodesView(item: HomeMockData.nextWatch.first!)
}
