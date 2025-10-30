
import SwiftUI

struct NewHotView: View {
    var body: some View {
        ZStack {
            ContainerRelativeShape()
                .fill(Color.black)
                .ignoresSafeArea(.all)
            
            VStack(alignment: .leading, spacing: 0) {
                HStack(spacing: 600){
                    Text("")
                        .font(.system(size: 25, weight: .bold, design: .default))
                        .foregroundColor(.white)
                        .padding()
                    HStack (spacing: 30){
                        Button {} label: {
                            Image(systemName: "tv.and.mediabox")
                                .resizable()
                                .frame(width: 35, height: 30)
                                .foregroundColor(.white)
                        }
                        Button {} label: {
                            Image(systemName: "arrow.down.to.line.compact")
                                .resizable()
                                .frame(width: 20, height: 30)
                                .foregroundColor(.white)
                        }
                        Button {} label: {
                            Image(systemName: "magnifyingglass")
                                .resizable()
                                .frame(width: 30, height: 30)
                                .foregroundColor(.white)
                        }
                    }
                }
                .padding(.top)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach(["Coming Soon", "Everyone's Watching", "Top 10 TV Shows", "Top 10 Movies"], id: \.self) { title in
                            Button {
                            } label: {
                                Text(title)
                                    .frame(height: 35)
                                    .padding(.horizontal, 10)
                                    .background(Color.black)
                                    .font(.system(size: 15, weight: .bold))
                                    .foregroundStyle(.white)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 20)
                                            .stroke(Color.white, lineWidth: 2)
                                    )
                            }
                        }
                        Spacer()
                    }
                    .padding(.leading, 30)
                    .padding(.bottom, 20)
                }

                ScrollView {
                    VStack(spacing: 30) {
                        ForEach(HomeMockData.newOnNetflix) { item in
                            VStack(alignment: .leading, spacing: 10) {

                                Image(item.posterImageName)
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(height: 400)
                                    .clipped()
                                    .cornerRadius(10)

                                Text(item.title)
                                    .font(.title3)
                                    .fontWeight(.bold)
                                    .foregroundColor(.white)

                                Text(item.description)
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                                    .lineLimit(3)

                                Button {
                                } label: {
                                    HStack {
                                        Image(systemName: "bell")
                                        Text("Remind Me")
                                    }
                                    .font(.callout)
                                    .foregroundColor(.white)
                                    .padding(.vertical, 8)
                                    .padding(.horizontal)
                                    .background(Color.gray.opacity(0.2))
                                    .cornerRadius(8)
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                    .padding(.top)
                }
            }
            .padding(.top, 10)
        }
    }
}

#Preview {
    NewHotView()
}

