# GetX Auth Series – Deep Dive Reference

A Flutter reference project that demonstrates **GetX** state management and dependency injection with a real auth flow (login/signup). Use it to learn and compare **reactive (.obs)** vs **update()** patterns, and all common ways to connect the UI: **Get.put**, **Get.find**, **GetView**, **GetBuilder**, **Obx**.

---

## Run the app

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # Freezed/JSON
flutter run
```

Open the **demo menu** (first screen), then try each **Login** and **Sign up** option to see the same UI driven by different GetX patterns.

---

## Folder structure

```
lib/
├── main.dart
├── app/
│   ├── bindings/
│   │   ├── initial_binding.dart      # AuthService (global)
│   │   ├── login_obs_binding.dart    # LoginObsController
│   │   ├── login_update_binding.dart # LoginUpdateController
│   │   ├── signup_obs_binding.dart   # SignupObsController
│   │   └── signup_update_binding.dart# SignupUpdateController
│   └── routes/
│       ├── app_routes.dart
│       └── app_pages.dart
├── core/
│   ├── constants/
│   │   ├── api_constants.dart
│   │   └── storage_constants.dart
│   └── network/
│       └── api_client.dart
├── data/
│   ├── models/           # Freezed + json_serializable
│   │   ├── user.dart
│   │   ├── auth_response.dart
│   │   ├── login_request.dart
│   │   └── signup_request.dart
│   └── services/
│       ├── auth_service.dart
│       └── storage_service.dart
└── modules/auth/
    ├── controllers/
    │   ├── obs/                        # Reactive (.obs)
    │   │   ├── login_obs_controller.dart
    │   │   └── signup_obs_controller.dart
    │   ├── update/                     # update()
    │   │   ├── login_update_controller.dart
    │   │   └── signup_update_controller.dart
    │   ├── login_controller_interface.dart
    │   └── signup_controller_interface.dart
    ├── views/
    │   ├── demo_menu_page.dart
    │   ├── home_page.dart
    │   ├── login_put_page.dart
    │   ├── login_getview_page.dart
    │   ├── login_getfind_page.dart
    │   ├── login_getbuilder_page.dart
    │   ├── signup_put_page.dart
    │   ├── signup_getview_page.dart
    │   ├── signup_getfind_page.dart
    │   └── signup_getbuilder_page.dart
    └── widgets/
        ├── auth_text_field.dart
        ├── primary_button.dart
        ├── login_form.dart
        └── signup_form.dart
```

---

## GetX concepts in this project

### 1. Reactive state: `.obs` (obs folder)

- **Files:** `controllers/obs/login_obs_controller.dart`, `controllers/obs/signup_obs_controller.dart`
- State is stored in **reactive variables**: `RxBool`, `RxString`, etc. (e.g. `final RxBool _isLoading = false.obs;`).
- When you change `.value`, every **Obx** that read that variable rebuilds.
- Use with **Obx(() => ...)** in the UI. No need to call `update()`.

### 2. Simple state: `update()` (update folder)

- **Files:** `controllers/update/login_update_controller.dart`, `controllers/update/signup_update_controller.dart`
- State is plain fields (e.g. `bool _isLoading`, `String _errorMessage`).
- After changing state, you call **update()**. Every **GetBuilder** for that controller rebuilds.
- Use with **GetBuilder<Controller>(builder: (c) => ...)** in the UI.

### 3. Dependency injection

| Method | Role | Where used here |
|--------|------|------------------|
| **Get.put(Controller())** | Register a controller (or service). Optional `permanent: true`. | Bindings; also in `LoginPutPage` / `SignupPutPage` inside `initState`. |
| **Get.find<Controller>()** | Get a previously registered controller. Throws if not found. | Any page or widget that needs the controller. |
| **Get.isRegistered<Controller>()** | Check if a controller is registered. | Before `Get.put` in Put pages so we don’t register twice. |

### 4. Connecting UI to controllers

| Pattern | Meaning | Example in this app |
|--------|---------|----------------------|
| **GetView\<Controller>** | StatelessWidget that has a `controller` getter = `Get.find<Controller>()`. | `LoginGetViewPage`, `SignupGetViewPage`. |
| **Get.find\<Controller>()** | Manually get the controller where you need it. | `LoginGetFindPage`, `SignupGetFindPage`; also inside forms. |
| **Get.put(Controller())** | Register controller (e.g. in initState or in a Binding). | `LoginPutPage` / `SignupPutPage`; all bindings. |
| **GetBuilder\<Controller>(builder: ...)** | Rebuilds when that controller calls **update()**. | `LoginGetBuilderPage`, `SignupGetBuilderPage`; inside signup form. |
| **Obx(() => widget)** | Rebuilds when any **.obs** read inside the callback changes. | Login/Signup forms when using obs controllers. |

### 5. Bindings

- **InitialBinding** (in `main.dart`): runs once at app start; puts **AuthService** (permanent).
- **LoginObsBinding** / **LoginUpdateBinding**: put **LoginObsController** or **LoginUpdateController** for the corresponding route.
- **SignupObsBinding** / **SignupUpdateBinding**: same for signup.
- Bindings run when you navigate to a route that has a `binding:`; they typically call **Get.put(Controller())** so the page can **Get.find** or use **GetView**.

### 6. Routes and which controller they use

| Route | Controller | Binding | UI pattern |
|-------|------------|---------|------------|
| `/login-put` | LoginObsController | none (page puts in initState) | Get.put + Obx |
| `/login-getview` | LoginObsController | LoginObsBinding | GetView + Obx |
| `/login-getfind` | LoginObsController | LoginObsBinding | Get.find + Obx |
| `/login-getbuilder` | LoginUpdateController | LoginUpdateBinding | GetBuilder |
| `/signup-put` | SignupObsController | none | Get.put + Obx |
| `/signup-getview` | SignupObsController | SignupObsBinding | GetView + Obx |
| `/signup-getfind` | SignupObsController | SignupObsBinding | Get.find + Obx |
| `/signup-getbuilder` | SignupUpdateController | SignupUpdateBinding | GetBuilder |

---

## API

- **Base URL:** `https://node-api-mqlo.onrender.com`
- **POST /api/auth/login** – body: `{ "email", "password" }`
- **POST /api/auth/signup** – body: `{ "email", "password", "name", "age", "location" }`

Responses include `user`, `token`, `expiresIn`. The app stores the token with **flutter_secure_storage** and keeps the current user in **AuthService** (no separate AuthController).

---

## Main dependencies

- **get** – state management, routing, dependency injection
- **dio** – HTTP client
- **flutter_secure_storage** – token storage
- **freezed** + **json_serializable** – models and JSON
- **pretty_dio_logger** – request/response logging

---

## Summary

- **obs folder:** reactive controllers (`.obs` + **Obx**).
- **update folder:** simple controllers (fields + **update()** + **GetBuilder**).
- **AuthController removed:** session and logout live in **AuthService** (`currentUser`, `setUser`, `logout`).
- Each demo screen uses the **same** login/signup UI; only the way the controller is registered and the way the UI listens (Obx vs GetBuilder) changes, so you can compare GetX patterns side by side.
