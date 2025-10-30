import SwiftUI

struct ContentView: View {
    @State private var showHome = true
    @State private var showNewHot = false
    @State private var showMyNetflix = false
    @State private var myListItems: [HomeImageItem] = []

    var body: some View {
        ZStack(alignment: .bottom) {
            if showHome {
                HomeView(myList: $myListItems)
            } else if showNewHot {
                NewHotView()
            } else if showMyNetflix {
                MyNetflixView(myListItems: $myListItems)
            }

            VStack(spacing: 0) {
                Divider().background(Color.black.opacity(0.4))

                HStack {
                    Spacer()
                    Button {
                        showHome = true
                        showNewHot = false
                        showMyNetflix = false
                    } label: {
                        VStack {
                            Image(systemName: "house.fill")
                            Text("Home").font(.caption)
                        }
                        .foregroundStyle(showHome ? .red : .white)
                    }

                    Spacer()
                    Button {
                        showHome = false
                        showNewHot = true
                        showMyNetflix = false
                    } label: {
                        VStack {
                            Image(systemName: "play.rectangle.on.rectangle.circle.fill")
                            Text("New & Hot").font(.caption)
                        }
                        .foregroundStyle(showNewHot ? .red : .white)
                    }

                    Spacer()
                    Button {
                        showHome = false
                        showNewHot = false
                        showMyNetflix = true
                    } label: {
                        VStack {
                            Image(systemName: "person.circle.fill")
                            Text("My Netflix").font(.caption)
                        }
                        .foregroundStyle(showMyNetflix ? .red : .white)
                    }
                    Spacer()
                }
                .padding(.vertical, 10)
                .background(Color.black)
            }
        }
        .ignoresSafeArea()
        .background(Color.black)
    }
}

#Preview {
    ContentView()
}

