import SwiftUI

struct VSCompareView: View {
    @State private var regionId1: String = "singapore"
    @State private var regionId2: String = "hongkong"
    @State private var regionId3: String = "bvi"

    private var selectedRegions: [Region] {
        let ids = [regionId1, regionId2, regionId3]
        return ids.compactMap { id in AppData.regions.first(where: { $0.id == id }) }
    }

    var body: some View {
        VStack(spacing: 16) {
            SectionHeader(
                title: "VS 对比",
                subtitle: "选择3个地区进行详细对比",
                icon: "\u{2694}\u{FE0F}"
            )

            // 3 pickers
            HStack(spacing: 8) {
                regionPicker(selection: $regionId1, label: "地区 1")
                regionPicker(selection: $regionId2, label: "地区 2")
                regionPicker(selection: $regionId3, label: "地区 3")
            }
            .padding(.horizontal)

            // Comparison table
            VStack(spacing: 0) {
                Group {
                    compareRow(title: "注册费用", values: selectedRegions.map { "$\($0.registrationFee)" }, isLowest: findLowestIndex(selectedRegions.map { $0.registrationFee }))
                    Divider()
                    compareRow(title: "年维护费", values: selectedRegions.map { "$\($0.annualFee)" }, isLowest: findLowestIndex(selectedRegions.map { $0.annualFee }))
                    Divider()
                    compareRow(title: "企业税率", values: selectedRegions.map { $0.corporateTax })
                    Divider()
                    compareRow(title: "隐私保护", values: selectedRegions.map { $0.privacy.rawValue })
                    Divider()
                    compareRow(title: "银行开户", values: selectedRegions.map { $0.banking.rawValue })
                }
                Group {
                    Divider()
                    compareRow(title: "注册时间", values: selectedRegions.map { $0.registrationTime })
                    Divider()
                    compareListRow(title: "适合场景", lists: selectedRegions.map { Array($0.suitableFor.prefix(3)) })
                    Divider()
                    compareListRow(title: "优势", lists: selectedRegions.map { Array($0.pros.prefix(3)) })
                    Divider()
                    compareListRow(title: "劣势", lists: selectedRegions.map { Array($0.cons.prefix(3)) })
                }
            }
            .background(Color(.systemGray6))
            .cornerRadius(12)
            .padding(.horizontal)
            .animation(.smooth, value: regionId1)
            .animation(.smooth, value: regionId2)
            .animation(.smooth, value: regionId3)
        }
    }

    private func regionPicker(selection: Binding<String>, label: String) -> some View {
        VStack(spacing: 4) {
            if let region = AppData.regions.first(where: { $0.id == selection.wrappedValue }) {
                Text(region.flag)
                    .font(.system(size: 24))
            }
            Picker(label, selection: selection) {
                ForEach(AppData.regions) { region in
                    Text("\(region.flag) \(String(region.name.prefix(4)))").tag(region.id)
                }
            }
            .pickerStyle(.menu)
            .labelsHidden()
            .accessibilityLabel("选择对比地区")
        }
        .frame(maxWidth: .infinity)
    }

    private func compareRow(title: String, values: [String], isLowest: Int? = nil) -> some View {
        HStack(spacing: 0) {
            Text(title)
                .font(.caption)
                .fontWeight(.semibold)
                .frame(width: 70, alignment: .leading)
                .padding(.leading, 8)

            ForEach(Array(values.enumerated()), id: \.offset) { index, value in
                Text(value)
                    .font(.caption)
                    .fontWeight(isLowest == index ? .bold : .regular)
                    .foregroundColor(isLowest == index ? Color.green : Color.primary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 2)
                    .padding(.horizontal, 4)
                    .background(
                        isLowest == index
                            ? Color.green.opacity(0.1)
                            : Color.clear
                    )
                    .cornerRadius(4)
            }
        }
        .padding(.vertical, 10)
    }

    private func compareListRow(title: String, lists: [[String]]) -> some View {
        HStack(alignment: .top, spacing: 0) {
            Text(title)
                .font(.caption)
                .fontWeight(.semibold)
                .frame(width: 70, alignment: .leading)
                .padding(.leading, 8)

            ForEach(Array(lists.enumerated()), id: \.offset) { _, items in
                VStack(alignment: .leading, spacing: 2) {
                    ForEach(items, id: \.self) { item in
                        Text("- \(item)")
                            .font(.caption2)
                    }
                }
                .frame(maxWidth: .infinity)
            }
        }
        .padding(.vertical, 10)
    }

    private func findLowestIndex(_ values: [Int]) -> Int? {
        guard let minValue = values.min() else { return nil }
        return values.firstIndex(of: minValue)
    }
}
