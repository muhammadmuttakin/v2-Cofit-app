import SwiftUI

struct MainView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Color.bgScreen
                    .ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 28) {
                        ToneTypes()
                        StartButtonOutfit()
                        WardrobeButtonHome()   // ← Tambahan
                        HistoryOutfit()
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 16)
                }
            }
        }
    }
}

// MARK: - Tone Types
struct ToneTypes: View {
    @State var fullName: String = ""

    var body: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Hai, Rara")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundStyle(Color.textPrimary)
                Text("Ayo cari kombinasi warna hari ini")
                    .font(.subheadline)
                    .foregroundStyle(Color.textSecondary)
            }

            Spacer()

//            NavigationLink {
//                // SkintoneCameraView()
//            } label: {
//                HStack(spacing: 6) {
//                    Circle()
//                        .foregroundStyle(Color.brown.opacity(0.5))
//                        .frame(width: 20, height: 20)
//                    Text("Tan · Warm")
//                        .font(.caption)
//                        .fontWeight(.medium)
//                        .foregroundStyle(Color.textPrimary)
//                    Image(systemName: "chevron.down")
//                        .font(.system(size: 9, weight: .semibold))
//                        .foregroundStyle(Color.textSecondary)
//                }
//                .padding(.horizontal, 12)
//                .padding(.vertical, 8)
//                .background(Color.white)
//                .clipShape(Capsule())
//                .shadow(color: .black.opacity(0.06), radius: 6, x: 0, y: 2)
//            }
        }
    }
}

// MARK: - Start Button
struct StartButtonOutfit: View {
    var body: some View {
        NavigationLink {
            OutfitSelectedView()
        } label: {
            HStack(spacing: 16) {
                VStack(alignment: .leading, spacing: 8) {
                    Image("matching")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 35)

                    VStack(alignment: .leading, spacing: 4) {
                        Text("Cari baju hari ini")
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundStyle(Color.textPrimary)
                        Text("Temukan kombinasi warna terbaikmu")
                            .font(.caption)
                            .foregroundStyle(Color.textSecondary)
                    }
                }

                Spacer()

                ZStack {
                    Circle()
                        .foregroundStyle(Color.bgPrimary)
                        .frame(width: 40, height: 40)
                    Image(systemName: "arrow.right")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(Color.textButton)
                }
            }
            .padding(40)
            .frame(maxWidth: .infinity)
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .shadow(color: .black.opacity(0.06), radius: 10, x: 0, y: 3)
        }
    }
}

// MARK: - Wardrobe Button (Tambahan)
struct WardrobeButtonHome: View {
    var body: some View {
        HStack(spacing: 12) {
            // Wardrobe
            NavigationLink {
                WardrobeView()
            } label: {
                HStack(spacing: 10) {
                    ZStack {
                        Circle()
                            .fill(Color.bgSecondary)
                            .frame(width: 36, height: 36)
                        Image(systemName: "tshirt.fill")
                            .font(.system(size: 15))
                            .foregroundStyle(Color.bgPrimary)
                    }
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Wardrobe")
                            .font(.system(size: 12))
                            .fontWeight(.semibold)
                            .foregroundStyle(Color.textPrimary)
                        Text("Lihat koleksi")
                            .font(.caption2)
                            .foregroundStyle(Color.textSecondary)
                    }
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.caption)
                        .foregroundStyle(Color.textSecondary)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 14)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .shadow(color: .black.opacity(0.05), radius: 6, x: 0, y: 2)
            }

            // Tambah item wardrobe
            NavigationLink {
                CameraWardrobeView()
            } label: {
                HStack(spacing: 10) {
                    ZStack {
                        Circle()
                            .fill(Color.bgPrimary)
                            .frame(width: 36, height: 36)
                        Image(systemName: "plus")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundStyle(Color.textButton)
                    }
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Tambah")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundStyle(Color.textPrimary)
                        Text("Foto pakaian")
                            .font(.caption2)
                            .foregroundStyle(Color.textSecondary)
                    }
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.caption)
                        .foregroundStyle(Color.textSecondary)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 14)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .shadow(color: .black.opacity(0.05), radius: 6, x: 0, y: 2)
            }
        }
    }
}

// MARK: - History
struct HistoryOutfit: View {
    var body: some View {
        VStack(spacing: 12) {
            HStack {
                Text("Riwayat")
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color.textPrimary)
                Spacer()
                Button {} label: {
                    Text("Lihat semua")
                        .font(.caption)
                        .foregroundStyle(Color.textSecondary)
                }
            }

            VStack(spacing: 10) {
                HistoryRow(
                    name: "Navy + Khaki",
                    colors: [Color.blue.opacity(0.7), Color.brown.opacity(0.4)]
                )
                HistoryRow(
                    name: "Camel + Forest",
                    colors: [Color.yellow.opacity(0.5), Color.green.opacity(0.5)]
                )
            }
        }
    }
}

struct HistoryRow: View {
    let name: String
    let colors: [Color]

    var body: some View {
        HStack(spacing: 14) {
            HStack(spacing: -8) {
                ForEach(Array(colors.enumerated()), id: \.offset) { index, color in
                    RoundedRectangle(cornerRadius: 8)
                        .foregroundStyle(color)
                        .frame(width: 32, height: 40)
                        .shadow(color: .black.opacity(0.06), radius: 3, x: 0, y: 1)
                        .zIndex(Double(index))
                }
            }

            Text(name)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundStyle(Color.textPrimary)

            Spacer()

            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundStyle(Color.textSecondary)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .frame(maxWidth: .infinity)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.04), radius: 6, x: 0, y: 2)
    }
}

#Preview {
    MainView()
}
