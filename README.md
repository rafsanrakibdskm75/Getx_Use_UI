# GetX Task Manager UI (`getx_use_ui`)

A clean, beginner-friendly **Flutter** task manager app built with **GetX** for state management and navigation. Every file is organized with reusable widgets and clear `// [TAG: ...]` comments explaining what each block of code does.

---

## App Preview (Animation)

<p align="center">
  <img src="Images/app_demo.gif" alt="App Walkthrough Animation" width="320" />
</p>

---

## Screenshots

| Log In | Sign Up | Verify Email |
| :---: | :---: | :---: |
| <img src="Images/login_screen.png" alt="Log In Screen" width="220" /> | <img src="Images/sign_up_screen.png" alt="Sign Up Screen" width="220" /> | <img src="Images/verify_email_screen.png" alt="Verify Email Screen" width="220" /> |

| My Tasks | New Task | Edit Task |
| :---: | :---: | :---: |
| <img src="Images/my_tasks_screen.png" alt="My Tasks Screen" width="220" /> | <img src="Images/new_task_screen.png" alt="New Task Screen" width="220" /> | <img src="Images/edit_task_screen.png" alt="Edit Task Screen" width="220" /> |

---

## Features

- **Complete 6-Screen Flow**: Log In, Sign Up, Verify Email (4-digit code), My Tasks, New Task, and Edit Task.
- **GetX Navigation**: Simple, boilerplate-free screen transitions (`Get.to`, `Get.back`, `Get.offAll`) and notifications (`Get.snackbar`).
- **Reactive State Management**: `TaskController` with `.obs` list and `Obx()` so adding, editing, or deleting a task updates the UI immediately.
- **Reusable Widgets**: Shared `CustomTextField`, `CustomButton`, `AuthHeader`, and `TaskCard` components.
- **Beginner-Friendly Code**: Inline `// [TAG: ...]` comments throughout the codebase explaining what each piece does.

---

## GetX Navigation Used

| Method | Purpose | Used In |
| :--- | :--- | :--- |
| `Get.to(() => Screen())` | Open a new screen (can go back) | Sign Up, Verify Email, New Task, Edit Task |
| `Get.back()` | Return to the previous screen | Back buttons, after Create/Update Task |
| `Get.offAll(() => Screen())` | Open a screen and clear previous routes | Log In → My Tasks, Verify → My Tasks, Log Out → Log In |
| `Get.snackbar(...)` | Show a quick toast/notification message | Forgot Password, Resend Code, Validation |

---

## Project Structure

```text
lib/
├── main.dart                     # App entry point (GetMaterialApp + Get.put)
├── theme/
│   └── app_colors.dart           # Centralized color palette
├── models/
│   └── task_model.dart           # Task data model (id, title, description)
├── controllers/
│   └── task_controller.dart      # GetX controller with .obs task list & CRUD
├── widgets/
│   ├── auth_header.dart          # Reusable circular icon + title + subtitle
│   ├── custom_button.dart        # Reusable primary indigo button
│   ├── custom_text_field.dart    # Reusable rounded input field
│   └── task_card.dart            # Reusable task card with Edit & Delete
└── screens/
    ├── login_screen.dart         # Welcome Back / Log In
    ├── sign_up_screen.dart       # Create Account / Sign Up
    ├── verify_email_screen.dart  # 4-digit OTP Email Verification
    ├── my_tasks_screen.dart      # Reactive task list + FAB
    ├── new_task_screen.dart      # Add a new task
    └── edit_task_screen.dart     # Edit an existing task
```

---

## Getting Started

1. **Install dependencies**
   ```bash
   flutter pub get
   ```
2. **Run the app**
   ```bash
   flutter run
   ```
