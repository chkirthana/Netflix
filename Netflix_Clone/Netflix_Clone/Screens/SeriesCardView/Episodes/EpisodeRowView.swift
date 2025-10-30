import SwiftUI

struct EpisodeRowView: View {
    let episode: Episode

    var body: some View {
        ZStack {
            ContainerRelativeShape()
                .fill(Color.black)
                .ignoresSafeArea(.all)
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text("Episode \(episode.episodeNumber)")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                    Spacer()
                    Image(systemName: "arrow.down.to.line.compact")
                        .resizable()
                        .frame(width: 15, height: 20)
                        .foregroundColor(.white)
                        .padding(.top, 10)
                }
                Text(episode.title)
                    .font(.headline)
                    .foregroundColor(.white)

                Text(episode.description)
                    .font(.body)
                    .foregroundColor(.gray)
                    .lineLimit(3)
                Text(episode.duration)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            .padding(.vertical, 10)
            .padding(.horizontal)
            .background(Color(.systemGray6).opacity(0.05))
            .clipShape(RoundedRectangle(cornerRadius: 10))
        }
    }
}
#Preview {
    EpisodeRowView(episode: HomeMockData.squidGameEpisodes.first!)
}
