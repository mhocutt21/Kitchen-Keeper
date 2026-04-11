//
//  ContentView.swift
//  KitchenKeeper
//
//  Created by Macie Hocutt on 3/25/26.
//

import SwiftUI

struct ContentView: View {
	var body: some View {
		NavigationStack {
			GeometryReader { geo in
				ZStack {
					Image("kitchenBackground")
						.resizable()
						//.scaledToFit()
						//.frame(width: geo.size.width, height: geo.size.height)
						//.clipped()
						.ignoresSafeArea()

					VStack {
						Spacer()

						HStack {
							// Fridge Button
							NavigationLink(destination: FridgeView()) {
								Color.clear
							}
							.frame(width: 110, height: 240)
							.position(x: 15, y: 520)

							Spacer()

							// Pantry Button
							NavigationLink(destination: PantryView()) {
								Color.clear
							}
							.frame(width: 85, height: 225)
							.position(x:155, y:520)
						}
						.padding(.horizontal, 40)

						Spacer()

						// Recipe Book Button
						NavigationLink(destination: RecipeCardView()) {
							Color.clear
						}
						.frame(width: 45, height: 40)
						.position(x: 160, y: 115)

						Spacer()
					}
				}
			}
		}
	}
}

//struct FridgeView: View {
	//var body: some View {
		//Text("Fridge View")
			//.font(.largeTitle)
	//}
//}

//struct PantryView: View {
	//var body: some View {
		//Text("Pantry View")
			//.font(.largeTitle)
	//}
//}

//struct RecipeView: View {
	//var body: some View {
		//Text("Recipe View")
			//.font(.largeTitle)
	//}
//}

#Preview {
	ContentView()
}
