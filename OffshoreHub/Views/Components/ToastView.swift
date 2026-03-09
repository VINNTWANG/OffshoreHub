import SwiftUI

enum ToastType {
    case success, error, warning, info
}

class ToastManager: ObservableObject {
    @Published var isShowing = false
    @Published var message = ""
    @Published var type: ToastType = .info

    func show(_ message: String, type: ToastType = .info) {
        self.message = message
        self.type = type
        Haptics.selection()
        withAnimation(.smooth) { isShowing = true }
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
            withAnimation(.gentle) { self.isShowing = false }
        }
    }
}

struct ToastView: View {
    let message: String
    let type: ToastType
    @Binding var isShowing: Bool

    private var icon: String {
        switch type {
        case .success: "checkmark.circle.fill"
        case .error: "xmark.circle.fill"
        case .warning: "exclamationmark.triangle.fill"
        case .info: "info.circle.fill"
        }
    }

    private var iconColor: Color {
        switch type {
        case .success: .green
        case .error: .red
        case .warning: .orange
        case .info: .blue
        }
    }

    var body: some View {
        VStack {
            Spacer()
            if isShowing {
                HStack(spacing: DS.Spacing.sm) {
                    Image(systemName: icon)
                        .foregroundStyle(iconColor)
                    Text(message)
                        .font(.subheadline.weight(.medium))
                }
                .padding(.horizontal, DS.Spacing.xxl)
                .padding(.vertical, 14)
                .background(.ultraThinMaterial)
                .clipShape(Capsule())
                .shadow(color: .black.opacity(0.15), radius: 10, y: 5)
                .transition(.move(edge: .bottom).combined(with: .opacity).combined(with: .scale(scale: 0.8)))
                .padding(.bottom, DS.Spacing.section)
            }
        }
        .animation(.smooth, value: isShowing)
        .accessibilityElement(children: .combine)
        .accessibilityLabel(message)
    }
}
