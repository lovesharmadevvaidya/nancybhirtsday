
# Rank Rusher - Blueprint

## Overview

Rank Rusher is a competitive learning platform where users can take quizzes, compete with others, and track their progress. The application is designed to be engaging and motivating, with a focus on user experience and visual appeal.

## Style, Design, and Features

### Initial Version

*   **Theme:**
    *   Light and Dark mode support.
    *   Theming using `ColorScheme.fromSeed` with a primary color of `Colors.deepPurple`.
    *   Custom fonts using the `google_fonts` package (`Oswald`, `Roboto`, `Open Sans`).
    *   Centralized `ThemeData` for consistent component styling.
*   **Authentication:**
    *   Login screen with email and password fields.
    *   Basic form validation.
*   **User Experience:**
    *   Bottom navigation bar for easy access to main screens.
    *   `AllCoursesScreen` with a grid layout of placeholder courses.
    *   `LeaderboardScreen` with a list of placeholder users and scores.
    *   `ProfileScreen` with a placeholder user profile and a logout button.

## Current Plan

This is the initial setup of the application. The next steps will involve:

*   Integrating with a backend service for user authentication and data storage.
*   Implementing the quiz functionality, including fetching questions, tracking answers, and calculating scores.
*   Adding more detailed course information and content.
*   Improving the user profile with more information and statistics.
