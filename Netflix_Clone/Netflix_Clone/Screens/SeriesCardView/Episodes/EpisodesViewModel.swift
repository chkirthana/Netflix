import Foundation
import SwiftUI
import Combine

class EpisodesViewModel: ObservableObject {
    @Published var myListItems: [HomeImageItem] = []
}
