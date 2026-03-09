import SwiftUI

struct FilterBar<T: Hashable>: View {
    let options: [(label: String, value: T)]
    @Binding var selected: T

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(options, id: \.value) { option in
                    Button {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            selected = option.value
                        }
                    } label: {
                        Text(option.label)
                            .font(.subheadline)
                            .fontWeight(selected == option.value ? .semibold : .regular)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(
                                selected == option.value
                                    ? ThemeManager.accentColor
                                    : Color(.systemGray5)
                            )
                            .foregroundColor(
                                selected == option.value
                                    ? Color.white
                                    : Color.primary
                            )
                            .cornerRadius(20)
                    }
                }
            }
            .padding(.horizontal)
        }
    }
}
