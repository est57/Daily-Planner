# Daily Planner 📅

A minimal daily task planner Flutter application with local storage, notifications, and productivity analytics.

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Architecture](#architecture)
- [Project Structure](#project-structure)
- [Tech Stack](#tech-stack)
- [Setup & Installation](#setup--installation)
- [Building & Deployment](#building--deployment)
- [Workflow & Usage](#workflow--usage)
- [Development](#development)

---

## 🎯 Overview

**Daily Planner** is a lightweight task management app designed for daily productivity tracking. It allows users to:
- Create and manage daily tasks with priorities
- Set reminders for upcoming tasks
- Track task completion with visual indicators
- View productivity analytics and trends
- Organize tasks by categories

### Key Characteristics
- **Offline-first**: All data stored locally using Hive
- **Material Design 3**: Modern UI with adaptive themes
- **Native Notifications**: Android/iOS push notifications
- **Zero Cloud Dependency**: Complete privacy - no server required

---

## ✨ Features

### Core Features
- ✅ **Task Management**
  - Add, edit, delete tasks
  - Mark tasks as completed
  - Set task priority (Low, Medium, High)
  - Categorize tasks (General, Work, Study, Health, Personal, Shopping)
  - Add task descriptions

- ✅ **Notifications**
  - Schedule task reminders
  - Custom notification icon
  - Timezone-aware scheduling
  - Local notifications (no internet required)

- ✅ **Home Screen**
  - Display today's tasks
  - Filter by status (All, Pending, Done)
  - Real-time completion percentage
  - Quick add/edit task modal
  - Swipe-to-delete functionality

- ✅ **Analytics Screen**
  - Weekly task completion chart
  - Category breakdown pie chart
  - Total/completed/pending tasks overview
  - Productivity insights

---

## 🏗️ Architecture

### Architecture Pattern: MVVM (Model-View-ViewModel)

```
┌─────────────────────────────────────────────────────────────┐
│                    Presentation Layer (UI)                   │
│  ┌──────────────────────────────────────────────────────┐   │
│  │          Screens & Widgets                            │   │
│  │  ┌─────────────────┬──────────────────────────────┐  │   │
│  │  │  HomeScreen     │  AnalyticsScreen            │  │   │
│  │  │  TaskCard       │  Charts & Statistics        │  │   │
│  │  │  AddTaskSheet   │                              │  │   │
│  │  └─────────────────┴──────────────────────────────┘  │   │
│  └──────────────────────────────────────────────────────┘   │
│                            ▲                                  │
│                            │ (Listens to)                    │
│                            │                                  │
├─────────────────────────────────────────────────────────────┤
│                    Business Logic Layer                       │
│  ┌──────────────────────────────────────────────────────┐   │
│  │          Services (Singleton Pattern)                │   │
│  │  ┌──────────────────┬───────────────────────────┐   │   │
│  │  │ StorageService   │ NotificationService      │   │   │
│  │  │ - Task CRUD      │ - Schedule reminders    │   │   │
│  │  │ - Query tasks    │ - Handle permissions   │   │   │
│  │  │ - Analytics      │ - Send notifications   │   │   │
│  │  └──────────────────┴───────────────────────────┘   │   │
│  └──────────────────────────────────────────────────────┘   │
│                            ▲                                  │
│                            │ (Manages)                       │
│                            │                                  │
├─────────────────────────────────────────────────────────────┤
│                    Data Layer                                 │
│  ┌──────────────────────────────────────────────────────┐   │
│  │          Local Database & Models                      │   │
│  │  ┌──────────────────┬───────────────────────────┐   │   │
│  │  │ Hive Database    │ Task Model               │   │   │
│  │  │ - tasks.box      │ - id, title, priority   │   │   │
│  │  │ - Key-value      │ - dueDate, category     │   │   │
│  │  │ - Type-safe      │ - isCompleted, etc      │   │   │
│  │  └──────────────────┴───────────────────────────┘   │   │
│  └──────────────────────────────────────────────────────┘   │
│                            ▲                                  │
│                            │ (Persists to)                   │
│                            │                                  │
├─────────────────────────────────────────────────────────────┤
│                    Device Layer                               │
│  ┌──────────────────────────────────────────────────────┐   │
│  │          Platform-specific Implementation             │   │
│  │  - Local storage (Android/iOS)                       │   │
│  │  - Notification channels                             │   │
│  │  - System timezone                                   │   │
│  └──────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────┘
```

### Data Flow Diagram

```
User Action (Tap button)
        ↓
Widget build() / setState()
        ↓
ServiceMethod() (StorageService/NotificationService)
        ↓
Hive Database / Platform Channel
        ↓
Device Storage / Native APIs
        ↓
Result/Update
        ↓
setState() triggers rebuild
        ↓
Widget updates UI
```

### State Management Strategy

**Method:** Local State Management with Service Singletons

- **UI State**: Managed by `StatefulWidget` setState() in each screen
- **Business Logic**: Encapsulated in singleton services
- **Persistence**: Hive with ValueListenable for reactive updates
- **Concurrency**: Async/await for non-blocking operations

**Benefits:**
- Simple and maintainable for single-user app
- No external state management package needed
- Direct control over rebuild cycles
- Predictable data flow

---

## 📁 Project Structure

```
daily_planner/
├── lib/
│   ├── main.dart                    # App entry point & routing
│   │
│   ├── models/
│   │   ├── task.dart               # Task model with Hive adapter
│   │   └── task.g.dart             # Generated Hive adapter (auto-generated)
│   │
│   ├── services/
│   │   ├── storage_service.dart    # Hive database management
│   │   │   - getAllTasks()
│   │   │   - getTasksByDate()
│   │   │   - saveTask() / updateTask() / deleteTask()
│   │   │   - getWeeklyCompletionData() (for analytics)
│   │   │   - getCategoryBreakdown()
│   │   │
│   │   └── notification_service.dart # Local notifications
│   │       - init() - Initialize notification system
│   │       - requestPermissions()
│   │       - scheduleTaskReminder()
│   │       - cancelTaskReminder()
│   │       - showInstantNotification()
│   │
│   ├── screens/
│   │   ├── home_screen.dart        # Main task list screen
│   │   │   - Display today's tasks
│   │   │   - Filter: All/Pending/Done
│   │   │   - Task completion tracking
│   │   │   - Add/Edit/Delete tasks
│   │   │
│   │   └── analytics_screen.dart   # Productivity overview
│   │       - Weekly completion chart (Bar chart)
│   │       - Category breakdown (Pie chart)
│   │       - Summary statistics
│   │
│   ├── widgets/
│   │   ├── task_card.dart          # Individual task UI component
│   │   │   - Priority indicator
│   │   │   - Completion checkbox
│   │   │   - Swipe-to-delete action
│   │   │   - Task details display
│   │   │
│   │   └── add_task_sheet.dart     # Modal for creating/editing tasks
│   │       - Form validation
│   │       - Date/Time picker
│   │       - Priority & category selection
│   │       - Reminder toggle
│   │
│   └── theme/
│       └── app_theme.dart          # Centralized design system
│           - Color palette (warm off-white + terracotta)
│           - Typography settings
│           - Component themes
│           - Responsive layouts
│
├── android/
│   └── app/src/main/
│       ├── AndroidManifest.xml     # App permissions & configuration
│       └── res/
│           ├── drawable/
│           │   ├── ic_notification.png  # Custom notification icon (96x96)
│           │   └── launch_background.xml
│           ├── mipmap-mdpi/
│           │   └── ic_notification.png  # 48x48 (notification icon)
│           ├── mipmap-hdpi/
│           │   └── ic_notification.png  # 72x72
│           ├── mipmap-xhdpi/
│           │   └── ic_notification.png  # 96x96 (source)
│           ├── mipmap-xxhdpi/
│           │   └── ic_notification.png  # 144x144
│           └── mipmap-xxxhdpi/
│               └── ic_notification.png  # 192x192
│
├── ios/
│   └── Runner/                      # iOS native files
│       ├── GeneratedPluginRegistrant.h/m
│       └── Info.plist               # iOS permissions
│
├── assets/
│   ├── icon.png                     # App icon (1024x1024)
│   └── icon.svg                     # App icon vector
│
├── test/
│   └── widget_test.dart             # Flutter widget tests
│
├── pubspec.yaml                     # Dependencies & project config
├── pubspec.lock                     # Locked versions
├── analysis_options.yaml            # Linting rules
└── README.md                        # This file
```

---

## 🛠️ Tech Stack

### Flutter & Dart
- **Flutter**: 3.0.0+ (SDK)
- **Dart**: 3.0.0+

### Core Packages

| Package | Version | Purpose |
|---------|---------|---------|
| `flutter` | SDK | UI Framework |
| `hive` | ^2.2.3 | Local key-value database |
| `hive_flutter` | ^1.1.0 | Hive + Flutter integration |
| `flutter_local_notifications` | ^17.2.2 | Push notifications |
| `timezone` | ^0.9.4 | Timezone handling |
| `fl_chart` | ^0.69.0 | Charts & graphs |
| `hugeicons` | ^1.1.0 | Icon library |
| `uuid` | ^4.4.0 | Unique ID generation |
| `intl` | ^0.19.0 | Internationalization & formatting |
| `flutter_slidable` | ^3.1.1 | Swipe actions |
| `percent_indicator` | ^4.2.3 | Circular progress indicator |

### Development Packages
- `hive_generator` - Auto-generate Hive adapters
- `build_runner` - Code generation runner
- `flutter_lints` - Linting rules
- `flutter_launcher_icons` - App icon generation

### Design Patterns
- **Singleton Pattern**: Services (StorageService, NotificationService)
- **Observer Pattern**: Hive ValueListenable
- **Repository Pattern**: Service abstraction
- **Widget Composition**: Reusable UI components

---

## ⚙️ Setup & Installation

### Prerequisites
- Flutter SDK ≥ 3.0.0
- Dart SDK ≥ 3.0.0
- Android SDK (for Android development)
- Xcode (for iOS development, macOS only)

### Step 1: Clone Project
```bash
cd "/mnt/DATA/PROJECT/Flutter Project"
```

### Step 2: Install Dependencies
```bash
flutter pub get
```

### Step 3: Generate Hive Adapters
```bash
dart run build_runner build
```

### Step 4: Run on Device/Emulator
```bash
flutter run
```

### Troubleshooting
If you encounter issues:
```bash
# Clean build
flutter clean

# Get fresh dependencies
flutter pub get

# Regenerate code
dart run build_runner build --delete-conflicting-outputs

# Analyze code
flutter analyze
```

---

## 🏗️ Building & Deployment

### Build APK (Android)

**Debug APK:**
```bash
flutter build apk --debug
```

**Release APK:**
```bash
flutter build apk --release
```

Output: `build/app/outputs/flutter-apk/app-release.apk` (52.9 MB)

### Build App Bundle (Google Play)
```bash
flutter build appbundle --release
```

Output: `build/app/outputs/bundle/release/app-release.aab`

### Build for iOS
```bash
flutter build ios --release
```

Requires Mac and Xcode.

### Version Management
Edit `pubspec.yaml`:
```yaml
version: 1.0.0+1
# Format: versionName+versionCode
```

---

## 🔄 Workflow & Usage

### 1️⃣ **App Initialization Flow**

```
main.dart
├── Call main() async
├── WidgetsFlutterBinding.ensureInitialized()
├── SystemChrome.setSystemUIOverlayStyle() → UI customization
├── storageService.init()
│   ├── Hive.initFlutter()
│   ├── Hive.registerAdapter(TaskAdapter())
│   └── Hive.openBox<Task>('tasks')
├── notificationService.init()
│   ├── initializeTimeZones()
│   ├── FlutterLocalNotificationsPlugin.initialize()
│   └── Setup notification channels
└── runApp(DailyPlannerApp)
    └── MaterialApp → MainShell (BottomNavigationBar)
```

### 2️⃣ **Home Screen Workflow**

#### Display Today's Tasks
```
_HomeScreenState.initState()
├── _load()  // Fetch tasks
│   └── storageService.getTasksByDate(DateTime.now())
│       ├── Filter tasks by today's date
│       └── Sort by completed status, then priority
├── setState() → triggers build()
└── UI renders with task list
    ├── Total tasks count
    ├── Completion percentage (with circular indicator)
    └── Filtered list (All/Pending/Done)
```

#### Add Task Flow
```
User taps FAB "Add Task"
    ↓
_openAddTask() → showModalBottomSheet
    ↓
AddTaskSheet opens with form
    │
    ├─ Title input (required)
    ├─ Description input (optional)
    ├─ Category dropdown
    ├─ Priority selector (Low/Medium/High)
    ├─ Date picker (optional)
    ├─ Time picker (if date selected)
    └─ Reminder checkbox
    ↓
User taps "Save"
    ↓
onSave callback:
    ├── storageService.saveTask(task)  → Hive.put(taskId, task)
    ├── if hasReminder: notificationService.scheduleTaskReminder(task)
    ├── _load() → Refresh task list
    └── Modal closes
    ↓
UI updates with new task
```

#### Edit Task Flow
```
User taps task card
    ↓
_openAddTask(task: task) → AddTaskSheet opens
    ↓
Form pre-populated with task data
    ↓
User modifies & saves
    ↓
storageService.updateTask(task) → Hive.put(taskId, updatedTask)
    ↓
UI updates with modified task
```

#### Toggle Completion
```
User clicks checkbox on task
    ↓
_toggleTask(task)
    ├── Create updated task with isCompleted flipped
    ├── storageService.updateTask(updated)
    └── _load() → Refresh
    ↓
UI updates:
    ├── Task styling changes (strikethrough if completed)
    ├── Move to bottom if completed
    └── Completion percentage updates
```

#### Delete Task Flow
```
User swipes task card → Delete action appears
    ↓
User taps Delete
    ↓
_deleteTask(task)
    ├── notificationService.cancelTaskReminder(task.id)
    ├── storageService.deleteTask(task.id) → Hive.delete(taskId)
    ├── _load() → Refresh
    └── Show SnackBar with "Undo" option
    ↓
If user taps "Undo":
    ├── storageService.saveTask(task) → Restore
    └── _load() → Refresh
    ↓
UI updates
```

### 3️⃣ **Analytics Screen Workflow**

```
AnalyticsScreen.build()
    ├── ValueListenableBuilder(storage.listenable)
    │   └── Listens to Hive box changes for real-time updates
    │
    ├── Fetch data:
    │   ├── getWeeklyCompletionData() → Last 7 days count
    │   ├── getCategoryBreakdown() → Task count by category
    │   └── Calculate total/completed tasks
    │
    ├── Render UI:
    │   ├── Summary cards (Total/Completed/Pending)
    │   ├── Bar chart (Weekly completion trend)
    │   └── Pie chart (Category distribution)
    │
    └── Auto-updates when tasks change
```

### 4️⃣ **Notification Workflow**

#### Schedule Notification
```
User creates task with reminder & sets date/time
    ↓
notificationService.scheduleTaskReminder(task)
    ├── Validate dueDate exists & is in future
    ├── Convert to TZDateTime (timezone-aware)
    └── Plugin.zonedSchedule() → Android ExactAlarmManager or iOS local notification
    ↓
At scheduled time:
    ├── System wakes device
    ├── Notification displays with custom icon
    └── User can tap to open app
```

#### Request Permissions
```
App first launch
    ↓
notificationService.requestPermissions()
    ├── requestNotificationsPermission() (Android 13+)
    └── requestExactAlarmsPermission()
    ↓
User grants/denies in system dialog
```

### 5️⃣ **Data Persistence Flow**

```
Task CRUD operations
    ↓
StorageService method called
    ├── saveTask(task) → _tasksBox.put(task.id, task)
    ├── updateTask(task) → _tasksBox.put(task.id, task)
    └── deleteTask(id) → _tasksBox.delete(id)
    ↓
Hive persists to device:
    ├── Android: /data/data/com.example.daily_planner/app_flutter/
    └── iOS: App Sandbox/Documents/ (encrypted)
    ↓
Data survives:
    ├── App restart
    ├── Device restart
    ├── System updates
    └── No internet required
```

---

## 👨‍💻 Development

### Code Style
- Follows Dart/Flutter conventions
- Analyzed with `flutter_lints`
- Run `flutter analyze` before committing

### Adding Features

#### 1. Add to Task Model
Edit `lib/models/task.dart`:
```dart
@HiveField(X)  // Use next available typeId
String newField;
```
Then run: `dart run build_runner build`

#### 2. Update StorageService
Edit `lib/services/storage_service.dart`:
```dart
List<Task> filterByNewField() {
  return _tasksBox.values.where((task) => ...).toList();
}
```

#### 3. Create Widget/Screen
Add file to `lib/widgets/` or `lib/screens/`:
```dart
class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) => ...;
}
```

#### 4. Wire Into Screen
Import and use in `lib/screens/home_screen.dart` or `lib/screens/analytics_screen.dart`

### Testing
```bash
flutter test
flutter test test/widget_test.dart  # Specific test
```

### Debugging
```dart
print('Debug: $variable');        // Console
debugPrint('Info: message');      // Filtered output
```

---

## 📊 Database Schema

### Hive Box Structure

**Box:** `tasks` | **Key Type:** String | **Value Type:** Task

#### Task Model Fields

| Field | Type | Hive ID | Notes |
|-------|------|---------|-------|
| `id` | String | 0 | UUID (pk) |
| `title` | String | 1 | Required |
| `description` | String? | 2 | Optional |
| `isCompleted` | bool | 3 | Default: false |
| `createdAt` | DateTime | 4 | Timestamp |
| `dueDate` | DateTime? | 5 | Optional deadline |
| `priority` | int | 6 | 0=Low, 1=Med, 2=High |
| `category` | String | 7 | Default: "General" |
| `hasReminder` | bool | 8 | Default: false |

---

## 🔐 Permissions

### Android
```xml
<uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
<uses-permission android:name="android.permission.SCHEDULE_EXACT_ALARM" />
```

### iOS
- Handled automatically by flutter_local_notifications plugin
- Users grant permission on first notification attempt

---

## 📱 Build Info

- **APK Size:** 52.9 MB (Release)
- **Min SDK:** Android 21 (API 21+)
- **Target SDK:** Android 13+
- **Supported Architectures:** arm64-v8a, armeabi-v7a
- **iOS Deployment:** iOS 11.0+

---

## 🚀 Performance

### Optimizations
- Tree-shaken icons (1.6 MB → 1.9 KB)
- Lazy-loaded analytics charts
- IndexedStack for efficient screen switching
- Efficient Hive queries with type safety

### Limits
- Recommended ≤500 active tasks
- Notification scheduling timezone conversion optimized
- ListView with itemBuilder (not all items rendered)

---

## ❓ FAQ

**Q: Where is my data stored?**  
A: Locally on device using Hive. Zero cloud sync.

**Q: Can I restore deleted tasks?**  
A: Yes! Undo appears for 5 seconds after deletion.

**Q: Do I need internet?**  
A: No! Complete offline functionality.

**Q: How do reminders work?**  
A: Scheduled via OS notification system (survives app close).

---

## 📄 License

Private & Proprietary - All rights reserved

---

**Last Updated:** February 27, 2026 | **Version:** 1.0.0
