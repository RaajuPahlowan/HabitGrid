import SwiftUI
import UIKit
import Photos

struct ShareSheetView: View {
    @Environment(\.dismiss) private var dismiss
    let habit: Habit

    @State private var theme: ShareTheme = .dark
    @State private var format: ShareFormat = .square
    @State private var image: UIImage?
    @State private var saved = false
    @State private var saving = false
    @State private var saveError: String?

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Group {
                    if let image {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .shadow(radius: 8, y: 4)
                    } else {
                        ProgressView()
                    }
                }
                .frame(maxHeight: .infinity)

                Picker("Theme", selection: $theme) {
                    ForEach(ShareTheme.allCases) { Text($0.label).tag($0) }
                }
                .pickerStyle(.segmented)

                Picker("Format", selection: $format) {
                    ForEach(ShareFormat.allCases) { Text($0.label).tag($0) }
                }
                .pickerStyle(.segmented)

                if let image {
                    HStack(spacing: 12) {
                        ShareLink(
                            item: Image(uiImage: image),
                            preview: SharePreview(habit.name, image: Image(uiImage: image))
                        ) {
                            Label("Share", systemImage: "square.and.arrow.up")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)

                        Button {
                            Task { await saveToPhotos(image) }
                        } label: {
                            Label(saved ? "Saved" : "Save to Photos", systemImage: saved ? "checkmark" : "photo")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.bordered)
                        .disabled(saving)
                    }
                    .controlSize(.large)
                }
            }
            .padding(16)
            .navigationTitle("Share")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) { Button("Done") { dismiss() } }
            }
            .onAppear(perform: render)
            .onChange(of: theme) { render() }
            .onChange(of: format) { render() }
            .alert("Couldn’t save photo", isPresented: Binding(
                get: { saveError != nil },
                set: { if !$0 { saveError = nil } }
            )) {
                Button("OK", role: .cancel) { saveError = nil }
            } message: {
                Text(saveError ?? "Please try again.")
            }
        }
        .presentationDetents([.large])
    }

    @MainActor
    private func saveToPhotos(_ image: UIImage) async {
        saving = true
        saved = false
        defer { saving = false }
        let status = await PHPhotoLibrary.requestAuthorization(for: .addOnly)
        guard status == .authorized || status == .limited else {
            saveError = "Allow HabitGrid to add photos in Settings, then try again."
            return
        }
        do {
            try await PHPhotoLibrary.shared().performChanges {
                PHAssetChangeRequest.creationRequestForAsset(from: image)
            }
            // A different preview may have been selected while the save was in progress.
            saved = self.image === image
        } catch {
            saveError = error.localizedDescription
        }
    }

    private func render() {
        saved = false
        let card = ShareCardView(
            name: habit.name,
            icon: habit.icon,
            color: habit.color,
            days: habit.completionDays,
            stats: habit.stats,
            theme: theme,
            format: format
        )
        let renderer = ImageRenderer(content: card)
        renderer.scale = 3
        image = renderer.uiImage
    }
}
