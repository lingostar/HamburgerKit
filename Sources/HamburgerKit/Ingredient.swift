import Foundation

/// 햄버거 재료 한 층.
public struct Ingredient: Identifiable, Hashable, Codable, Sendable {
    /// 재료의 역할(층 종류).
    public enum Role: String, Codable, Sendable, CaseIterable {
        case bottomBun
        case patty
        case cheese
        case veggie
        case sauce
        case topBun
    }

    public var id: String { name }

    /// 화면에 보이는 이름 (예: "🥩 패티").
    public let name: String
    /// 공급처 (예: "밥스 버거스").
    public let supplier: String
    /// 가격(원).
    public let price: Int
    /// 열량(kcal).
    public let kcal: Int
    /// 역할(층 종류).
    public let role: Role

    public init(name: String, supplier: String, price: Int, kcal: Int, role: Role) {
        self.name = name
        self.supplier = supplier
        self.price = price
        self.kcal = kcal
        self.role = role
    }
}
