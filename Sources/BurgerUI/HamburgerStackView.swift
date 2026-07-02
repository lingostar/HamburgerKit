import SwiftUI
import HamburgerKit

/// 햄버거를 층으로 쌓아 보여주는 재사용 뷰.
///
/// `import BurgerUI` 만으로 앱에서 바로 쓸 수 있다.
/// 이렇게 UI 컴포넌트를 패키지로 배포하면 여러 앱이 같은 화면을 재사용할 수 있다.
public struct HamburgerStackView: View {
    private let hamburger: Hamburger

    public init(_ hamburger: Hamburger) {
        self.hamburger = hamburger
    }

    public var body: some View {
        VStack(spacing: 4) {
            // 데이터는 아래→위 순서이므로, 화면에는 위→아래로 보이도록 뒤집어 표시한다.
            ForEach(hamburger.ingredients.reversed()) { ingredient in
                IngredientRow(ingredient)
            }

            HStack {
                Text("합계")
                    .fontWeight(.semibold)
                Spacer()
                Text("\(hamburger.totalPrice)원 · \(hamburger.totalCalories)kcal")
                    .foregroundStyle(.secondary)
            }
            .padding(.top, 8)
        }
        .padding()
    }
}
