import SwiftUI

struct MyNetflixView: View {
    @Binding var myListItems: [HomeImageItem]

    var body: some View {
        NavigationStack {
            ZStack {
                ContainerRelativeShape()
                    .fill(Color.black)
                    .ignoresSafeArea(edges: .all)
                VStack {
                    HStack(spacing: 500){
                        Text("My Netflix")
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
                                Image(systemName: "magnifyingglass")
                                    .resizable()
                                    .frame(width: 30, height: 30)
                                    .foregroundColor(.white)
                            }
                            Button {} label: {
                                Image(systemName: "line.3.horizontal")
                                    .resizable()
                                    .frame(width: 30, height: 30)
                                    .foregroundColor(.white)
                            }
                        }
                    }
                    .padding(.top)
                    .padding(.bottom, 20)
                    VStack {
                        Image("profile_logo")
                            .resizable()
                            .frame(width: 40, height: 40)
                        Text("CHENNURI!")
                            .font(.system(size: 30, weight: .bold, design: .default))
                            .foregroundStyle(.white)
                    }

                    VStack {
                        HStack {
                            Image(systemName: "bell.circle.fill")
                                .resizable()
                                .frame(width: 30, height: 30)
                                .foregroundStyle(.white)
                                .padding(.leading)
                            Text("Notifications")
                                .font(.system(size: 25, weight: .bold, design: .default))
                                .foregroundColor(.white)
                                .padding(.trailing, 600)
                        }
                        HStack{
                            Image("notification_logo")
                                .resizable()
                                .frame(width: 150, height: 60)
                                .cornerRadius(5)
                            VStack {
                                Text("Now available")
                                    .font(.system(size: 15, weight: .bold, design: .default))
                                    .foregroundStyle(.gray)
                                Text("Season 2")
                                    .font(.system(size: 15, weight: .bold, design: .default))
                                    .foregroundStyle(.gray)
                                Text("Yesterday")
                                    .font(.system(size: 15, weight: .bold, design: .default))
                                    .foregroundStyle(.gray)
                            }
                            Spacer()
                        }
                        .padding(.top)
                        .padding(.leading, 25)
                        .padding(.bottom)

                        HStack {
                            Image(systemName: "arrow.down.to.line.circle.fill")
                                .resizable()
                                .frame(width: 30, height: 30)
                                .foregroundStyle(.white)
                                .padding(.leading)
                            Text("Downloads")
                                .font(.system(size: 25, weight: .bold, design: .default))
                                .foregroundColor(.white)
                                .padding(.trailing, 620)
                        }
                        .padding(.bottom)

                        HStack {
                            Text("My List")
                                .font(.system(size: 25, weight: .bold, design: .default))
                                .foregroundStyle(.white)
                            Spacer()
                        }
                        .padding(.leading, 33)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HomeCardview(items: myListItems)
                        }
                    }

                    Spacer()

                    NavigationLink {
                        SeriesDescriptionView(item: HomeMockData.nextWatch.first!, myList: $myListItems)
                    } label: {
                        Text("")
                    }
                    .padding(.bottom)
                }
            }
        }
    }
}
