import SwiftUI
import SwiftData

struct BeansView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(filter: #Predicate<CoffeeBean> { !$0.isFinished }, sort: \CoffeeBean.purchaseDate, order: .reverse)
    private var activeBeans: [CoffeeBean]
    @State private var showAddBean = false

    var body: some View {
        NavigationStack {
            Group {
                if activeBeans.isEmpty {
                    ContentUnavailableView(
                        "No Beans",
                        systemImage: "circle.grid.3x3.fill",
                        description: Text("Add your coffee beans to track inventory")
                    )
                } else {
                    List(activeBeans) { bean in
                        BeanRow(bean: bean)
                            .swipeActions(edge: .trailing) {
                                Button(role: .destructive) {
                                    bean.isFinished = true
                                } label: {
                                    Label("Finished", systemImage: "checkmark")
                                }
                            }
                    }
                }
            }
            .navigationTitle("Beans")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showAddBean = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAddBean) {
                AddBeanView()
            }
        }
    }
}

struct BeanRow: View {
    let bean: CoffeeBean

    var body: some View {
        HStack(spacing: 12) {
            Circle()
                .fill(Color(hex: bean.roastLevel.color))
                .frame(width: 40, height: 40)
                .overlay(
                    Circle().stroke(.quaternary, lineWidth: 1)
                )

            VStack(alignment: .leading, spacing: 2) {
                Text(bean.name.isEmpty ? "Unnamed Bean" : bean.name)
                    .font(.headline)
                if !bean.roaster.isEmpty {
                    Text(bean.roaster)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                HStack {
                    if !bean.origin.isEmpty {
                        Label(bean.origin, systemImage: "map")
                    }
                    Text(bean.roastLevel.rawValue)
                }
                .font(.caption)
                .foregroundStyle(.tertiary)
            }

            Spacer()
        }
        .padding(.vertical, 4)
    }
}

struct AddBeanView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @State private var name = ""
    @State private var origin = ""
    @State private var roaster = ""
    @State private var roastLevel: RoastLevel = .medium
    @State private var notes = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("Bean Info") {
                    TextField("Name", text: $name)
                    TextField("Origin", text: $origin)
                    TextField("Roaster", text: $roaster)
                    Picker("Roast Level", selection: $roastLevel) {
                        ForEach(RoastLevel.allCases, id: \.self) { level in
                            HStack {
                                Circle()
                                    .fill(Color(hex: level.color))
                                    .frame(width: 12, height: 12)
                                Text(level.rawValue)
                            }
                            .tag(level)
                        }
                    }
                }

                Section("Notes") {
                    TextField("Tasting notes...", text: $notes, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle("Add Bean")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let bean = CoffeeBean(
                            name: name,
                            origin: origin,
                            roaster: roaster,
                            roastLevel: roastLevel,
                            notes: notes
                        )
                        modelContext.insert(bean)
                        dismiss()
                    }
                    .disabled(name.isEmpty)
                }
            }
        }
    }
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

#Preview {
    BeansView()
        .modelContainer(for: CoffeeBean.self, inMemory: true)
}
