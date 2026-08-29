import SwiftUI
import SwiftData
import Charts

struct InsightsView: View {
    @Query private var entries: [BrewEntry]

    var body: some View {
        NavigationStack {
            Group {
                if entries.isEmpty {
                    ContentUnavailableView(
                        "No Data Yet",
                        systemImage: "chart.xyaxis.line",
                        description: Text("Brew some coffee to see your insights")
                    )
                } else {
                    ScrollView {
                        VStack(spacing: 20) {
                            // Summary cards
                            HStack(spacing: 12) {
                                StatCard(title: "Total Brews", value: "\(entries.count)", icon: "cup.and.saucer")
                                StatCard(title: "Avg Time", value: avgTimeString, icon: "clock")
                            }
                            .padding(.horizontal)

                            // Brew method distribution
                            ChartCard(title: "Brew Methods") {
                                let methodCounts = Dictionary(grouping: entries, by: \.method)
                                    .mapValues { $0.count }
                                    .sorted { $0.value > $1.value }

                                Chart(methodCounts, id: \.key) { item in
                                    SectorMark(
                                        angle: .value("Count", item.value),
                                        innerRadius: .ratio(0.5),
                                        angularInset: 2
                                    )
                                    .foregroundStyle(Color.brown.gradient)
                                    .annotation(position: .overlay) {
                                        VStack(spacing: 2) {
                                            Text(item.key.rawValue)
                                                .font(.caption2)
                                            Text("\(item.value)")
                                                .font(.caption.bold())
                                        }
                                    }
                                }
                                .frame(height: 200)
                            }

                            // Extraction ratio trend
                            if entries.count >= 2 {
                                ChartCard(title: "Extraction Ratio Trend") {
                                    let recent = Array(entries.suffix(20))
                                    Chart(recent) { entry in
                                        LineMark(
                                            x: .value("Brew", entry.date),
                                            y: .value("Ratio", entry.extractionRatio)
                                        )
                                        .foregroundStyle(.brown)
                                        .interpolationMethod(.catmullRom)

                                        PointMark(
                                            x: .value("Brew", entry.date),
                                            y: .value("Ratio", entry.extractionRatio)
                                        )
                                        .foregroundStyle(.brown)
                                    }
                                    .frame(height: 200)
                                    .chartYAxisLabel("1:x Ratio")
                                }
                            }

                            // Rating distribution
                            let rated = entries.filter { $0.rating > 0 }
                            if !rated.isEmpty {
                                ChartCard(title: "Ratings") {
                                    let ratingCounts = Dictionary(grouping: rated, by: \.rating)
                                        .map { (key: $0.key, value: $0.value.count) }
                                        .sorted { $0.key < $1.key }

                                    Chart(ratingCounts, id: \.key) { item in
                                        BarMark(
                                            x: .value("Rating", "\(item.key)★"),
                                            y: .value("Count", item.value)
                                        )
                                        .foregroundStyle(.yellow.gradient)
                                    }
                                    .frame(height: 150)
                                }
                            }
                        }
                        .padding(.vertical)
                    }
                }
            }
            .navigationTitle("Insights")
        }
    }

    private var avgTimeString: String {
        guard !entries.isEmpty else { return "—" }
        let avg = entries.map(\.brewTime).reduce(0, +) / Double(entries.count)
        let mins = Int(avg) / 60
        let secs = Int(avg) % 60
        return mins > 0 ? String(format: "%d:%02d", mins, secs) : "\(secs)s"
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(.brown)
            Text(value)
                .font(.title.bold())
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
    }
}

struct ChartCard<Content: View>: View {
    let title: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)
                .padding(.horizontal)
            content
                .padding(.horizontal)
        }
    }
}

#Preview {
    InsightsView()
        .modelContainer(for: BrewEntry.self, inMemory: true)
}
