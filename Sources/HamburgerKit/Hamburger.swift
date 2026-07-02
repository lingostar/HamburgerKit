import Foundation

/// 검증을 통과한 햄버거.
///
/// 직접 생성할 수 없고 반드시 ``HamburgerBuilder`` 를 통해서만 만들 수 있다.
/// (init 이 internal 이라 잘못된 상태의 햄버거가 존재할 수 없다.)
public struct Hamburger: Hashable, Sendable {
    /// 아래에서 위로 쌓인 순서 그대로의 재료 목록.
    /// (배열이므로 순서가 항상 보장된다 — 여기엔 OrderedDictionary 가 필요 없다.)
    public let ingredients: [Ingredient]

    /// 빌더만 호출할 수 있는 internal 이니셜라이저.
    init(ingredients: [Ingredient]) {
        self.ingredients = ingredients
    }

    /// 재료 가격의 합계(원).
    public var totalPrice: Int {
        ingredients.reduce(0) { $0 + $1.price }
    }

    /// 재료 열량의 합계(kcal).
    public var totalCalories: Int {
        ingredients.reduce(0) { $0 + $1.kcal }
    }

    /// 사람이 읽기 좋은 레시피 문자열.
    public func recipe() -> String {
        let lines = ingredients.reversed().map {
            "· \($0.name) — \($0.supplier) (\($0.price)원, \($0.kcal)kcal)"
        }
        return (["🍔 레시피 (위 → 아래)"]
                + lines
                + ["────────────", "합계: \(totalPrice)원, \(totalCalories)kcal"])
            .joined(separator: "\n")
    }
}
