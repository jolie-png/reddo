import SwiftUI

struct ReddoHomePreview: View {
    @State private var selectedFriendID: UUID?

    private let friends = [
        Friend(name: "Maya", favoriteFood: .wings),
        Friend(name: "Jordan", favoriteFood: .burrito),
        Friend(name: "Tess", favoriteFood: .salad)
    ]

    var body: some View {
        ZStack {
            TableclothBackground()

            VStack(spacing: 18) {
                Spacer(minLength: 24)

                HStack {
                    Text("reddo")
                        .font(.system(.title, weight: .heavy))
                        .foregroundStyle(.white)

                    Spacer()
                }
                .padding(.horizontal, 24)

                Text("Whose plate are you filling?")
                    .font(.system(.title2, weight: .heavy))
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 24)

                LazyVGrid(
                    columns: [
                        GridItem(.flexible(), spacing: 14),
                        GridItem(.flexible(), spacing: 14)
                    ],
                    spacing: 14
                ) {
                    ForEach(friends) { friend in
                        FriendPlateView(
                            friend: friend,
                            isSelected: selectedFriendID == friend.id
                        ) {
                            selectedFriendID = friend.id
                        }
                    }

                    Button {
                        // A later stage will open the Save a Seat editor.
                    } label: {
                        VStack(spacing: 6) {
                            ZStack {
                                Circle()
                                    .strokeBorder(.white, style: StrokeStyle(lineWidth: 3, dash: [9, 10]))
                                    .frame(width: 150, height: 150)

                                Image(systemName: "plus")
                                    .font(.system(size: 32, weight: .bold))
                                    .foregroundStyle(.white)
                            }

                            Text("Save a seat")
                                .font(.title3.weight(.heavy))
                                .foregroundStyle(.white)
                        }
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 24)

                Spacer(minLength: 8)

                VStack(alignment: .leading, spacing: 12) {
                    if let friend = friends.first(where: { $0.id == selectedFriendID }) {
                        Text("\(friend.favoriteFood.name)'s on me")
                            .font(.title.weight(.heavy))
                            .foregroundStyle(Color(red: 23 / 255, green: 49 / 255, blue: 43 / 255))

                        Text("Tap a friend, choose a treat, and send a little kindness.")
                            .font(.body)
                            .foregroundStyle(Color(red: 74 / 255, green: 98 / 255, blue: 92 / 255))
                    } else {
                        Text("Tap a friend to send their favorite, or start with a treat.")
                            .font(.body)
                            .foregroundStyle(Color(red: 74 / 255, green: 98 / 255, blue: 92 / 255))
                    }

                    Button("Continue") {
                        // A later stage will open gift selection.
                    }
                    .font(.headline.weight(.heavy))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 60)
                    .background(Color(red: 23 / 255, green: 49 / 255, blue: 43 / 255))
                    .clipShape(RoundedRectangle(cornerRadius: 18))
                    .disabled(selectedFriendID == nil)
                    .opacity(selectedFriendID == nil ? 0.55 : 1)
                }
                .padding(.horizontal, 24)
                .padding(.top, 24)
                .padding(.bottom, 20)
                .background(.white)
                .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
            }
        }
    }
}

#Preview("Reddo home") {
    ReddoHomePreview()
}
