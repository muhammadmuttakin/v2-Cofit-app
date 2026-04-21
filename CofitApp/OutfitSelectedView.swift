

//
//  OutfitSelectedView.swift
//  Cofit
//
//  Created by Muhammad Muttakin on 12/04/26.
//

import SwiftUI

enum OutfitType {
    case atasan, bawahan
}

struct OutfitSelectedView: View {
    @State private var selected: OutfitType? = nil

    var body: some View {
        ZStack {
            Color.bgScreen
                .ignoresSafeArea()
            VStack {
                HeaderScreenOutfit()
                HStack {
                    ButtonOutfitUpper(isSelected: selected == .atasan) {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            selected = .atasan
                        }
                    }
                    .padding(8)
                    ButtonOutfitBottom(isSelected: selected == .bawahan) {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            selected = .bawahan
                        }
                    }
                    .padding(8)
                }
                .padding(10)

                if let selected {
                    OutfitExplaination(selected: selected)
                        .transition(.opacity.combined(with: .move(edge: .top)))
                }

                Spacer()

                // Ganti bagian ButtonNext di OutfitSelectedView menjadi seperti ini

                if let selected {
                    ButtonNext(
                        title: "Continue",
                        destination: CameraColorView(
                            selectedPart: selected == .atasan ? "Atasan" : "Bawahan"
                        )
                    )
                    .transition(.opacity.combined(with: .move(edge: .bottom)))
                }
            }
            .animation(.easeInOut(duration: 0.25), value: selected)
        }
    }
}

struct HeaderScreenOutfit: View {
    var body: some View {
        VStack(alignment: .leading) {
            Text("Bagian mana yang ingin kamu match?")
                .font(.largeTitle)
                .foregroundStyle(Color.textPrimary)
            Text("Pilih bagian yang ingin kamu cari")
                .foregroundStyle(Color.textSecondary)
        }
        .padding(.bottom, 30)
    }
}

struct ButtonOutfitUpper: View {
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack {
                Image("Top")
                    .resizable()
                    .frame(width: 100, height: 100)
                    .opacity(isSelected ? 1 : 0.5)
                Text("Atasan")
                    .foregroundStyle(isSelected ? Color.textPrimary : Color.textSecondary)
                    .fontWeight(isSelected ? .semibold : .regular)
            }
            .frame(width: 180, height: 160)
            .background(isSelected ? Color.white : Color.clear)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(isSelected ? Color.textPrimary : Color.clear, lineWidth: 2)
            )
            .shadow(color: isSelected ? .black.opacity(0.08) : .clear, radius: 8, x: 0, y: 3)
        }
        .padding(.bottom, 30)
    }
}

struct ButtonOutfitBottom: View {
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack {
                Image("Bottom")
                    .resizable()
                    .frame(width: 80, height: 100)
                    .opacity(isSelected ? 1 : 0.5)
                Text("Bawahan")
                    .foregroundStyle(isSelected ? Color.textPrimary : Color.textSecondary)
                    .fontWeight(isSelected ? .semibold : .regular)
            }
            .frame(width: 180, height: 160)
            .background(isSelected ? Color.white : Color.clear)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(isSelected ? Color.textPrimary : Color.clear, lineWidth: 2)
            )
            .shadow(color: isSelected ? .black.opacity(0.08) : .clear, radius: 8, x: 0, y: 3)
        }
        .padding(.bottom, 30)
    }
}

struct OutfitExplaination: View {
    let selected: OutfitType

    var body: some View {
        VStack {
            Text(selected == .atasan
                 ? "Kamu memilih **atasan** -- Sistem akan mencarikan warna atasan yang cocok berdasarkan warna bawahan yang kamu pilih"
                 : "Kamu memilih **bawahan** -- Sistem akan mencarikan warna celana yang cocok berdasarkan warna baju yang kamu pilih"
            )
            .padding([.leading, .trailing], 10)
            .font(.system(size: 20))
            .foregroundStyle(Color.textPrimary)
        }
        .frame(width: 380, height: 100)
        .cornerRadius(20)
        .overlay(alignment: .leading) {
            UnevenRoundedRectangle(
                topLeadingRadius: 20,
                bottomLeadingRadius: 20
            )
            .fill(Color.bgPrimary)
            .frame(width: 6)
        }
    }
}

#Preview {
    OutfitSelectedView()
}
