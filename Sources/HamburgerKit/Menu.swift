import Foundation

/// 패키지에 **기본 내장된** 재료 카탈로그.
///
/// 재료 데이터는 패키지 리소스(`ingredients.json`)에 들어 있고,
/// `Bundle.module` 을 통해 읽어온다. → 패키지가 코드뿐 아니라 **리소스**도 함께 배포하는 예.
public enum Menu {
    /// 번들에 포함된 기본 재료 목록(아래→위 순서)을 읽어온다.
    public static func standard() -> [Ingredient] {
        guard let url = Bundle.module.url(forResource: "ingredients", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let items = try? JSONDecoder().decode([Ingredient].self, from: data)
        else {
            return []
        }
        return items
    }

    /// 기본 재료로 조립한 클래식 치즈버거.
    public static func classicCheeseburger() throws -> Hamburger {
        var builder = HamburgerBuilder()
        for ingredient in standard() {
            builder.add(ingredient)
        }
        return try builder.build()
    }
}
