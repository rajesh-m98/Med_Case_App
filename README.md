# 🩺 MedCase - Doctor Assistant App

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Node.js](https://img.shields.io/badge/Node.js-43853D?style=for-the-badge&logo=node.js&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)
![Express.js](https://img.shields.io/badge/Express.js-000000?style=for-the-badge&logo=express&logoColor=white)

**MedCase** is a robust, full-stack mobile application solution designed to streamline medical practice management. Built with a modern **Flutter** frontend and a scalable **Node.js/PostgreSQL** backend, it empowers healthcare professionals to manage patients, schedule appointments, and visualize data securely and efficiently.

---

## 🚀 Key Features

*   **🔐 Secure Authentication**: JWT-based login system with persistent session management (`flutter_secure_storage`).
*   **👥 Patient Management (CRUD)**: Create, View, Update, and Delete patient records with ease.
*   **📅 Smart Scheduling**: Interactive Monthly Calendar view to book and manage appointments.
*   **📊 Live Dashboard**: Real-time overview of today's schedule and total patient database.
*   **📱 Responsive & Beautiful UI**: Crafted with a premium design system, custom inputs, and smooth animations.

---

## 🏗️ Architecture

### 📱 Frontend (Mobile App)
Built with **Flutter**, the mobile app follows a **Feature-First, Clean Architecture** approach to ensure scalability and maintainability.

*   **Structure**: `lib/features/` (Auth, Patients, Appointments, Home)
*   **State Management**: `setState` (Local) / transitioning to `Riverpod`.
*   **Routing**: `go_router` for declarative routing and deep linking.
*   **Networking**: `http` with a custom `ApiService` wrapper for error handling and logging.
*   **Persistence**: `flutter_secure_storage` for storing JWT tokens.

### ⚙️ Backend (API)
The backend is a RESTful API built with **Node.js** and **Express**, utilizing **Sequelize ORM** for database interactions.

*   **Database**: **PostgreSQL** (Relational Data Integrity).
*   **ORM**: **Sequelize** for model definitions and migrations.
*   **Security**: `jsonwebtoken` (JWT) for stateless authentication.
*   **Architecture**: MVC (Models, Views/Routes, Controllers).

---

## 📂 Project Structure

```bash
med_case/
├── 📱 mobile_app/               # Flutter Frontend
│   ├── lib/
│   │   ├── core/              # Core Services (API, Router, Storage, Constants)
│   │   ├── features/          # Feature Modules
│   │   │   ├── auth/          # Login & Authentication Logic
│   │   │   ├── patients/      # Patient CRUD & Lists
│   │   │   ├── appointments/  # Calendar & Scheduling Logic
│   │   │   └── home/          # Dashboard & Statistics
│   │   └── shared/            # Reusable Widgets (Buttons, Inputs, Dialogs)
│   └── pubspec.yaml           # Dependencies
│
└── ⚙️ backend/                  # Node.js Backend
    ├── src/
    │   ├── config/            # Database Configuration
    │   ├── controllers/       # Business Logic
    │   ├── models/            # Database Models (Sequelize)
    │   ├── routes/            # API Endpoints
    │   └── app.js             # App Entry Point
    └── package.json           # Dependencies
```

---

## 🛠️ Technologies Used

### Frontend
*   [Flutter](https://flutter.dev/) - UI Toolkit
*   [GoRouter](https://pub.dev/packages/go_router) - Navigation
*   [TableCalendar](https://pub.dev/packages/table_calendar) - Calendar UI
*   [Http](https://pub.dev/packages/http) - API Requests
*   [FlutterSecureStorage](https://pub.dev/packages/flutter_secure_storage) - Secure Data

### Backend
*   [Node.js](https://nodejs.org/) - Runtime Environment
*   [Express](https://expressjs.com/) - Web Framework
*   [PostgreSQL](https://www.postgresql.org/) - Database
*   [Sequelize](https://sequelize.org/) - ORM
*   [JSON Web Token](https://jwt.io/) - Authentication

---

## 🚦 Getting Started

### Prerequisites
*   Node.js & npm
*   Flutter SDK
*   PostgreSQL Database

### 1. Backend Setup
```bash
cd backend
npm install
# Configure .env file with your DB credentials
npm run dev
```

### 2. Mobile App Setup
```bash
cd mobile_app
flutter pub get
flutter run
```

---

Made with ❤️ by Rajesh
