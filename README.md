# 🚀 User Hub – Flutter REST Integration App

A production-style Flutter application demonstrating clean architecture, REST API integration, scalable navigation, and structured service abstraction.

This project reflects real-world mobile development practices using modern Flutter standards.

---

## 📱 Application Preview

### 👥 Users Screen
![Users](assets/screenshots/users.png)

### 👤 User Profile – Posts
![Posts](assets/screenshots/posts.png)

### ✅ User Profile – Todos
![Todos](assets/screenshots/todos.png)

---

## 🧠 Architecture Overview

lib/
├── models/
├── services/
├── screens/
├── routes/

---

## ✔️ Clean Architecture & Design Patterns

- **Models** → Strongly typed data structures
- **Services** → Centralized API layer using Dio
- **Screens** → UI presentation layer
- **Routes** → Declarative navigation with GoRouter
- **Singleton Pattern** → Ensures a single shared ApiService instance across the application

---

## 🏗 Design Decisions

- Implemented **Singleton pattern** for ApiService to maintain a single network layer instance.
- Used **service abstraction** to isolate networking logic from UI.
- Structured the project for scalability and maintainability.
- Followed separation of concerns principles.
- Applied asynchronous handling using FutureBuilder with proper loading and error states.

---

## 🛠 Tech Stack

- Flutter
- Dio (HTTP client)
- GoRouter (Navigation & deep linking)
- JSONPlaceholder REST API
- Stateful & Stateless Widgets
- FutureBuilder for async UI updates

---

## ✨ Core Features

### 🔹 Users List
- Fetches all users via `GET /users`
- Displays essential user information
- Dynamic navigation using `/user/:id`

### 🔹 User Profile
- Displays contact information (Phone, Website, Address)
- TabBar interface for structured content

### 🔹 Posts Tab
- Fetches user-specific posts
`GET /posts?userId={id}`

### 🔹 Todos Tab
- Fetches user-specific todos
`GET /todos?userId={id}`
- Visual completion indicators:
- ✅ Completed
- ❌ Pending

---

## ⚙️ Installation

```bash
git clone <your-repository-link>
flutter pub get
flutter run
```

---

## 📌 Future Improvements

- Search functionality
- Sliver-based UI
- State management enhancement (Provider / Riverpod)
- Unit testing layer

---

## 👩🏻‍💻 Developer

**Nora Alidan**
Flutter Developer
Building clean, scalable, and modern mobile applications.