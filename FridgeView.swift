//
//  Untitled.swift
//  KitchenKeeper.2
//
//  Created by Macie Hocutt on 3/30/26.
//

import SwiftUI

struct FridgeView: View {
	var body: some View {
		NavigationStack {
			GeometryReader { geo in
				ZStack {
					Image("fridgeBackground")
						.resizable()
						//.scaledToFill()
						//.frame(width: geo.size.width, height: geo.size.height)
						//.clipped()
						.ignoresSafeArea()

					// Top Shelf
					NavigationLink(destination: FridgeSectionListView(sectionTitle: "Top Shelf")) {
						Color.clear // change to .clear later
					}
					.frame(width: 375, height: 175)
					.position(x: 200, y: 68)

					// Meat Shelf
					NavigationLink(destination: FridgeSectionListView(sectionTitle: "Meat Shelf")) {
						Color.clear // change to .clear later
					}
					.frame(width: 375, height: 135)
					.position(x: 200, y: 235)

					// Leftovers Shelf
					NavigationLink(destination: FridgeSectionListView(sectionTitle: "Leftovers")) {
						Color.clear // change to .clear later
					}
					.frame(width: 375, height: 100)
					.position(x: 200, y: 370)

					// Fruits Drawer
					NavigationLink(destination: FridgeSectionListView(sectionTitle: "Fruits")) {
						Color.clear // change to .clear later
					}
					.frame(width: 175, height: 150)
					.position(x: 300, y: 500)
					
					// Veggie Drawer
					NavigationLink(destination: FridgeSectionListView(sectionTitle: "Vegetables")) {
						Color.clear // change to .clear later
					}
					.frame(width: 175, height: 150)
					.position(x: 100, y: 500)

					// Frozen Items
					NavigationLink(destination: FridgeSectionListView(sectionTitle: "Frozen Items")) {
						Color.clear // change to .clear later
					}
					.frame(width: 375, height: 70)
					.position(x: 200, y: 630)
				}
			}
			//.navigationTitle("Fridge")
			//.navigationBarTitleDisplayMode(.inline)
		}
	}
}

#Preview {
	NavigationStack {
		FridgeView()
	}
}
