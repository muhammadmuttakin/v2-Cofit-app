//
//  CameraWardrobeView.swift
//  CofitApp
//
//  Created by Muhammad Muttakin on 21/04/26.
//

//
//  CameraWardrobeView.swift
//  Cofit
//

import SwiftUI

struct CameraWardrobeView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var isFlashOn: Bool = false
    @State private var showClassifySheet: Bool = false
    @State private var capturedColor: Color = .clear
    @State private var capturedColorName: String = ""
    @State private var showSavedToast: Bool = false
    @State private var savedCategory: String = ""

    let sampleColors: [(Color, String)] = [
        (Color(red: 0.18, green: 0.31, blue: 0.45), "Navy"),
        (Color(red: 0.56, green: 0.42, blue: 0.31), "Camel"),
        (Color(red: 0.23, green: 0.37, blue: 0.28), "Forest"),
        (Color(red: 0.72, green: 0.62, blue: 0.53), "Khaki"),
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

                    Text("Foto Wardrobe")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.textPrimary)

                    Spacer()

                    Button { isFlashOn.toggle() } label: {
                        Image(systemName: isFlashOn ? "bolt.fill" : "bolt.slash")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(isFlashOn ? .bgPrimary : .textPrimary)
                            .frame(width: 40, height: 40)
                            .background(Color.white.opacity(0.8))
                            .clipShape(Circle())
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)

                Text("Arahkan kamera ke pakaian kamu")
                    .font(.system(size: 14))
                    .foregroundColor(.textSecondary)
                    .padding(.top, 12)

                // MARK: - Camera Viewfinder
                ZStack {
                    RoundedRectangle(cornerRadius: 24)
                        .fill(Color(white: 0.88))
                        .frame(height: 360)

                    GeometryReader { geo in
                        let w = geo.size.width
                        let h = geo.size.height
                        Group {
                            CWCornerBracket().position(x: 28, y: 28)
                            CWCornerBracket().rotationEffect(.degrees(90)).position(x: w - 28, y: 28)
                            CWCornerBracket().rotationEffect(.degrees(270)).position(x: 28, y: h - 28)
                            CWCornerBracket().rotationEffect(.degrees(180)).position(x: w - 28, y: h - 28)
                        }
                        .foregroundColor(.bgPrimary)
                    }

                    VStack(spacing: 12) {
                        Image(systemName: "tshirt")
                            .font(.system(size: 52, weight: .light))
                            .foregroundColor(Color(white: 0.62))
                        Text("Posisikan pakaian di sini")
                            .font(.system(size: 14))
                            .foregroundColor(Color(white: 0.52))
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)

                // MARK: - Tips
                VStack(alignment: .leading, spacing: 10) {
                    Text("Tips foto yang baik:")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(.textPrimary)

                    CWTipRow(icon: "sun.max", text: "Pastikan pencahayaan cukup terang")
                    CWTipRow(icon: "rectangle.center.inset.filled", text: "Satu pakaian per foto")
                    CWTipRow(icon: "eye", text: "Tampilkan warna utama pakaian")
                }
                .padding(16)
                .background(Color.white.opacity(0.7))
                .cornerRadius(16)
                .padding(.horizontal, 20)
                .padding(.top, 16)

                Spacer()

                // MARK: - Capture Button
                Button {
                    let random = sampleColors.randomElement()!
                    capturedColor = random.0
                    capturedColorName = random.1
                    showClassifySheet = true
                } label: {
                    ZStack {
                        Circle()
                            .stroke(Color.bgPrimary.opacity(0.3), lineWidth: 4)
                            .frame(width: 86, height: 86)
                        Circle()
                            .fill(Color.bgPrimary)
                            .frame(width: 72, height: 72)
                        Image(systemName: "camera.fill")
                            .font(.system(size: 28))
                            .foregroundColor(.textButton)
                    }
                }
                .padding(.bottom, 40)
            }

            // MARK: - Toast
            if showSavedToast {
                VStack {
                    Spacer()
                    HStack(spacing: 10) {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(.white)
                        Text("\(capturedColorName) disimpan ke \(savedCategory)")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.white)
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 12)
                    .background(Color.bgPrimary)
                    .cornerRadius(30)
                    .padding(.bottom, 120)
                }
                .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .navigationBarHidden(true)
        .sheet(isPresented: $showClassifySheet) {
            CWClassifySheet(
                color: capturedColor,
                colorName: capturedColorName,
                onSave: { category in
                    savedCategory = category
                    showClassifySheet = false
                    withAnimation(.spring()) { showSavedToast = true }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                        withAnimation { showSavedToast = false }
                    }
                },
                onRetake: { showClassifySheet = false }
            )
            .presentationDetents([.height(320)])
            .presentationCornerRadius(28)
        }
    }
}

// MARK: - Classify Sheet
struct CWClassifySheet: View {
    let color: Color
    let colorName: String
    let onSave: (String) -> Void
    let onRetake: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            RoundedRectangle(cornerRadius: 3)
                .fill(Color(white: 0.8))
                .frame(width: 40, height: 5)
                .padding(.top, 12)

            Text("Warna Terdeteksi")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.textPrimary)
                .padding(.top, 20)

            HStack(spacing: 14) {
                RoundedRectangle(cornerRadius: 14)
                    .fill(color)
                    .frame(width: 56, height: 56)
                    .shadow(color: color.opacity(0.4), radius: 8, x: 0, y: 4)

                VStack(alignment: .leading, spacing: 4) {
                    Text(colorName)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.textPrimary)
                    Text("Simpan ke kategori mana?")
                        .font(.system(size: 13))
                        .foregroundColor(.textSecondary)
                }
            }
            .padding(.top, 16)

            HStack(spacing: 12) {
                CWCategoryButton(title: "Atasan", icon: "tshirt.fill") { onSave("Atasan") }
                CWCategoryButton(title: "Bawahan", icon: "figure.stand") { onSave("Bawahan") }
            }
            .padding(.horizontal, 24)
            .padding(.top, 20)

            Button { onRetake() } label: {
                Text("Foto Ulang")
                    .font(.system(size: 14))
                    .foregroundColor(.textSecondary)
            }
            .padding(.top, 14)
        }
        .frame(maxWidth: .infinity)
        .background(Color.bgScreen)
    }
}

struct CWCategoryButton: View {
    let title: String
    let icon: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.system(size: 22))
                    .foregroundColor(.textButton)
                Text(title)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.textButton)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(Color.bgPrimary)
            .cornerRadius(16)
        }
    }
}

struct CWCornerBracket: Shape {
    func path(in rect: CGRect) -> Path {
        let size: CGFloat = 24
        let thickness: CGFloat = 3
        var path = Path()
        path.move(to: CGPoint(x: 0, y: size))
        path.addLine(to: CGPoint(x: 0, y: thickness / 2))
        path.addLine(to: CGPoint(x: size, y: thickness / 2))
        return path
    }
}

struct CWTipRow: View {
    let icon: String
    let text: String
    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 13))
                .foregroundColor(.bgPrimary)
                .frame(width: 20)
            Text(text)
                .font(.system(size: 13))
                .foregroundColor(.textSecondary)
        }
    }
}

#Preview {
    CameraWardrobeView()
}
