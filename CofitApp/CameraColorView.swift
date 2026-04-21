//
//  CameraColorView.swift
//  CofitApp
//
//  Created by Muhammad Muttakin on 21/04/26.
//

//
//  CameraColorView.swift
//  Cofit
//

import SwiftUI

struct CameraColorView: View {
    @Environment(\.dismiss) private var dismiss

    /// "Atasan" or "Bawahan" — passed from SelectPartView
    let selectedPart: String

    @State private var showResult: Bool = false
    @State private var detectedColor: Color = .clear
    @State private var detectedColorName: String = ""
    @State private var isAnalyzing: Bool = false

    let sampleColors: [(Color, String)] = [
        (Color(red: 0.18, green: 0.31, blue: 0.45), "Navy"),
        (Color(red: 0.56, green: 0.42, blue: 0.31), "Camel"),
        (Color(red: 0.23, green: 0.37, blue: 0.28), "Forest"),
        (Color(red: 0.72, green: 0.62, blue: 0.53), "Khaki"),
        (Color(red: 0.91, green: 0.74, blue: 0.72), "Blush"),
        (Color(red: 0.52, green: 0.15, blue: 0.20), "Burgundy"),
    ]

    var oppositeLabel: String {
        selectedPart == "Atasan" ? "bawahan" : "atasan"
    }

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

                    VStack(spacing: 2) {
                        Text("Foto \(selectedPart)")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.textPrimary)
                        Text("Cari pasangan \(oppositeLabel)")
                            .font(.system(size: 12))
                            .foregroundColor(.textSecondary)
                    }

                    Spacer()

                    Color.clear.frame(width: 40, height: 40)
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)

                // MARK: - Part Badge
                HStack(spacing: 8) {
                    Image(systemName: selectedPart == "Atasan" ? "tshirt.fill" : "figure.stand")
                        .font(.system(size: 13))
                        .foregroundColor(.textButton)
                    Text(selectedPart)
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(.textButton)
                    Text("→")
                        .foregroundColor(.textButton.opacity(0.7))
                    Text("Mencarikan \(oppositeLabel) yang cocok")
                        .font(.system(size: 13))
                        .foregroundColor(.textButton.opacity(0.85))
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(Color.bgPrimary)
                .cornerRadius(20)
                .padding(.top, 14)

                // MARK: - Camera Viewfinder
                ZStack {
                    RoundedRectangle(cornerRadius: 24)
                        .fill(Color(white: 0.88))
                        .frame(height: 340)

                    // Scanning overlay when analyzing
                    if isAnalyzing {
                        RoundedRectangle(cornerRadius: 24)
                            .fill(Color.bgPrimary.opacity(0.08))
                            .frame(height: 340)
                    }

                    // Corner brackets
                    GeometryReader { geo in
                        let w = geo.size.width
                        let h = geo.size.height
                        Group {
                            CCCornerBracket().position(x: 28, y: 28)
                            CCCornerBracket().rotationEffect(.degrees(90)).position(x: w - 28, y: 28)
                            CCCornerBracket().rotationEffect(.degrees(270)).position(x: 28, y: h - 28)
                            CCCornerBracket().rotationEffect(.degrees(180)).position(x: w - 28, y: h - 28)
                        }
                        .foregroundColor(.bgPrimary)
                    }

                    // Center crosshair / target
                    ZStack {
                        Circle()
                            .stroke(Color.bgPrimary.opacity(0.4), lineWidth: 1.5)
                            .frame(width: 64, height: 64)
                        Circle()
                            .stroke(Color.bgPrimary, lineWidth: 2)
                            .frame(width: 12, height: 12)

                        if isAnalyzing {
                            Circle()
                                .stroke(Color.bgPrimary.opacity(0.6), lineWidth: 2)
                                .frame(width: 80, height: 80)
                                .scaleEffect(isAnalyzing ? 1.15 : 1.0)
                                .animation(.easeInOut(duration: 0.8).repeatForever(autoreverses: true), value: isAnalyzing)
                        }
                    }

                    if !isAnalyzing {
                        VStack(spacing: 0) {
                            Spacer()
                            Text("Arahkan ke warna utama pakaian")
                                .font(.system(size: 13))
                                .foregroundColor(Color(white: 0.48))
                                .padding(.bottom, 16)
                        }
                    } else {
                        VStack(spacing: 0) {
                            Spacer()
                            Text("Menganalisis warna...")
                                .font(.system(size: 13, weight: .medium))
                                .foregroundColor(.bgPrimary)
                                .padding(.bottom, 16)
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)

                // MARK: - Color Tip
                HStack(spacing: 10) {
                    Image(systemName: "lightbulb.fill")
                        .font(.system(size: 13))
                        .foregroundColor(.bgPrimary)
                    Text("Pastikan warna pakaian terlihat jelas, hindari bayangan")
                        .font(.system(size: 13))
                        .foregroundColor(.textSecondary)
                }
                .padding(14)
                .background(Color.bgSecondary.opacity(0.5))
                .cornerRadius(12)
                .padding(.horizontal, 20)
                .padding(.top, 16)

                Spacer()

                // MARK: - Capture Button
                Button {
                    guard !isAnalyzing else { return }
                    let random = sampleColors.randomElement()!
                    isAnalyzing = true
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                        detectedColor = random.0
                        detectedColorName = random.1
                        isAnalyzing = false
                        showResult = true
                    }
                } label: {
                    ZStack {
                        Circle()
                            .stroke(Color.bgPrimary.opacity(isAnalyzing ? 0.15 : 0.3), lineWidth: 4)
                            .frame(width: 86, height: 86)
                        Circle()
                            .fill(isAnalyzing ? Color.bgPrimary.opacity(0.5) : Color.bgPrimary)
                            .frame(width: 72, height: 72)
                        Image(systemName: isAnalyzing ? "rays" : "camera.fill")
                            .font(.system(size: 28))
                            .foregroundColor(.textButton)
                    }
                }
                .padding(.bottom, 40)
            }
        }
        .navigationBarHidden(true)
        .navigationDestination(isPresented: $showResult) {
            ResultView(
                scannedColor: detectedColor,
                scannedColorName: detectedColorName,
                scannedPart: selectedPart
            )
        }
    }
}

// MARK: - Corner Bracket Shape
struct CCCornerBracket: Shape {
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

#Preview {
    NavigationStack {
        CameraColorView(selectedPart: "Atasan")
    }
}
