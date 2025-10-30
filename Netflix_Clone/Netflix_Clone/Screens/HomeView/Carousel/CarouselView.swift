import SwiftUI

struct CarouselView: View {
    @StateObject var viewModel = CarouselViewModel()
    var body: some View {
        HStack (spacing: 10) {
            Button {
            } label: {
                Text("TV Shows")
                    .frame(width: 110, height: 35)
                    .background(Color.black)
                    .font(.system(size: 15, weight: .bold, design: .default))
                    .foregroundStyle(.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.white, lineWidth: 2)
                    )
            }
            Button {
            } label: {
                Text("Movies")
                    .frame(width: 90, height: 35)
                    .background(Color.black)
                    .font(.system(size: 15, weight: .bold, design: .default))
                    .foregroundStyle(.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.white, lineWidth: 2)
                    )
            }
            Button {
                viewModel.categorylist.toggle()
            } label: {
                CategoryDropdownView()
            }
            Button {
            } label: {
                Text("My list")
                    .frame(width: 90, height: 35)
                    .background(Color.black)
                    .font(.system(size: 15, weight: .bold, design: .default))
                    .foregroundStyle(.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.white, lineWidth: 2)
                    )
            }
            Spacer()
            Spacer()
        }
        .padding(.leading, 30)
        .padding(.bottom, 20)
        ZStack {
            Image("Alice in Borderland")
                .resizable()
                .frame(width: 800, height: 450)
                .cornerRadius(20)
            VStack(alignment: .leading) {
                Text("ALICE IN BORDERLAND")
                    .font(.system(size: 30, weight: .bold, design: .default))
                    .foregroundColor(.white)
                    .padding(.leading, 30)
                    .padding(.bottom, 2)
                Text("Watch Now")
                    .font(.system(size: 28, weight: .semibold, design: .default))
                    .foregroundColor(.white)
                    .padding(.leading, 30)
                    .padding(.bottom, 2)
                HStack {
                    Text("An aimless gamer and his two friends find themselves in a parallel Tokyo, where they're forced to complete in a series of sadistic games to survive.")
                        .font(.callout)
                        .font(.system(size: 15, design: .default))
                        .frame(width: 400, height: 180)
                        .foregroundColor(.white)
                        .padding(.leading, 30)
                        
                    Spacer()
                }
                
                HStack {
                    Button {
                    } label: {
                        ZStack {
                            HStack{
                                Image(systemName: "play.fill")
                                    .resizable()
                                    .frame(width: 20, height: 20)
                                    .foregroundStyle(.black)
                                Text("Play")
                                    .font(.system(size: 18, weight: .medium, design: .default))
                                    .foregroundColor(.black)
                            }
                            .frame(width: 100, height: 40)
                            .background(Color.white)
                            .cornerRadius(5)
                            .padding(.leading, 30)
                        }
                    }
                    Button {
                    } label: {
                        ZStack {
                            HStack{
                                Image(systemName: "plus")
                                    .resizable()
                                    .frame(width: 20, height: 20)
                                    .foregroundStyle(.white)
                                Text("My List")
                                    .font(.system(size: 18, weight: .medium, design: .default))
                                    .foregroundColor(.white)
                            }
                            .frame(width: 110, height: 40)
                            .background(Color.gray)
                            .cornerRadius(5)
                            .padding(.leading, 30)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    CarouselView()
}
