import SwiftUI

struct GridCol: View {
    @EnvironmentObject var modelData: ModelData
    @ObservedObject var heartRateViewModel: HeartRateHistoryViewModel  // pass this from parent if needed

    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        VStack(alignment: .leading) {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(Array(modelData.pets.enumerated()), id: \.element.id) { index, pet in
                    NavigationLink {
                        HeartRateView(pet: $modelData.pets[index], viewModel: heartRateViewModel)
                    } label: {
                        GridPet(pet: pet)
                    }
                }
            }
        }
        .padding(.horizontal)
    }
}
