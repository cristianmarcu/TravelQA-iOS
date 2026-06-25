import SwiftUI

struct MetricCard: View {
    let metric: QAMetric

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: metric.systemImage)
                .font(.title3)
                .foregroundStyle(.tint)

            Text(metric.value)
                .font(.title.bold())
                .foregroundStyle(.primary)

            VStack(alignment: .leading, spacing: 3) {
                Text(metric.title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.primary)

                Text(metric.subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 8))
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(.quaternary, lineWidth: 1)
        }
    }
}
