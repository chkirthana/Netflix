import SwiftUI

struct SearchView: View {
    @State private var searchText = ""
    @State private var myList: [HomeImageItem] = []
    var body: some View {
        ZStack {
            ContainerRelativeShape()
                .fill(Color.black)
                .ignoresSafeArea(.all)
            VStack {
                HStack(spacing: 0) {
                    Image(systemName: "magnifyingglass")
                        .frame(width: 40, height: 40)
                        .foregroundColor(.black)
                        .background(Color.white)
                    
                    TextField("Search games, shows, movies...", text: $searchText)
                        .frame(height: 40)
                        .foregroundStyle(.black)
                        .padding(.horizontal, 8)
                        .background(Color.white)
                }
                .frame(width: 800, height: 40)
                .background(Color.white)
                .cornerRadius(10)
                .padding(.bottom, 40)
                ScrollView {
                    VStack(spacing: 0) {
                        HomeCardDataView(myList: $myList)
                        HomeCardDataView(myList: $myList)
                    }
                }
            }
        }
    }
}

#Preview {
    SearchView()
}
