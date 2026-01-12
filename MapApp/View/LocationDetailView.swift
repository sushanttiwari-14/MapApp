import SwiftUI
import MapKit

struct LocationDetailView: View {

    let location: Location
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {

                // MARK: - Image Header
                imageSection

                // MARK: - Content
                VStack(alignment: .leading, spacing: 12) {

                    Text(location.name)
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text(location.cityName)
                        .font(.title3)
                        .foregroundStyle(.secondary)

                    Divider()
                        .padding(.vertical, 4)

                    Text(location.description)
                        .font(.body)
                        .lineSpacing(4)

                    // Wikipedia Link
                    if let url = URL(string: location.link) {
                        Link("Read more on Wikipedia", destination: url)
                            .font(.headline)
                            .foregroundColor(.blue)
                            .padding(.top, 4)
                    }

                    // MARK: - Map Preview
                    Map {
                        Marker(location.name, coordinate: location.coordinate)
                    }
                    .frame(height: 160)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .shadow(radius: 5)
                    .padding(.top, 8)

                }
                .padding()
            }
        }
        .ignoresSafeArea(edges: .top)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(.title2)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }
}

private extension LocationDetailView {
    var imageSection: some View {
        Group {
            if !location.imageName.isEmpty {
                TabView {
                    ForEach(location.imageName, id: \.self) { name in
                        Image(name)
                            .resizable()
                            .scaledToFill()
                            .frame(maxWidth: .infinity)
                            .frame(height: 300)
                            .clipped()
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .automatic))
                .frame(height: 300)
            } else {
                ZStack {
                    Rectangle()
                        .fill(.ultraThinMaterial)
                    Image(systemName: "photo")
                        .font(.largeTitle)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
                .frame(height: 300)
            }
        }
    }
}

#Preview {
    LocationDetailView(
        location: LocationsDataService.locations.first!
    )
}
