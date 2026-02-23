import SwiftUI

extension Color {
    static let electricGreen = Color(red: 0/255, green: 200/255, blue: 83/255)
    static let cardBackground = Color(red: 28/255, green: 28/255, blue: 30/255)
}

struct CardStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding()
            .background(Color.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            .shadow(color: .black.opacity(0.2), radius: 8, x: 0, y: 4)
    }
}

extension View {
    func premiumCardStyle() -> some View {
        modifier(CardStyle())
    }
}
