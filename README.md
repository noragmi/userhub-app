[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/z4A1uwak)
# 🚀 Weekend Project: "User Hub" Integrated App

A professional Flutter application designed to showcase seamless integration of user profiles, posts, and task management using RESTful APIs.

## 🛠️ Tech Stack & Requirements
This project strictly implements modern Flutter development standards:

* **Networking:** [Dio](https://pub.dev/packages/dio) for robust HTTP requests.
* **Navigation:** [GoRouter](https://pub.dev/packages/go_router) for declarative routing and deep-linking.
* **State Management:** Optimized use of `StatefulWidget` and `StatelessWidget`.
* **Backend:** [JSONPlaceholder](https://jsonplaceholder.typicode.com/) as the mock REST API.

---

## 📋 Project Architecture & Features

### 1️⃣ Users List Screen
- Fetches all users via `GET /users`.
- Displays essential info: **Name**, **Username**, and **Company**.
- **Navigation:** Integrated with GoRouter to pass `userId` as a path parameter.

### 2️⃣ User Profile & Activity (The Core)
A multi-functional view featuring a **TabBar** for organized data:
* **Header:** Quick access to contact details (Phone, Website, Address).
* **Posts Tab:** Displays user-specific content (`GET /posts?userId={id}`).
* **Todos Tab:** Visual task tracking with ✅ (Completed) and ❌ (Pending) indicators.

### 3️⃣ Clean Code Practices
- **Service Layer:** `ApiService` class to encapsulate Dio logic.
- **Data Modeling:** Strong-typed Dart models for Users, Posts, and Todos.
- **UX/UI:** Graceful error handling and `CircularProgressIndicator` for all async operations.

---

## 🌟 Advanced Features (Bonus)
- [ ] **Search Functionality:** Filter users by name in real-time.
- [ ] **Sliver UI:** Modern `CustomScrollView` with a collapsible `SliverAppBar`.
- [ ] **Media Integration:** Integrated `/albums` or `/photos` for a richer UI.

---

## 📏 Grading Rubric Performance
| Criterion | Focus | Score |
| :--- | :--- | :--- |
| **API Integration** | Dio implementation & parsing | 4/10 |
| **Navigation** | GoRouter & Parameter passing | 2/10 |
| **Code Structure** | File organization (Models/Services/Screens) | 2/10 |
| **UI/UX Design** | Consistency & Intuitive Layout | 2/10 |

---

## ⚙️ Setup & Installation
1. Clone the repository: `git clone <your-repo-link>`
2. Install dependencies: `flutter pub get`
3. Run the app: `flutter run`
