import SwiftUI

struct NavbarView: View {
    var body: some View {
        ZStack {
            ContainerRelativeShape()
                .fill(Color.black)
                .ignoresSafeArea(edges: .all)
            
            HStack(spacing: 450){
                Text("For Chennuri!")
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
                    NavigationLink(destination: SearchView()) {
                        Image(systemName: "magnifyingglass")
                            .resizable()
                            .frame(width: 30, height: 30)
                            .foregroundColor(.white)
                    }
                }
            }
            .padding(.top)
        }
    }
}

#Preview {
    NavbarView()
}
