import SwiftUI
import SwiftData

struct JournalView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \BrewEntry.date, order: .reverse) private var entries: [BrewEntry]
    @State private var searchText = ""

    private var filteredEntries: [BrewEntry] {
        if searchText.isEmpty { return entries }
        return entries.filter {
            $0.beanName.localizedCaseInsensitiveContains(searchText) ||
            $0.method.rawValue.localizedCaseInsensitiveContains(searchText) ||
            $0.notes.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        NavigationStack {
            Group {
                if entries.isEmpty {
                    ContentUnavailableView(
                        "No Brews Yet",
                        systemImage: "cup.and.saucer",
                        description: Text("Start your first brew to see it here")
                    )
                } else {
                    List(filteredEntries) { entry in
                        BrewEntryRow(entry: entry)
                            .swipeActions(edge: .trailing) {
                                Button(role: .destructive) {
                                    modelContext.delete(entry)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                    }
                    .searchable(text: $searchText, prompt: "Search brews...")
                }
            }
            .navigationTitle("Journal")
        }
    }
}

struct BrewEntryRow: View {
    let entry: BrewEntry

    private var timeString: String {
        let mins = Int(entry.brewTime) / 60
        let secs = Int(entry.brewTime) % 60
        if mins > 0 {
            return String(format: "%d:%02d", mins, secs)
        }
        return String(format: "%ds", secs)
    }

    var body: some View {
        HStack(spacing: 12) {
            // Method icon
            Image(systemName: entry.method.icon)
                .font(.title2)
                .foregroundStyle(.brown)
                .frame(width: 36)

            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(entry.method.rawValue)
                        .font(.headline)
                    if !entry.beanName.isEmpty {
                        Text("·")
                            .foregroundStyle(.secondary)
                        Text(entry.beanName)
                            .foregroundStyle(.secondary)
                    }
                }

                HStack(spacing: 12) {
                    Label(String(format: "%.1fin", entry.doseWeight), systemImage: "arrow.down.circle")
                    Label(String(format: "%.1fout", entry.yieldWeight), systemImage: "arrow.up.circle")
                    Label(timeString, systemImage: "clock")
                    Label(String(format: "1:%.1f", entry.extractionRatio), systemImage: "drop")
                }
                .font(.caption)
                .foregroundStyle(.secondary)
            }

            Spacer()

            // Rating
            if entry.rating > 0 {
                HStack(spacing: 1) {
                    ForEach(1...entry.rating, id: \.self) { _ in
                        Image(systemName: "star.fill")
                            .font(.caption2)
                            .foregroundStyle(.yellow)
                    }
                }
            }

            VStack(alignment: .trailing) {
                Text(entry.date, style: .date)
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    JournalView()
        .modelContainer(for: BrewEntry.self, inMemory: true)
}
