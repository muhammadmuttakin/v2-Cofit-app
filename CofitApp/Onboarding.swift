
//  OnboardingView.swift
//  Cofit
//
//  Created by Muhammad Muttakin on 12/04/26.
//

import SwiftUI

struct OnboardingView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Color.bgScreen
                    .ignoresSafeArea()

                VStack {
                    UserNameField()
                    ButtonNext(
                        title: "Lanjut",
                        destination: CameraWardrobeView()
                    )
                }
            }
        }
    }
}

struct UserNameField: View {
    @State var fullName: String = ""

    var body: some View {
        VStack {
            VStack {
                Image("logo")
                    .resizable()
                    .frame(width: 150, height: 150)
            }
            VStack {
                Text("Halo!")
                    .font(Font.largeTitle.bold())
                    .foregroundStyle(Color.textPrimary)
                Text("Siapa yang akan memakai Cofit?")
                    .foregroundStyle(Color.textSecondary)
            }
            .padding()

            ZStack {
                TextField("Masukkan nama kamu", text: $fullName)
                    .padding(.leading, 10)
                    .frame(width: 320, height: 40)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.gray, lineWidth: 2)
                    )
            }
            .padding([.leading, .trailing], 40)
        }
    }
}

struct ButtonNext<Destination: View>: View {
    let title: String
    let destination: Destination

    var body: some View {
        VStack {
            NavigationLink {
                destination
            } label: {
                Text(title)
                    .foregroundStyle(Color.textButton)
                    .padding(10)
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(.bgPrimary)
            .padding(.top, 50)
        }
    }
}

#Preview {
    OnboardingView()
}
