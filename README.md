# Bloom Boutique ✨ — UI/UX Design Pipeline & Dev Handover Master Guide

## 1. Executive Summary & Core Pipeline

`User Requirements → User Flow → Lo-Fi Wireframe → Hi-Fi Design System → Dev Handover`

1. **User Requirements:** Defining target users, pain points, core business features, aesthetic goals (Feminine Rose-Pink & Soft-Lavender boutique identity), and technical constraints (Flutter Clean Architecture + BLoC + Dio).
2. **User Flow Diagramming:** Mapping logical navigation paths, user decision points, category/search filtering, and screen transitions before visual design.
3. **Low-Fidelity (Lo-Fi) Wireframing:** Drafting grayscale structural layouts (Greeting AppBar, Pill Search Bar, Promo Banner, Horizontal Category Chips, 2-Column Grid, Quick-View Bottom Sheet) to validate information architecture without visual distractions.
4. **High-Fidelity (Hi-Fi) Design:** Building production-ready interfaces in Figma utilizing Auto-Layout, two-tier design tokens, responsive constraints, glassmorphism (`BackdropFilter`), and interactive state variants.
5. **Dev Handover & Documentation:** Translating visual designs into actionable specifications, design tokens (`app_colors.dart`, `app_theme.dart`), BLoC state matrices, and asset pipelines for software engineers.

---

## 2. SDLC & Sequence Diagram Alignment

When translating **User Requirements** to **UI State Flows**, UI/UX designers and Flutter engineers align screen states directly with technical sequence diagrams:

```text
[User Action] ──► (Frontend UI / HomeScreen) ──► [ProductEvent] ──► (ProductBloc) ──► [ProductRepository / DioClient]
                                                                                                    │
[Render State] ◄── (BlocBuilder UI Update) ◄──── [ProductState] ◄── (ProductModel) ◄── [JSON API Response]
```

### Mapping Matrix: API / BLoC Sequence vs UI States

- **Request Trigger:** `LoadProductsEvent`, `SelectCategoryEvent`, `SearchProductsEvent`, `onTap` (Category Chips, Pill Search Input, Retry Button, Pull-to-Refresh).
- **In-Flight State:** `ProductLoading` (`isLoading: true`) — 2-Column Pulsing Blush-Pink Shimmer Skeleton Cards.
- **Success State:** `ProductLoaded` (`HTTP 200 OK`) — 2-Column `GridView.builder` with `ProductCard`, Live Cart Badge, Floating Toast.
- **Empty Edge Case:** `ProductEmpty` (`products.isEmpty`) — Aesthetic Empty State Card with `"Show All Darlings ✨"` Reset Filter CTA.
- **Failure / Edge Case:** `ProductError` (`DioException` / `4xx` / `5xx`) — Friendly Error Card with Failure Message and Rose Pink `"Retry ✨"` Button.

---

## 3. User Flow Standard Specifications

User flow diagrams structure the software architecture prior to layout sketching.

### Standard Flowchart Symbols & Syntax

- **Oval / Rounded Pill (`Start / End`):** Indicates application entry point (e.g., `Launch App`) or terminal state (e.g., `Order Completed`).
- **Rectangle (`Screen / Page`):** Represents a specific UI view (e.g., `Home Screen`, `Quick-View Bottom Sheet`).
- **Diamond (`Decision Point`):** Evaluates logical branching or state checks (e.g., `API Response OK?` → `Yes / No`).
- **Parallelogram (`Data Input / Output`):** Highlights user input fields or data payloads (e.g., `Search Query Input`, `Category Selection`).
- **Arrow (`User Action / Direction`):** Denotes user interactions, gestures, or automatic screen transitions.

### E-Commerce & Aesthetic Boutique Flow Architecture

```text
( Launch App )
      │
      ▼
[ Inject DioClient & Repository -> ProductBloc..add(LoadProductsEvent) ]
      │
      ▼
◇ API Response Success? ◇
  /                   \
(No)                 (Yes)
 ▼                     ▼
[ Error State ]   [ Home Screen ] ──► [ Search / Category Chips ]
(Tap Retry CTA)        │                        │
                       ▼                        ▼
              [ 2-Column Product Grid ] ◄───────┘
                       │
      ┌────────────────┼────────────────┐
      ▼                ▼                ▼
(Tap Card)      (Tap Heart Icon)   (Tap "+" CTA)
      │                │                │
      ▼                ▼                ▼
[ Quick-View ]  [ ToggleFavorite ] [ AddToCartEvent ]
[Bottom Sheet]  [  Frosted Pill  ] [ Update Cart Badge ]
```

---

## 4. Design System Architecture & Variables

To maintain a developer-friendly Figma-to-Flutter structure, design variables follow a **Two-Tier Token System** mapping directly to CSS Custom Properties and Flutter's `AppColors` & `AppTheme`.

