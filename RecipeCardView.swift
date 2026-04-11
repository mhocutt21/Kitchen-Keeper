import SwiftUI

struct RecipeCardView: View {
	@State private var recipes: [RecipeCardData] = [
		RecipeCardData(
			title: "Breakfast Tacos",
			category: "Breakfast",
			ingredients: [
				"2 eggs",
				"1 tortilla",
				"1/4 cup shredded cheese",
				"Salsa"
			],
			instructions: [
				"Scramble the eggs in a skillet.",
				"Warm the tortilla.",
				"Add eggs and cheese to the tortilla.",
				"Top with salsa and serve."
			]
		),
		RecipeCardData(
			title: "Pasta Alfredo",
			category: "Dinner",
			ingredients: [
				"8 oz pasta",
				"1 cup Alfredo sauce",
				"Parmesan cheese",
				"Black pepper"
			],
			instructions: [
				"Boil pasta until tender.",
				"Warm Alfredo sauce in a pan.",
				"Mix pasta with sauce.",
				"Top with parmesan and pepper."
			]
		),
		RecipeCardData(
			title: "Fruit Yogurt Bowl",
			category: "Snack",
			ingredients: [
				"1 cup yogurt",
				"1/2 cup strawberries",
				"1/4 cup blueberries",
				"Granola"
			],
			instructions: [
				"Add yogurt to a bowl.",
				"Top with strawberries and blueberries.",
				"Sprinkle granola on top.",
				"Serve immediately."
			]
		)
	]

	@State private var currentIndex = 0
	@State private var isFlipped = false
	@State private var dragOffset: CGFloat = 0
	@State private var showingAddRecipe = false

	var body: some View {
		ZStack {
			GeometryReader { geo in
				Image("woodBackground")
					.resizable()
					.scaledToFill()
					//.frame(width: geo.size.width, height: geo.size.height)
					//.clipped()
					.ignoresSafeArea()
			}

			VStack(spacing: 18) {
				Text("Recipes")
					.font(.system(size: 30, weight: .bold, design: .serif))
					.foregroundStyle(Color(red: 0.35, green: 0.20, blue: 0.12))
					.padding(.top, 10)

				Text("\(currentIndex + 1) / \(recipes.count)")
					.font(.headline)
					.foregroundStyle(.brown)

				ZStack {
					if currentIndex + 1 < recipes.count {
						RecipeCardFace(
							recipe: recipes[currentIndex + 1],
							isFront: true
						)
						.scaleEffect(0.94)
						.offset(y: 18)
						.opacity(0.45)
					}

					FlipCard(
						recipe: recipes[currentIndex],
						isFlipped: isFlipped
					)
					.offset(y: dragOffset)
					.gesture(
						DragGesture()
							.onChanged { value in
								dragOffset = value.translation.height
							}
							.onEnded { value in
								handleSwipe(value: value.translation.height)
							}
					)
					.onTapGesture {
						withAnimation(.easeInOut(duration: 0.55)) {
							isFlipped.toggle()
						}
					}
				}

				Text("Tap to flip • Swipe up for next • Swipe down for previous")
					.font(.caption)
					.foregroundStyle(.brown.opacity(0.8))
					.multilineTextAlignment(.center)
					.padding(.horizontal)

				Button {
					showingAddRecipe = true
				} label: {
					HStack {
						Image(systemName: "plus.circle.fill")
						Text("Add Recipe")
							.fontWeight(.semibold)
					}
					.padding(.horizontal, 22)
					.padding(.vertical, 12)
					.background(Color(red: 0.73, green: 0.42, blue: 0.24))
					.foregroundStyle(.white)
					.clipShape(Capsule())
					.shadow(radius: 4, y: 3)
				}

				Spacer()
			}
			.padding()
		}
		.sheet(isPresented: $showingAddRecipe) {
			AddRecipeCardPlaceholderView()
		}
		//.navigationTitle("Recipes")
		//.navigationBarTitleDisplayMode(.inline)
	}

	private func handleSwipe(value: CGFloat) {
		let threshold: CGFloat = 100

		if value < -threshold {
			if currentIndex < recipes.count - 1 {
				withAnimation(.easeInOut(duration: 0.25)) {
					dragOffset = -700
				}

				DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
					currentIndex += 1
					isFlipped = false
					dragOffset = 700

					withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
						dragOffset = 0
					}
				}
			} else {
				withAnimation(.spring()) {
					dragOffset = 0
				}
			}
		} else if value > threshold {
			if currentIndex > 0 {
				withAnimation(.easeInOut(duration: 0.25)) {
					dragOffset = 700
				}

				DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
					currentIndex -= 1
					isFlipped = false
					dragOffset = -700

					withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
						dragOffset = 0
					}
				}
			} else {
				withAnimation(.spring()) {
					dragOffset = 0
				}
			}
		} else {
			withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
				dragOffset = 0
			}
		}
	}
}

