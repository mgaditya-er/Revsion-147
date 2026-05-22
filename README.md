# Revision 147 — Spaced Repetition App

> A clean, dark-themed productivity app built on the **1-4-7 spaced repetition rule**.
> Add a topic once. Three revision tasks are auto-scheduled: **today**, **in 3 days**, and **in 6 days**.

---

## Screenshots (Architecture Summary)

```
HomeScreen
├── Section: 1st Day Learning  (violet)
├── Section: 4th Day Revision  (amber)
└── Section: 7th Day Revision  (teal)

CalendarScreen
└── GitHub-style heatmap of completion activity

ProfileScreen
└── User info, stats, logout
```

---

## Tech Stack

| Layer | Tool |
|---|---|
| Framework | Flutter (latest stable) |
| State Management | Riverpod 2 |
| Backend | Firebase (Auth + Firestore) |
| Navigation | go_router |
| Animations | flutter_animate |
| Fonts | Google Fonts (DM Serif, DM Sans, DM Mono) |

---

## Project Structure

```
lib/
├── main.dart                       # App entry point, Firebase init
├── main_shell.dart                 # Bottom nav shell
├── firebase_options.dart           # Firebase config (auto-generated)
│
├── core/
│   ├── theme/
│   │   └── app_theme.dart          # Dark theme, colors, typography
│   ├── utils/
│   │   └── date_utils.dart         # Date helpers
│   └── widgets/                    # Shared UI components
│
├── data/
│   └── firebase/
│       ├── task_repository.dart         # Abstract interface
│       └── firebase_task_repository.dart # Firestore implementation
│
├── services/
│   └── spaced_repetition_service.dart  # 1-4-7 task generation logic
│
└── features/
    ├── auth/
    │   ├── screens/
    │   │   ├── login_screen.dart
    │   │   └── register_screen.dart
    │   ├── providers/
    │   │   └── auth_provider.dart   # Firebase auth stream
    │   └── widgets/
    │       └── auth_text_field.dart
    │
    ├── tasks/
    │   ├── models/
    │   │   └── task_model.dart      # Task, RevisionStage, TaskStatus
    │   ├── screens/
    │   │   ├── home_screen.dart
    │   │   └── add_task_screen.dart
    │   ├── providers/
    │   │   └── task_provider.dart   # Task streams + TaskNotifier
    │   └── widgets/
    │       ├── task_section.dart
    │       ├── task_card.dart
    │       └── empty_state_widget.dart
    │
    ├── calendar/
    │   └── screens/
    │       └── calendar_screen.dart  # Heatmap view
    │
    └── profile/
        └── screens/
            └── profile_screen.dart
```

---

## Firebase Setup (Step-by-Step)

### 1. Create a Firebase Project

1. Go to [console.firebase.google.com](https://console.firebase.google.com)
2. Create a new project named `revision-147`
3. Enable **Google Analytics** (optional)

### 2. Enable Authentication

1. In Firebase Console → **Authentication** → **Sign-in method**
2. Enable **Email/Password**

### 3. Enable Cloud Firestore

1. In Firebase Console → **Firestore Database**
2. Click **Create database**
3. Start in **Production mode**
4. Choose a server location close to your users

### 4. Deploy Security Rules

```bash
firebase deploy --only firestore:rules
```

Or manually copy `firestore.rules` content into Firebase Console → Firestore → Rules.

### 5. Deploy Firestore Indexes

```bash
firebase deploy --only firestore:indexes
```

### 6. Install FlutterFire CLI

```bash
dart pub global activate flutterfire_cli
```

### 7. Configure Flutter App

```bash
flutterfire configure --project=YOUR_FIREBASE_PROJECT_ID
```

This auto-generates `lib/firebase_options.dart` with your real API keys.

### 8. Install Dependencies

```bash
flutter pub get
```

### 9. Run the App

```bash
flutter run
```

---

## Firestore Data Structure

```
Collection: tasks
└── Document: {auto-generated task ID}
    ├── id: "uuid-string"
    ├── title: "Binary Search Trees"
    ├── notes: "Chapter 12, page 340"
    ├── scheduledDate: Timestamp
    ├── status: "pending" | "completed"
    ├── revisionStage: "day1" | "day4" | "day7"
    ├── userId: "firebase-auth-uid"
    └── groupId: "shared-uuid-for-all-3-tasks"
```

**Note:** All 3 tasks in a revision cycle share the same `groupId`. This allows bulk-delete of the entire group when swiping to dismiss.

---

## The 1-4-7 Spaced Repetition Logic

Located in `lib/services/spaced_repetition_service.dart`:

```dart
// Intervals in days added to today's date
static const List<int> defaultIntervals = [0, 3, 6];
//  Day 1 = today + 0 days  → scheduled today
//  Day 4 = today + 3 days  → scheduled 3 days from now
//  Day 7 = today + 6 days  → scheduled 6 days from now
```

When you add a topic, `generateRevisionTasks()` creates 3 `Task` objects and `FirebaseTaskRepository.addTasks()` batch-writes them atomically.

---

## Development Notes

- **Null Safety**: All code is fully null-safe (Dart 3+)
- **Error Handling**: Firebase errors surface as friendly messages in the UI
- **Loading States**: `AsyncValue` from Riverpod handles loading/error/data
- **Empty States**: Shown when no tasks exist for the day or month
- **Swipe to Delete**: Deletes the entire 3-task group with confirmation
- **Completion Toggle**: Tap any task card to toggle pending ↔ completed

---

## Android Permissions (android/app/src/main/AndroidManifest.xml)

Add inside `<manifest>`:
```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

---

## iOS Info.plist

No extra permissions needed for basic auth + Firestore.

---

## Contributing

1. Fork the repo
2. Create a feature branch: `git checkout -b feat/my-feature`
3. Commit your changes
4. Push and open a PR

---

*Built with Flutter · Firebase · Riverpod*
