import SwiftUI

struct FAQSectionView: View {
    var body: some View {
        VStack(spacing: 16) {
            SectionHeader(
                title: "常见问题",
                subtitle: "关于离岸公司注册的常见疑问",
                icon: "\u{2753}"
            )

            FAQListView(faqs: AppData.faqs)
                .padding(.horizontal)
        }
    }
}