struct FlipCard: View {
	let recipe: RecipeCardData
	let isFlipped: Bool

	var body: some View {
		ZStack {
			RecipeCardFace(recipe: recipe, isFront: true)
				.opacity(isFlipped ? 0 : 1)

			RecipeCardFace(recipe: recipe, isFront: false)
				.rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0))
				.opacity(isFlipped ? 1 : 0)
		}
		.rotation3DEffect(
			.degrees(isFlipped ? 180 : 0),
			axis: (x: 0, y: 1, z: 0)
		)
		.animation(.easeInOut(duration: 0.55), value: isFlipped)
	}
}

struct RecipeCardFace: View {
	let recipe: RecipeCardData
	let isFront: Bool

	var body: some View {
		RoundedRectangle(cornerRadius: 28)
			.fill(Color(red: 0.99, green: 0.96, blue: 0.89))
			.overlay(
				VStack(alignment: .leading, spacing: 14) {
					if isFront {
						Text(recipe.title)
							.font(.system(size: 28, weight: .bold, design: .serif))
							.foregroundStyle(Color(red: 0.35, green: 0.20, blue: 0.12))

						Text(recipe.category)
							.font(.headline)
							.foregroundStyle(.brown)

						Divider()

						Text("Ingredients")
							.font(.title3.bold())
							.foregroundStyle(.brown)

						ScrollView {
							VStack(alignment: .leading, spacing: 10) {
								ForEach(recipe.ingredients, id: \.self) { ingredient in
									Text("• \(ingredient)")
										.font(.body)
										.foregroundStyle(.black.opacity(0.82))
										.frame(maxWidth: .infinity, alignment: .leading)
								}
							}
							.frame(maxWidth: .infinity, alignment: .leading)
						}

						Spacer()

						Text("Tap to flip")
							.font(.caption.bold())
							.foregroundStyle(.brown.opacity(0.75))
					} else {
						Text("Instructions")
							.font(.system(size: 26, weight: .bold, design: .serif))
							.foregroundStyle(Color(red: 0.35, green: 0.20, blue: 0.12))

						Text(recipe.title)
							.font(.headline)
							.foregroundStyle(.brown)

						Divider()

						ScrollView {
							VStack(alignment: .leading, spacing: 14) {
								ForEach(Array(recipe.instructions.enumerated()), id: \.offset) { index, step in
									HStack(alignment: .top, spacing: 10) {
										Text("\(index + 1).")
											.font(.headline)
											.foregroundStyle(.brown)

										Text(step)
											.font(.body)
											.foregroundStyle(.black.opacity(0.82))
									}
								}
							}
							.frame(maxWidth: .infinity, alignment: .leading)
						}

						Spacer()

						Text("Swipe up/down for recipes")
							.font(.caption.bold())
							.foregroundStyle(.brown.opacity(0.75))
					}
				}
				.padding(24)
			)
			.overlay(
				RoundedRectangle(cornerRadius: 28)
					.stroke(Color(red: 0.55, green: 0.31, blue: 0.18), lineWidth: 4)
			)
			.frame(width: 320, height: 500)
			.shadow(color: .black.opacity(0.15), radius: 10, y: 8)
	}
}

struct AddRecipeCardPlaceholderView: View {
	@Environment(\.dismiss) private var dismiss

	var body: some View {
		NavigationStack {
			VStack(spacing: 20) {
				Image(systemName: "square.and.pencil")
					.font(.system(size: 50))
					.foregroundStyle(.brown)

				Text("Add Recipe Screen")
					.font(.title.bold())

				Text("This is a placeholder for now.")
					.multilineTextAlignment(.center)
					.foregroundStyle(.secondary)
					.padding(.horizontal)
			}
			.padding()
			.navigationTitle("Add Recipe")
			.navigationBarTitleDisplayMode(.inline)
			.toolbar {
				ToolbarItem(placement: .topBarTrailing) {
					Button("Done") {
						dismiss()
					}
				}
			}
		}
	}
}

struct RecipeCardData: Identifiable {
	let id = UUID()
	let title: String
	let category: String
	let ingredients: [String]
	let instructions: [String]
}

#Preview {
	NavigationStack {
		RecipeCardView()
	}
}
