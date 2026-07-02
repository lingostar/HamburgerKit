import Foundation

/// 재료를 모아 **검증된** ``Hamburger`` 를 만든다.
///
/// 잘못된 구성(빵 누락, 패티 없음 등)은 ``build()`` 에서 막는다.
/// 이 검증 로직이야말로 이 패키지를 import 할 가치 — 앱마다 다시 구현할 필요가 없다.
public struct HamburgerBuilder {
    private var ingredients: [Ingredient] = []

    public init() {}

    /// 재료를 **아래에서 위로** 추가한다. (add 순서 = 쌓는 순서)
    public mutating func add(_ ingredient: Ingredient) {
        ingredients.append(ingredient)
    }

    /// 규칙을 검사하고 햄버거를 완성한다.
    ///
    /// 규칙:
    /// - 비어 있으면 안 된다.
    /// - 맨 아래는 ``Ingredient/Role/bottomBun`` 이어야 한다.
    /// - 맨 위는 ``Ingredient/Role/topBun`` 이어야 한다.
    /// - 패티가 최소 하나 있어야 한다.
    ///
    /// - Throws: 규칙 위반 시 ``HamburgerError``.
    public func build() throws -> Hamburger {
        guard !ingredients.isEmpty else {
            throw HamburgerError.empty
        }
        guard ingredients.first?.role == .bottomBun else {
            throw HamburgerError.missingBottomBun
        }
        guard ingredients.last?.role == .topBun else {
            throw HamburgerError.missingTopBun
        }
        guard ingredients.contains(where: { $0.role == .patty }) else {
            throw HamburgerError.noPatty
        }
        return Hamburger(ingredients: ingredients)
    }
}

/// 햄버거 조립 중 발생할 수 있는 규칙 위반.
public enum HamburgerError: Error, Equatable {
    case empty
    case missingBottomBun
    case missingTopBun
    case noPatty
}

extension HamburgerError: LocalizedError {
    public var errorDescription: String? {
        switch self {
        case .empty: return "재료가 하나도 없습니다."
        case .missingBottomBun: return "맨 아래에 빵(bottomBun)이 없습니다."
        case .missingTopBun: return "맨 위에 빵(topBun)이 없습니다."
        case .noPatty: return "패티가 없습니다."
        }
    }
}
