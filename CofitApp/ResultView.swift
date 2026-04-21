//
//  ResultView.swift
//  Cofit
//

import SwiftUI

struct ResultView: View {
    @Environment(\.dismiss) private var dismiss

    var scannedColor: Color = Color(red: 0.18, green: 0.31, blue: 0.45)
    var scannedColorName: String = "Navy"
    var scannedPart: String = "Atasan"

    @State private var isSaved: Bool = false
    @State private var selectedMatch: MatchItem? = nil

    var oppositeLabel: String {
        scannedPart == "Atasan" ? "Bawahan" : "Atasan"
    }

    // Simulated wardrobe matches
    let matchItems: [MatchItem] = [
        MatchItem(colorName: "Khaki",    color: Color(red: 0.72, green: 0.62, blue: 0.53), matchLevel: .good),
        MatchItem(colorName: "Cream",    color: Color(red: 0.96, green: 0.92, blue: 0.85), matchLevel: .good),
        MatchItem(colorName: "Olive",    color: Color(red: 0.42, green: 0.45, blue: 0.22), matchLevel: .good),
//        MatchItem(colorName: "Charcoal", color: Color(red: 0.28, green: 0.28, blue: 0.30), matchLevel: .good),
//        MatchItem(colorName: "Burgundy", color: Color(red: 0.52, green: 0.15, blue: 0.20), matchLevel: .okay),
    ]

    var body: some View {
        ZStack {
            Color.bgScreen.ignoresSafeArea()

            VStack(spacing: 0) {
                // MARK: - Header
                HStack {
                    Button { dismiss() } label: {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.textPrimary)
                            .frame(width: 40, height: 40)
                            .background(Color.white.opacity(0.8))
                            .clipShape(Circle())
                    }

                    Spacer()

                    Text("Hasil Scan")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.textPrimary)

                    Spacer()

                    // Save button
                    Button {
                        withAnimation(.spring()) { isSaved.toggle() }
                    } label: {
                        Image(systemName: isSaved ? "bookmark.fill" : "bookmark")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(isSaved ? .bgPrimary : .textPrimary)
                            .frame(width: 40, height: 40)
                            .background(Color.white.opacity(0.8))
                            .clipShape(Circle())
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)

                ScrollView {
                    VStack(spacing: 16) {
                        // MARK: - Scanned Color Card
                        VStack(spacing: 0) {
                            HStack(spacing: 16) {
                                // Large color swatch
                                RoundedRectangle(cornerRadius: 18)
                                    .fill(scannedColor)
                                    .frame(width: 80, height: 80)
                                    .shadow(color: scannedColor.opacity(0.45), radius: 10, x: 0, y: 5)

                                VStack(alignment: .leading, spacing: 6) {
                                    Text("Warna \(scannedPart)")
                                        .font(.system(size: 13))
                                        .foregroundColor(.textSecondary)
                                    Text(scannedColorName)
                                        .font(.system(size: 26, weight: .bold))
                                        .foregroundColor(.textPrimary)

                                    HStack(spacing: 6) {
                                        Image(systemName: scannedPart == "Atasan" ? "tshirt.fill" : "figure.stand")
                                            .font(.system(size: 11))
                                            .foregroundColor(.textButton)
                                        Text(scannedPart)
                                            .font(.system(size: 11, weight: .semibold))
                                            .foregroundColor(.textButton)
                                    }
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 4)
                                    .background(Color.bgPrimary)
                                    .cornerRadius(10)
                                }

                                Spacer()
                            }
                            .padding(20)
                        }
                        .background(Color.white.opacity(0.8))
                        .cornerRadius(20)
                        .padding(.horizontal, 20)
                        .padding(.top, 16)

                        // MARK: - Matches Section
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text("Pasangan dari Wardrobe")
                                        .font(.system(size: 16, weight: .semibold))
                                        .foregroundColor(.textPrimary)
                                    Text("\(oppositeLabel) yang cocok dengan \(scannedColorName)")
                                        .font(.system(size: 13))
                                        .foregroundColor(.textSecondary)
                                }
                                Spacer()
                                Text("\(matchItems.count) item")
                                    .font(.system(size: 12))
                                    .foregroundColor(.textSecondary)
                            }
                            .padding(.horizontal, 20)

                            // Match cards
                            ForEach(matchItems) { item in
                                MatchCard(
                                    item: item,
                                    scannedColor: scannedColor,
                                    isSelected: selectedMatch?.id == item.id,
                                    oppositeLabel: oppositeLabel
                                ) {
                                    withAnimation(.spring(response: 0.3)) {
                                        if selectedMatch?.id == item.id {
                                            selectedMatch = nil
                                        } else {
                                            selectedMatch = item
                                        }
                                    }
                                }
                            }
                        }

