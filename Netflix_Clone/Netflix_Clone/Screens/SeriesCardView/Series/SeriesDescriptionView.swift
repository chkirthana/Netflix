import SwiftUI

struct SeriesDescriptionView: View {
    let item: HomeImageItem
    @Binding var myList: [HomeImageItem]

    var isInMyList: Bool {
        myList.contains(item)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            HStack {
                Text("2025")
                Text("A")
                    .frame(width: 20, height: 20)
                    .background(.gray)
                    .clipShape(RoundedRectangle(cornerRadius: 4))
                Text("3 Seasons")
                Text("HD")
                    .frame(width: 20, height: 20)
                    .background(.gray)
                    .clipShape(RoundedRectangle(cornerRadius: 4))
                Text("AD)))").bold()
                Image(systemName: "text.bubble")
                Spacer()
            }
            .font(.caption)
            .foregroundStyle(.white)

            Text("Watch Final Season Now")
                .bold()
                .foregroundStyle(.white)

            HStack(spacing: 20) {
                Button {
                    
                } label: {
                    HStack {
                        Image(systemName: "play.fill")
                        Text("Play")
                    }
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.white)
                    .cornerRadius(5)
                }

                Button {
                    if !isInMyList {
                        myList.append(item)
                    }
                } label: {
                    HStack {
                        Image(systemName: "arrow.down.to.line.compact")
                        Text(isInMyList ? "Added to My List" : "My List")
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.gray)
                    .cornerRadius(5)
                }
            }

            VStack(alignment: .leading, spacing: 10) {
                Text(item.description)
                    .foregroundColor(.white)

                Text("Cast: \(item.cast.joined(separator: ", "))")
                    .foregroundColor(.gray)

                Text("Creator: \(item.creator)")
                    .foregroundColor(.gray)

                Text("Genres: \(item.genres.joined(separator: ", "))")
                    .foregroundColor(.gray)
            }
            .font(.callout)

            Text("Episodes")
                .font(.title2.bold())
                .foregroundColor(.white)

            ForEach(item.episodes) { episode in
                EpisodeRowView(episode: episode)
            }
        }
        .padding(.horizontal)
        .padding(.top)
        .background(Color.black)
    }
}

struct SeriesDescriptionView_PreviewWrapper: View {
    @State private var myList: [HomeImageItem] = []
    var body: some View {
        SeriesDescriptionView(item: HomeMockData.nextWatch.first!, myList: $myList)
    }
}

#Preview {
    SeriesDescriptionView_PreviewWrapper()
}

