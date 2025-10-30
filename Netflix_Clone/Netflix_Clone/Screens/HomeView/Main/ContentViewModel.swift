import Foundation
import Combine
import SwiftUI

class ContentViewModel: ObservableObject {
    @Published var showHome = true
    @Published var showNewHot = false
    @Published var showMyNetflix = false
    @Published var myListItems: [HomeImageItem] = []
}