`[ Primitive Value ] → [ Semantic Design Token ] → [ UI Component Usage ]`

### Variable Naming Standards

#### 1. Color Tokens (`lib/constants/app_colors.dart`)

- **Primitives (Base Scale):** `rose/500` (`#EC4899`), `rose/200` (`#FBCFE8`), `rose/50` (`#FFF8FA`), `purple/500` (`#A855F7`), `plum/950` (`#1E1B4B`), `neutral/0` (`#FFFFFF`)
- **Semantic Tokens:**
  - `color/brand/primary` → Aliased to `rose/500` (`#EC4899` — `AppColors.primaryRose`)
  - `color/brand/secondary` → Aliased to `purple/500` (`#A855F7` — `AppColors.secondaryLavender`)
  - `color/bg/canvas` → Aliased to `rose/50` (`#FFF8FA` — `AppColors.backgroundBlush`)
  - `color/bg/surface` → Aliased to `neutral/0` (`#FFFFFF` — `AppColors.cardSurface`)
  - `color/border/subtle` → Aliased to `rose/200` (`#FBCFE8` — `AppColors.cardBorder`)
  - `color/text/primary` → Aliased to `plum/950` (`#1E1B4B` — `AppColors.textPrimary`)
  - `color/shadow/diffused` → Aliased to `rgba(236, 72, 153, 0.10)` (`Color(0x1AEC4899)`)

#### 2. Spacing & Radius Tokens (8-Point System + Aesthetic Curves)

| Token Name | Value (px) | Rem Equivalent | CSS Output Mapping | Flutter Token Mapping |
| :--- | :--- | :--- | :--- | :--- |
| `spacing/xs` | `4px` | `0.25rem` | `var(--spacing-xs)` | `SizedBox(height: 4)` |
| `spacing/sm` | `8px` | `0.5rem` | `var(--spacing-sm)` | `SizedBox(height: 8)` |
| `spacing/md` | `16px` | `1.0rem` | `var(--spacing-md)` | `SizedBox(height: 16)` |
| `spacing/screen` | `20px` | `1.25rem` | `var(--spacing-screen)` | `AppColors.screenPadding` (`20.0`) |
| `spacing/lg` | `24px` | `1.5rem` | `var(--spacing-lg)` | `SizedBox(height: 24)` |
| `radius/card` | `20px` | `1.25rem` | `var(--radius-card)` | `AppColors.cardRadius` (`20.0`) |
| `radius/banner` | `22px` | `1.375rem` | `var(--radius-banner)` | `AppColors.bannerRadius` (`22.0`) |
| `radius/search` | `30px` | `1.875rem` | `var(--radius-search)` | `AppColors.searchBarRadius` (`30.0`) |
| `radius/sheet` | `32px` | `2.0rem` | `var(--radius-sheet)` | `AppColors.bottomSheetRadius` (`32.0`) |

---

## 5. Figma Auto-Layout to Flexbox & Flutter Mapping

| Figma Auto-Layout Setting | CSS Flexbox / Grid Equivalent | Flutter Widget Equivalent |
| :--- | :--- | :--- |
| **Vertical Direction** | `flex-direction: column` | `Column()` |
| **Horizontal Direction** | `flex-direction: row` | `Row()` |
| **Hug Contents** | `width: fit-content` | `MainAxisSize.min` |
| **Fill Container** | `width: 100% / flex: 1` | `Expanded()` / `Flexible()` |
| **Gap** | `gap: var(--spacing-md)` | `SizedBox(width/height)` |
| **2-Column Grid** | `grid-template-columns: repeat(2, 1fr)` | `GridView.builder(crossAxisCount: 2)` |
| **Frosted Blur** | `backdrop-filter: blur(10px)` | `ClipOval` + `BackdropFilter(ImageFilter.blur)` |

---

## 6. Developer Handover Protocol & Specs

- [x] **Variables & Tokens:** All colors, gaps, padding, and font styles are bound to global variables in `AppColors` and `AppTheme`.
- [x] **Auto-Layout Verification:** No fixed-frame overflow dimensions exist on text wrappers or responsive product cards.
- [x] **Component Variants:** UI elements contain state variants (`Default`, `Selected`, `Favorited`, `Loading`, `Error`).
- [x] **Asset & Network Handling:** Product images include network loading indicators and graceful fallback illustrations.
- [x] **Edge Cases Covered:** Screen layouts for `ProductEmpty`, `ProductError` (with Retry button), and `ProductLoading` (Shimmer Skeleton) are explicitly implemented.
- [x] **Clean Architecture Annotations:** `main.dart` injects `DioClient` and `ProductRepository` into `BlocProvider` with initial `..add(const LoadProductsEvent())`.
