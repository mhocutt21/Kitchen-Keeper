//
//  PantryView.swift
//  KitchenKeeper.2
//
//  Created by Macie Hocutt on 3/30/26.
//

import SwiftUI

struct PantryView: View {
	var body: some View {
		GeometryReader { geo in
			ZStack {
				Image("pantryBackground")
					.resizable()
					//.scaledToFill()
					//.frame(width: geo.size.width, height: geo.size.height)
					//.clipped()
					.ignoresSafeArea()

				// Can Goods
				NavigationLink(destination: PantrySectionListView(sectionTitle: "Can Goods")) {
					Color.clear // change to .clear later
				}
				.frame(width: 375, height: 105)
				.position(x: 200, y: 125)

				// Spices
				NavigationLink(destination: PantrySectionListView(sectionTitle: "Spices")) {
					Color.clear // change to .clear later
				}
				.frame(width: 375, height: 120)
				.position(x: 200, y: 255)

				// Dry Goods
				NavigationLink(destination: PantrySectionListView(sectionTitle: "Dry Goods")) {
					Color.clear // change to .clear later
				}
				.frame(width: 375, height: 145)
				.position(x: 200, y: 389)

				// Bottom Shelf
				NavigationLink(destination: PantrySectionListView(sectionTitle: "Dry Goods")) {
					Color.clear // change to .clear later
				}
				.frame(width: 375, height: 155)
				.position(x: 200, y: 548)
			}
		}
		//.navigationTitle("Pantry")
		//.navigationBarTitleDisplayMode(.inline)
	}
}

#Preview {
	NavigationStack {
		PantryView()
	}
}
