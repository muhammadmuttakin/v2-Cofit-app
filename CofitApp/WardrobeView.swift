//
//  WardrobeView.swift
//  CofitApp
//
//  Created by Muhammad Muttakin on 21/04/26.
//

//
//  WardrobeView.swift
//  Cofit
//

import SwiftUI

// MARK: - Model
struct WardrobeItem: Identifiable {
    let id = UUID()
    let colorName: String
    let color: Color
    let category: WardrobeCategory
}

enum WardrobeCategory: String, CaseIterable {
    case all = "Semua"
    case top = "Atasan"
    case bottom = "Bawahan"
}

struct WardrobeView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedFilter: WardrobeCategory = .all
    @State private var showDeleteConfirm: Bool = false
    @State private var itemToDelete: WardrobeItem? = nil

    let items: [WardrobeItem] = [
        WardrobeItem(colorName: "Navy",    color: Color(red: 0.18, green: 0.31, blue: 0.45), category: .bottom),
        WardrobeItem(colorName: "Camel",   color: Color(red: 0.56, green: 0.42, blue: 0.31), category: .top),
        WardrobeItem(colorName: "Forest",  color: Color(red: 0.23, green: 0.37, blue: 0.28), category: .bottom),
        WardrobeItem(colorName: "Khaki",   color: Color(red: 0.72, green: 0.62, blue: 0.53), category: .bottom),
        WardrobeItem(colorName: "Cream",   color: Color(red: 0.96, green: 0.92, blue: 0.85), category: .top),
        WardrobeItem(colorName: "Burgundy",color: Color(red: 0.52, green: 0.15, blue: 0.20), category: .top),
        WardrobeItem(colorName: "Slate",   color: Color(red: 0.44, green: 0.50, blue: 0.56), category: .top),
        WardrobeItem(colorName: "Olive",   color: Color(red: 0.42, green: 0.45, blue: 0.22), category: .bottom),
        WardrobeItem(colorName: "Blush",   color: Color(red: 0.91, green: 0.74, blue: 0.72), category: .top),
        WardrobeItem(colorName: "Charcoal",color: Color(red: 0.28, green: 0.28, blue: 0.30), category: .bottom),
    ]

    var filteredItems: [WardrobeItem] {
        switch selectedFilter {
        case .all:    return items
        case .top:    return items.filter { $0.category == .top }
        case .bottom: return items.filter { $0.category == .bottom }
        }
    }

    let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12),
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

                    Text("Wardrobe Saya")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.textPrimary)

                    Spacer()

                    // Placeholder for symmetry
                    Color.clear.frame(width: 40, height: 40)
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)

                // MARK: - Summary
                HStack(spacing: 0) {
                    WardrobeStat(
                        count: items.filter { $0.category == .top }.count,
                        label: "Atasan",
                        icon: "tshirt.fill"
                    )
                    Divider().frame(height: 36)
                    WardrobeStat(
                        count: items.filter { $0.category == .bottom }.count,
                        label: "Bawahan",
                        icon: "figure.stand"
                    )
                    Divider().frame(height: 36)
                    WardrobeStat(
                        count: items.count,
                        label: "Total",
                        icon: "square.grid.2x2.fill"
                    )
                }
                .padding(.vertical, 14)
                .background(Color.white.opacity(0.8))
                .cornerRadius(16)
                .padding(.horizontal, 20)
                .padding(.top, 16)

                // MARK: - Filter Pills
                HStack(spacing: 8) {
                    ForEach(WardrobeCategory.allCases, id: \.self) { filter in
                        FilterPill(
                            title: filter.rawValue,
                            isSelected: selectedFilter == filter
                        ) {
                            withAnimation(.spring(response: 0.3)) {
                                selectedFilter = filter
                            }
                        }
                    }
                    Spacer()
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)

                // MARK: - Grid
                ScrollView {
                    if filteredItems.isEmpty {
                        VStack(spacing: 16) {
                            Image(systemName: "tshirt")
                                .font(.system(size: 44, weight: .light))
                                .foregroundColor(.textSecondary.opacity(0.4))
                            Text("Belum ada item")
                                .font(.system(size: 15))
                                .foregroundColor(.textSecondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.top, 60)
                    } else {
                        LazyVGrid(columns: columns, spacing: 12) {
                            ForEach(filteredItems) { item in
                                WardrobeCard(item: item)
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 16)
                        .padding(.bottom, 32)
                    }
                }
            }
        }
        .navigationBarHidden(true)
    }
}

// MARK: - Wardrobe Card
struct WardrobeCard: View {
    let item: WardrobeItem

    var body: some View {
        VStack(spacing: 0) {
            // Color swatch
            ZStack(alignment: .topTrailing) {
                RoundedRectangle(cornerRadius: 14)
                    .fill(item.color)
                    .frame(height: 90)
                    .shadow(color: item.color.opacity(0.35), radius: 6, x: 0, y: 3)

                // Category badge
                Text(item.category == .top ? "Atasan" : "Bawahan")
                    .font(.system(size: 9, weight: .semibold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 3)
                    .background(Color.black.opacity(0.25))
                    .cornerRadius(6)
                    .padding(6)
            }

            // Color name
            Text(item.colorName)
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(.textPrimary)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 4)
                .padding(.top, 8)
                .padding(.bottom, 10)
        }
        .background(Color.white.opacity(0.7))
        .cornerRadius(16)
    }
}

// MARK: - Filter Pill
struct FilterPill: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 13, weight: isSelected ? .semibold : .regular))
                .foregroundColor(isSelected ? .textButton : .textSecondary)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(isSelected ? Color.bgPrimary : Color.white.opacity(0.7))
                .cornerRadius(20)
        }
    }
}

// MARK: - Stat Cell
struct WardrobeStat: View {
    let count: Int
    let label: String
    let icon: String

    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 13))
                .foregroundColor(.bgPrimary)
            Text("\(count)")
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(.textPrimary)
            Text(label)
                .font(.system(size: 11))
                .foregroundColor(.textSecondary)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    WardrobeView()
}
