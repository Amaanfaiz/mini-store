# Mini E-Commerce App (Flutter + Bloc)
- A small Flutter/Dart project I built to demonstrate cross-platform mobile development.
- The app shows a complete flow from login to product browsing and cart management,
- and highlights how Flutter + Bloc architecture can deliver clean, scalable apps quickly

# What the App Does
- Login Flow → simple email/password form with validation and loading state.
- Product Grid → shows a list of items in a clean, responsive UI.
- Shopping Cart → add, remove, and clear items with auto-updating totals.
- Cross-Platform Ready → runs on Android, iOS (via simulator), and even web with one codebase.

# How I Built It
- Framework: Flutter 3.35 + Dart 3.x
- State Management: Bloc → keeps app logic predictable and easy to test.
- Architecture: Clean separation of UI, business logic, and data (see diagram below).
- Storage: SharedPreferences to simulate session persistence.



Flutter 3.35 + Bloc demo app:
- **AuthBloc**: login with loading/error + token persistence (SharedPreferences)
- **CartBloc**: add/remove/clear + total
- **Screens**: Login → Product List → Cart

## Run
```bash
flutter pub get
flutter run
```

## Notes
- Auth is mocked via `AuthRepository.login()`; replace with Node.js API later.
- On app start, `AuthBloc` checks for a saved token and routes accordingly.
- Logout clears token and returns to login.

## Structure
- `lib/bloc/auth/*` — Auth events/states/bloc
- `lib/bloc/cart/*` — Cart events/states/bloc
- `lib/repositories/*` — Auth + Product data
- `lib/screens/*` — Login, ProductList, Cart
- `lib/widgets/*` — UI components

## Screen shorts
![Login](screenshots/login.png)
![Products](screenshots/products.png)
![Cart](screenshots/cart.png)


