//
//  FridgeSectionListView.swift
//  KitchenKeeper.2
//
//  Created by Macie Hocutt on 3/30/26.
//

import SwiftUI

struct FridgeSectionListView: View {
	let sectionTitle: String

	var body: some View {
		List {
			Section(header: Text(sectionTitle)) {
				Text("Item 1")
				Text("Item 2")
				Text("Item 3")
			}

			Section(header: Text("Details")) {
				Text("Quantity: --")
				Text("Expiration Date: --")
				Text("Notes: --")
			}
		}
		.navigationTitle(sectionTitle)
		.navigationBarTitleDisplayMode(.inline)
	}
}

#Preview {
	NavigationStack {
		FridgeSectionListView(sectionTitle: "Top Shelf")
	}
}
