# Mini E-Commerce UI — Step 2 (Auth + Cart with Bloc)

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
