# Flutter Health Vital Tracker dengan GetX

Aplikasi tracking kesehatan harian yang dibangun menggunakan Flutter dan GetX untuk state management.

## 📁 Struktur Folder GetX

```
lib/
├── controllers/           # GetX Controllers - Business Logic
│   ├── auth_controller.dart
│   ├── dashboard_controller.dart
│   └── vital_controller.dart
│
├── models/               # Data Models
│   ├── user_model.dart
│   ├── category_model.dart
│   └── chart_data_model.dart
│
├── views/                # UI Pages (GetView)
│   ├── login_page.dart
│   ├── register_page.dart
│   ├── dashboard_page.dart
│   └── add_vital_page.dart
│
├── routes/               # Route Management
│   └── app_routes.dart
│
└── main.dart            # Entry Point
```

## 🎯 Arsitektur GetX

### 1. **Controllers**
Controllers mengelola business logic dan state management:

- **AuthController**: Login, Register, Logout
- **DashboardController**: Load categories, Load chart data
- **VitalController**: Save vital signs data

### 2. **Models**
Data models untuk type-safe data handling:

- **UserModel**: User information
- **CategoryModel**: Vital sign categories
- **ChartDataModel**: Chart data points

### 3. **Views**
UI Pages menggunakan `GetView<Controller>`:

- Reactive UI dengan `Obx()` widget
- Automatic controller injection
- Clean separation of UI and logic

### 4. **Routes**
Centralized navigation dengan GetX routing:

```dart
Get.toNamed('/dashboard');
Get.offAllNamed('/login');
Get.back();
```

## 🚀 Fitur GetX yang Digunakan

### State Management
```dart
// Reactive variables
var isLoading = false.obs;
var currentUser = Rxn<UserModel>();

// Update state
isLoading.value = true;

// Observe changes in UI
Obx(() => Text(controller.currentUser.value?.name ?? ''))
```

### Dependency Injection
```dart
// Put controller
Get.put(AuthController());

// Lazy put (instantiate when needed)
Get.lazyPut(() => DashboardController());

// Find controller
final authController = Get.find<AuthController>();
```

### Navigation
```dart
// Navigate to named route
Get.toNamed('/dashboard');

// Navigate and remove previous routes
Get.offAllNamed('/login');

// Navigate with arguments
Get.toNamed('/add-vital', arguments: {'category': category});

// Get arguments
final category = Get.arguments['category'];

// Go back
Get.back();
Get.back(result: true);
```

### Snackbar
```dart
Get.snackbar(
  "Error",
  "Message here",
  snackPosition: SnackPosition.BOTTOM,
  backgroundColor: Colors.red,
  colorText: Colors.white,
);
```

### Dialog
```dart
Get.dialog(
  AlertDialog(
    title: Text("Logout"),
    content: Text("Are you sure?"),
  ),
);
```

## 📋 Route List

| Route | Page | Description |
|-------|------|-------------|
| `/login` | LoginPage | Login screen |
| `/register` | RegisterPage | Registration screen |
| `/dashboard` | DashboardPage | Main dashboard with categories |
| `/add-vital` | AddVitalPage | Add vital sign data |

## 🔧 API Integration

Base URL: `http://pemob-uas-production.up.railway.app`

### Endpoints:
- `POST /auth/login` - User login
- `POST /auth/register` - User registration
- `GET /vital/categories` - Get all categories
- `GET /vital/chart/{userId}/{categoryId}` - Get chart data
- `POST /vital/create` - Create vital sign entry

## 💡 Cara Penggunaan

### 1. Login
```dart
final authController = Get.find<AuthController>();
authController.login(email, password);
```

### 2. Register
```dart
authController.register(name, email, password, confirmPassword);
```

### 3. Load Dashboard Data
```dart
final dashboardController = Get.find<DashboardController>();
dashboardController.loadCategories();
```

### 4. Save Vital Data
```dart
final vitalController = Get.find<VitalController>();
vitalController.saveVital(
  userId: userId,
  categoryId: categoryId,
  value: value,
  note: note,
);
```

## 🎨 UI Features

- ✅ Gradient backgrounds
- ✅ Loading indicators
- ✅ Error handling with snackbars
- ✅ Pull to refresh
- ✅ Date picker
- ✅ Password visibility toggle
- ✅ Logout confirmation dialog
- ✅ Responsive grid layout

## 🔒 Error Handling

Aplikasi menangani berbagai error:
- Empty response
- HTML response (non-JSON)
- Format exceptions
- Network timeouts
- Server errors

## 📦 Dependencies

```yaml
dependencies:
  get: ^4.6.6              # State management & routing
  http: ^1.1.0             # API calls
  fl_chart: ^0.69.0        # Charts
  shared_preferences: ^2.2.0
  google_fonts: ^6.0.0
```

## 🏃 Running the App

```bash
# Get dependencies
flutter pub get

# Run the app
flutter run
```

## 🎓 GetX Best Practices

1. **Use GetView** untuk pages yang hanya butuh 1 controller
2. **Use Obx()** untuk reactive UI updates
3. **Use Get.put()** untuk global controllers
4. **Use Get.lazyPut()** untuk controllers yang jarang dipakai
5. **Always dispose** text controllers di onClose()
6. **Use named routes** untuk navigasi yang clear
7. **Centralize** route definitions

## 📱 Screenshots Flow

1. **Login** → Enter credentials → Navigate to Dashboard
2. **Register** → Fill form → Navigate to Login
3. **Dashboard** → View categories → Select category → Add Vital
4. **Add Vital** → Enter data → Save → Back to Dashboard
5. **Logout** → Confirm → Back to Login

---

Dibuat dengan ❤️ menggunakan Flutter & GetX
