import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

struct FriendPlateView: View {
    let friend: Friend
    let isSelected: Bool
    let action: () -> Void

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    private var rimColor: Color {
        isSelected ? Color(red: 255 / 255, green: 210 / 255, blue: 74 / 255) : Color(red: 207 / 255, green: 224 / 255, blue: 219 / 255)
    }

    var body: some View {
        Button(action: select) {
            VStack(spacing: 6) {
                ZStack(alignment: .topTrailing) {
                    ZStack {
                        Circle()
                            .fill(rimColor)

                        Circle()
                            .fill(.white)
                            .padding(9)

                        Circle()
                            .fill(Color(red: 233 / 255, green: 241 / 255, blue: 238 / 255))
                            .padding(26)

                        Text(friend.favoriteFood.emoji)
                            .font(.system(size: dynamicTypeSize >= .large ? 42 : 48))
                            .accessibilityHidden(true)

                        if isSelected {
                            Circle()
                                .fill(Color(red: 23 / 255, green: 49 / 255, blue: 43 / 255))
                                .frame(width: 28, height: 28)
                                .overlay {
                                    Image(systemName: "checkmark")
                                        .font(.system(size: 13, weight: .bold))
                                        .foregroundStyle(.white)
                                }
                                .offset(x: 8, y: -8)
                                .accessibilityHidden(true)
                        }
                    }
                    .frame(maxWidth: 150, maxHeight: 150)
                    .scaleEffect(isSelected ? 1.06 : 1)
                    .animation(
                        reduceMotion ? nil : .spring(response: 0.32, dampingFraction: 0.72),
                        value: isSelected
                    )

                    if let birthday = friend.birthdayLabel() {
                        Text(birthday)
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(Color(red: 23 / 255, green: 49 / 255, blue: 43 / 255))
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(Color(red: 255 / 255, green: 210 / 255, blue: 74 / 255))
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                            .rotationEffect(.degrees(-4))
                            .offset(y: -7)
                    }
                }

                Text(friend.name)
                    .font(.title3.weight(.heavy))
                    .foregroundStyle(.white)
                    .minimumScaleFactor(0.75)
                    .lineLimit(2)
                    .multilineTextAlignment(.center)
                    .underline(isSelected, pattern: .solid, thickness: 3)
            }
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(accessibilityLabel)
        .accessibilityHint("Selects \(friend.name)'s plate")
        .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : .isButton)
    }

    private var accessibilityLabel: String {
        let birthday = friend.birthdayLabel().map { ", \($0)" } ?? ""
        let selection = isSelected ? "Selected friend" : "Choose friend"
        return "\(selection): \(friend.name), favorite: \(friend.favoriteFood.name)\(birthday)"
    }

    private func select() {
        #if canImport(UIKit)
        let impact = UIImpactFeedbackGenerator(style: .light)
        impact.impactOccurred(intensity: 0.7)
        #endif
        action()
    }
}

#Preview("Friend plate") {
    TableclothBackground()
        .overlay {
            FriendPlateView(
                friend: Friend(
                    name: "Maya",
                    favoriteFood: .wings,
                    birthdayMonth: Calendar.current.component(.month, from: .now),
                    birthdayDay: Calendar.current.component(.day, from: Date.now.addingTimeInterval(86400))
                ),
                isSelected: true,
                action: {}
            )
            .frame(width: 170)
        }
}
