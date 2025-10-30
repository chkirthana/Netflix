import SwiftUI

struct HomeCardDataView: View {
    @Binding var myList: [HomeImageItem]
    var body: some View {
        VStack(alignment: .leading) {
            Text("Your Next Watch")
                .font(.title2).bold()
                .foregroundColor(.white)
                .padding(.horizontal)

            HomeCardview(items: HomeMockData.nextWatch)

            Text("New on Netflix")
                .font(.title2).bold()
                .foregroundColor(.white)
                .padding(.horizontal)

            HomeCardview(items: HomeMockData.newOnNetflix)

            Text("Top 10 TV Shows in India Today")
                .font(.title2).bold()
                .foregroundColor(.white)
                .padding(.horizontal)
            
            HomeCardview(items: HomeMockData.top10India)
        }
    }
}
