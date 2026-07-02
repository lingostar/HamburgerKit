# 🍔 HamburgerKit

[ThreePartiesHamburger](https://github.com/lingostar/ThreePartiesHamburger) 교육용 예제에서
**직접 만든 Swift Package를 SPM으로 import** 하는 법을 보여주기 위한 패키지입니다.

핵심은 "**import할 가치가 있는가**" — 앱에 그냥 짜 넣으면 그만인 걸 패키지로 빼면 억지입니다.
그래서 이 패키지는 앱이 스스로 하기 번거로운 것들을 제공합니다.

## 두 개의 Product

| Product | 역할 | 의존 |
|---|---|---|
| `HamburgerKit` | 순수 도메인 로직 (모델·검증·계산·리소스) | Foundation |
| `BurgerUI` | 재사용 SwiftUI 컴포넌트 | `HamburgerKit` |

앱은 **필요한 product만 골라** import 합니다. 로직만 필요하면 `HamburgerKit`,
화면까지 필요하면 `BurgerUI`.

## 무엇을 제공하나 (= import할 가치)

- **검증**: `HamburgerBuilder` 가 잘못된 햄버거(빵 누락, 패티 없음)를 `build()` 단계에서 막습니다.
  `Hamburger` 의 init은 internal이라 **검증을 통과한 값만 존재**할 수 있습니다.
- **계산**: `totalPrice`, `totalCalories` 등 여러 앱에서 중복될 로직을 한 곳에.
- **리소스**: 기본 재료 카탈로그(`ingredients.json`)를 `Bundle.module` 로 함께 배포.
- **재사용 UI**: `HamburgerStackView` 를 import 하나로 화면에 바로.

## 사용법

```swift
import HamburgerKit

var builder = HamburgerBuilder()
builder.add(.init(name: "🍞 아랫빵", supplier: "베를린 바게트", price: 500, kcal: 120, role: .bottomBun))
builder.add(.init(name: "🥩 패티", supplier: "밥스 버거스", price: 3000, kcal: 250, role: .patty))
builder.add(.init(name: "🍞 윗빵", supplier: "베를린 바게트", price: 500, kcal: 120, role: .topBun))

let burger = try builder.build()   // 빵/패티 빠지면 에러!
print(burger.totalPrice)           // 4000

// 기본 내장 메뉴(리소스)로 한 번에
let classic = try Menu.classicCheeseburger()
```

```swift
import SwiftUI
import BurgerUI

struct DemoView: View {
    let burger = try! Menu.classicCheeseburger()
    var body: some View {
        HamburgerStackView(burger)
    }
}
```

## 설치 (SPM)

```swift
.package(url: "https://github.com/lingostar/HamburgerKit.git", from: "1.0.0")
```

## 요구 사항

- iOS 17+ / macOS 14+
- Swift 5.9+
