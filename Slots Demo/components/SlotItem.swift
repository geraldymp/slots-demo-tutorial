//
//  SlotItem.swift
//  Slots Demo
//
//  Created by Geraldy on 05/08/25.
//
import SwiftUI

struct SlotItem: View {
    @Binding var imageName: String
    @Binding var bgColor: Color
    
    var body: some View {
        Image(imageName)
            .resizable()
            .aspectRatio(1, contentMode: .fit)
            .background(bgColor.opacity(0.6))
            .clipShape(RoundedRectangle(cornerRadius: 20))
    }
}
