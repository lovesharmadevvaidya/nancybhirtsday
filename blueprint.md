# Rank Rusher - App Blueprint

## Overview

This document outlines the architecture, features, and implementation plan for Rank Rusher, a comprehensive Flutter-based quiz and learning application. The app will feature a user-facing side for learning and quizzes, and a complete in-app admin panel for content and user management.

## Project Structure (Feature-First)

The project will follow a feature-first directory structure to ensure scalability and maintainability.

```
lib/
├── src/
│   ├── admin/
│   │   ├── screens/
│   │   │   ├── admin_dashboard_screen.dart
│   │   │   ├── course_management_screen.dart
│   │   │   ├── subject_management_screen.dart
│   │   │   ├── chapter_management_screen.dart
│   │   │   ├── quiz_management_screen.dart
│   │   │   └── user_management_screen.dart
│   │   └── widgets/
│   ├── auth/
│   │   ├── screens/
│   │   │   ├── login_screen.dart
│   │   │   ├── signup_screen.dart
│   │   │   └── splash_screen.dart
│   │   └── services/
│   │       └── auth_service.dart
│   ├── core/
│   │   ├── models/
│   │   │   ├── user_model.dart
│   │   │   ├── course_model.dart
│   │   │   ├── subject_model.dart
│   │   │   ├── chapter_model.dart
│   │   │   └── quiz_model.dart
│   │   ├── services/
│   │   │   ├── firestore_service.dart
│   │   │   └── storage_service.dart
│   │   ├── providers/
│   │   │   └── theme_provider.dart
│   │   └── utils/
│   │       └── app_colors.dart
│   ├── user/
│   │   ├── screens/
│   │   │   ├── home_screen.dart
│   │   │   ├── course_detail_screen.dart
│   │   │   ├── subject_screen.dart
│   │   │   ├── chapter_screen.dart
│   │   │   ├── quiz_screen.dart
│   │   │   └── result_screen.dart
│   │   └── widgets/
│   │       ├── course_card.dart
│   │       ├── subject_card.dart
│   │       └── quiz_option.dart
│   └── widgets/
│       └── common/
├── main.dart
└── ... (other root files)
```

## Current Implementation Plan

**Phase 1: Project Setup & Core Architecture**

1.  **Initialize Project Structure**: Create the directories as outlined above.
2.  **Add Dependencies**: Add all necessary packages to `pubspec.yaml` (`firebase_core`, `firebase_auth`, `cloud_firestore`, `firebase_storage`, `provider`, `google_mobile_ads`, `lottie`, `carousel_slider`, `image_picker`).
3.  **Firebase Setup**:
    *   Configure the Firebase project.
    *   Set up `.idx/mcp.json` for Firebase integration.
4.  **Core `main.dart`**:
    *   Initialize Firebase.
    *   Set up `ChangeNotifierProvider` for the `ThemeProvider`.
    *   Define the main `MaterialApp` with light and dark themes.
5.  **Splash Screen**: Create an initial splash screen that will handle routing.
6.  **Basic Routing**: Implement initial routes for splash, login, and home screens.
7.  **Theme and Styling**: Define a basic color palette and text styles in a `theme_provider.dart`.
