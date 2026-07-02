import SwiftUI
import HamburgerKit

/// 재료 한 층을 나타내는 행. (재료 이름 + 공급처)
public struct IngredientRow: View {
    private let ingredient: Ingredient

    public init(_ ingredient: Ingredient) {
        self.ingredient = ingredient
    }

    public var body: some View {
        HStack {
            Text(ingredient.name)
            Spacer()
            Text(ingredient.supplier)
                .foregroundStyle(.secondary)
        }
        .padding(8)
        .frame(maxWidth: .infinity)
        .background(Color.yellow.opacity(0.3), in: RoundedRectangle(cornerRadius: 8))
    }
}
