import SwiftUI

struct SeriesPosterView: View {
    let item: HomeImageItem

    @StateObject var viewModel = SeriesPosterViewModel()
    

    var body: some View {
        ZStack {
            ContainerRelativeShape()
                .fill(Color.black)
                .ignoresSafeArea(.all)
            Image(item.posterImageName)
                .resizable()
                .frame(width: 800, height: 500)
                .cornerRadius(8)

            VStack(alignment: .leading, spacing: 20) {
                HStack(spacing: 15) {
                    Spacer()
                    Button {
                    } label: {
                        Image(systemName: "tv.and.mediabox")
                            .resizable()
                            .frame(width: 25, height: 20)
                            .foregroundStyle(.white)
                    }
                    Button {
                        viewModel.isclicked = true
                    } label: {
                        Image(systemName: "multiply")
                            .resizable()
                            .frame(width: 20, height: 20)
                            .foregroundStyle(.white)
                    }
                }
                Spacer()
             
                Text(item.title)
                    .lineLimit(2)
                    .frame(width: 180, height: 100)
                    .font(.largeTitle)
                    .bold()
                    .foregroundColor(.white)
            }
            .padding(.trailing, 30)
            .padding(.top)
        }
        .fullScreenCover(isPresented: $viewModel.isclicked) {
            ContentView()

        }
    }
}

#Preview {
    SeriesPosterView(item: HomeImageItem(
        imageName: "squid_game",
        posterImageName: "squid_game_poster",
        title: "Squid Game",
        description: "Hundreds of cash-strapped contestants accept an invitation to compete in children's games for a tempting prize, but the stakes are deadly.",
        cast: ["Lee Jung-jae", "Park Hae-soo", "Wi Ha-jun"],
        creator: "Hwang Dong-hyuk",
        genres: ["Thriller", "Drama", "Survival"],
        episodes: HomeMockData.squidGameEpisodes
    ))
}
