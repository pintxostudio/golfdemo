import SwiftUI

struct Brand {
    let name: String
    let colour: Color

    static var current: Brand {
        let info = Bundle.main.infoDictionary ?? [:]
        let hex = UInt(info["BrandColour"] as? String ?? "", radix: 16) ?? 0
        return Brand(
            name: info["BrandName"] as? String ?? "Unknown",
            colour: Color(
                red: Double((hex >> 16) & 0xFF) / 255,
                green: Double((hex >> 8) & 0xFF) / 255,
                blue: Double(hex & 0xFF) / 255
            )
        )
    }
}

struct Golfer {
    let name: String
    let handicapIndex: Double
}

struct ContentView: View {
    let brand = Brand.current
    let golfer = Golfer(name: "Sam Taylor", handicapIndex: 14.2)

    var body: some View {
        VStack(spacing: 16) {
            Text(brand.name)
                .font(.headline)
                .foregroundStyle(brand.colour)
            Text(golfer.name)
                .font(.title2)
            Text(golfer.handicapIndex, format: .number.precision(.fractionLength(1)))
                .font(.system(size: 72, weight: .bold))
            Text("Handicap Index")
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
