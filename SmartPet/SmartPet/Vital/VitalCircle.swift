import SwiftUI

struct VitalCircle: View {
    var number: Int
    var shadowColor: Color = .black

    var body: some View {
        ZStack {
            Circle()
                .stroke(Color.white, lineWidth: 4)
                .shadow(color: shadowColor, radius: 7)
                .frame(width: 220, height: 220)

            Text("\(number)")
                .font(.title)
                .foregroundStyle(.gray)
                // No shadow here
        }
    }
}

#Preview {
    VitalCircle(number: 125, shadowColor: .green)
}