                        // MARK: - Save + Cancel Buttons
                        HStack(spacing: 12) {
                            // Cancel
                            Button {
                                dismiss()
                            } label: {
                                HStack(spacing: 8) {
                                    Image(systemName: "xmark")
                                        .font(.system(size: 14, weight: .semibold))
                                    Text("Batal")
                                        .font(.system(size: 15, weight: .semibold))
                                }
                                .foregroundColor(.textSecondary)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(Color.white)
                                .cornerRadius(16)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(Color.textSecondary.opacity(0.25), lineWidth: 1.5)
                                )
                            }

                            // Save
                            Button {
                                withAnimation(.spring()) { isSaved = true }
                            } label: {
                                HStack(spacing: 8) {
                                    Image(systemName: isSaved ? "checkmark.circle.fill" : "bookmark.fill")
                                        .font(.system(size: 14, weight: .semibold))
                                    Text(isSaved ? "Tersimpan" : "Simpan")
                                        .font(.system(size: 15, weight: .semibold))
                                }
                                .foregroundColor(Color(red: 0.23, green: 0.60, blue: 0.36))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(
                                    isSaved
                                        ? Color(red: 0.23, green: 0.60, blue: 0.36).opacity(0.12)
                                        : Color(red: 0.23, green: 0.60, blue: 0.36).opacity(0.15)
                                )
                                .cornerRadius(16)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(Color(red: 0.23, green: 0.60, blue: 0.36).opacity(0.4), lineWidth: 1.5)
                                )
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 32)
                    }
                }
            }
        }
        .navigationBarHidden(true)
    }
}

// MARK: - Match Level
enum MatchLevel {
    case great, good, okay

    var label: String {
        switch self {
        case .great: return "Sangat Cocok"
        case .good:  return "Cocok"
        case .okay:  return "Bisa Dipakai"
        }
    }

    var color: Color {
        switch self {
        case .great: return Color(red: 0.23, green: 0.60, blue: 0.36)
        case .good:  return Color(red: 0.18, green: 0.44, blue: 0.70)
        case .okay:  return Color(red: 0.70, green: 0.50, blue: 0.10)
        }
    }

    var icon: String {
        switch self {
        case .great: return "checkmark.seal.fill"
        case .good:  return "checkmark.circle.fill"
        case .okay:  return "minus.circle.fill"
        }
    }
}

// MARK: - Match Item Model
struct MatchItem: Identifiable {
    let id = UUID()
    let colorName: String
    let color: Color
    let matchLevel: MatchLevel
}

// MARK: - Match Card
struct MatchCard: View {
    let item: MatchItem
    let scannedColor: Color
    let isSelected: Bool
    let oppositeLabel: String
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 14) {
                // Color pair preview
                ZStack(alignment: .bottomTrailing) {
                    // Scanned color (background)
                    RoundedRectangle(cornerRadius: 14)
                        .fill(scannedColor)
                        .frame(width: 52, height: 52)

                    // Match color (overlay)
                    RoundedRectangle(cornerRadius: 10)
                        .fill(item.color)
                        .frame(width: 32, height: 32)
                        .shadow(color: item.color.opacity(0.3), radius: 4, x: 0, y: 2)
                        .offset(x: 6, y: 6)
                }
                .frame(width: 58, height: 58)

                // Info
                VStack(alignment: .leading, spacing: 4) {
                    Text(item.colorName)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.textPrimary)
                    Text(oppositeLabel)
                        .font(.system(size: 12))
                        .foregroundColor(.textSecondary)
                }

                Spacer()

                // Match badge
                HStack(spacing: 4) {
                    Image(systemName: item.matchLevel.icon)
                        .font(.system(size: 11))
                    Text(item.matchLevel.label)
                        .font(.system(size: 11, weight: .semibold))
                }
                .foregroundColor(item.matchLevel.color)
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .background(item.matchLevel.color.opacity(0.1))
                .cornerRadius(10)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.white.opacity(0.8))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(isSelected ? Color.bgPrimary : Color.clear, lineWidth: 2)
                    )
            )
            .padding(.horizontal, 20)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    NavigationStack {
        ResultView(
            scannedColor: Color(red: 0.18, green: 0.31, blue: 0.45),
            scannedColorName: "Navy",
            scannedPart: "Atasan"
        )
    }
}
