# Rank Rusher - A Flutter Quiz Application

## Overview

Rank Rusher is a mobile application built with Flutter that allows users to test their knowledge through a variety of quizzes. The app features user authentication, different quiz categories, and a ranking system to foster a competitive spirit among users.

## Style and Design

*   **Theme:** The app uses a modern theme with both light and dark modes.
*   **Colors:**
    *   **Light Theme:**
        *   Primary: Deep Purple
        *   Accent: Amber
        *   Background: `0xFFF5F5F5`
        *   Card: White
        *   Text: Black
    *   **Dark Theme:**
        *   Primary: Deep Purple Accent
        *   Accent: Amber Accent
        *   Background: `0xFF121212`
        *   Card: `0xFF1E1E1E`
        *   Text: White
*   **Typography:** The app uses the "Poppins" font from Google Fonts for a clean and modern look.
*   **UI Components:**
    *   Custom buttons with rounded corners and a primary color background.
    *   Custom text fields with outlined borders.
    *   Lottie animation on the splash screen for a visually appealing introduction.

## Features

### Current Features

*   **User Authentication:**
    *   Users can sign up with their email, password, and name.
    *   Users can log in with their email and password.
    *   Guest login functionality (to be implemented).
*   **Splash Screen:** A timed splash screen with the app's logo and a Lottie animation.
*   **Theme Provider:** A provider to manage the app's theme (light/dark mode).

### Planned Features

*   **Quiz Categories:** A variety of quiz categories for users to choose from.
*   **Quiz Gameplay:** A screen for users to answer quiz questions with a timer.
*   **Scoring System:** A system to calculate and display the user's score after each quiz.
*   **Ranking System:** A leaderboard to display user rankings.
*   **Admin Panel:** A separate interface for admins to manage quizzes and users.
*   **User Profiles:** A screen for users to view their statistics and manage their accounts.
*   **Push Notifications:** To notify users about new quizzes and other updates.
*   **Monetization:** Integration of Google Mobile Ads.

## Project Structure

```
lib/
|-- src/
|   |-- admin/
|   |   |-- screens/
|   |   |-- widgets/
|   |-- auth/
|   |   |-- screens/
|   |   |   |-- login_screen.dart
|   |   |   |-- signup_screen.dart
|   |   |   |-- splash_screen.dart
|   |   |-- services/
|   |   |   |-- auth_service.dart
|   |-- core/
|   |   |-- models/
|   |   |-- services/
|   |   |-- providers/
|   |   |   |-- theme_provider.dart
|   |   |-- utils/
|   |   |   |-- app_colors.dart
|   |-- user/
|   |   |-- screens/
|   |   |   |-- home_screen.dart
|   |   |-- widgets/
|   |-- widgets/
|   |   |-- common/
|   |   |   |-- custom_button.dart
|   |   |   |-- custom_textfield.dart
|-- main.dart
```

## Current Plan

*   Generate the `firebase_options.dart` file to complete Firebase setup.
*   Resolve any existing errors to ensure the application is runnable.
*   Implement the guest login functionality.
*   Create the home screen with a basic layout.
*   Set up the basic navigation between screens.
