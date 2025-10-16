# AIM2025 Blueprint

## Overview

AIM2025 is a modern instant messenger inspired by the classic AOL Instant Messenger (AIM). It provides a familiar yet updated messaging experience with features like real-time chat, user profiles, and buddy lists. The app is built with Flutter and Firebase, ensuring a cross-platform and scalable solution.

## Style and Design

*   **Theme:** The app now features a more comprehensive and polished theme, with both light and dark modes. The theme is based on Material 3 and uses a seed color of `Colors.deepPurple` to generate a full color scheme.
*   **Fonts:** Google Fonts are used for typography, with `Oswald` for display and `Open Sans` for body text.
*   **Color Scheme:** The app uses a consistent color palette across both light and dark themes, generated from a single seed color.
*   **UI Components:** The app uses Material 3 components, with custom styling for a unique look and feel. The `AppBar` and `ElevatedButton` components have been restyled to be more consistent with the new theme.
*   **Theme Toggle:** A theme toggle has been added to the user drawer, allowing users to switch between light, dark, and system theme modes.
*   **Animations:** Subtle animations have been added to the chat screen to enhance the user experience. Messages now fade in when they appear, and a loading animation is displayed while messages are being loaded.

## Features

### Implemented

*   **Firebase Integration:** The app is connected to a Firebase project for backend services.
*   **Theme Management:** A `ThemeProvider` is used to manage the light, dark, and system themes. The user can switch between themes in the user drawer and settings screen.
*   **Navigation:** `go_router` is set up for declarative navigation, including an authentication-aware routing flow.
*   **Welcome Screen:** A splash screen is displayed when the app starts, which then navigates to the authentication wrapper.
*   **Authentication:**
    *   An `AuthService` handles all authentication logic.
    *   Users can sign in with Email/Password and Google.
    *   An `AuthGate` redirects users to the login or home screen based on their authentication state.
    *   A registration screen allows new users to sign up with their email, password and username.
*   **Login Screen:** A complete login screen with UI for email/password and social logins.
*   **User Registration:** A registration screen allows new users to sign up with their email and password.
*   **Home Screen:** A home screen with a bottom navigation bar for switching between the "Chats", "Friends", and "Profile" views.
*   **Chats Screen:** A screen that displays a list of conversations with a search bar.
*   **Chat Screen:** A screen that displays the messages for a single conversation. Messages are displayed in bubbles and the timestamp is formatted. A sound is played when a new message is received.
*   **New Chat Dialog:** A dialog to start a new chat with another user.
*   **Profile Screen:** A screen that displays the user's profile information, with a modern, dynamic design. Users can upload a profile picture, which is displayed using a cached network image. A loading indicator is shown while the image is uploading.
*   **Friends Screen:** A screen that displays a list of the user's friends. Users can add and remove friends.
*   **User Search Screen:** A screen that allows users to search for other users by email and add them as friends.
*   **Settings Screen:** A screen that allows users to manage their theme and notification preferences. A link to the profile screen is also included.
*   **Ads:** A banner ad is displayed at the bottom of the conversations screen.

### Bug Fixes

*   Fixed an issue where the app would crash due to an incorrect stream being passed to the `AuthGate`.
*   Resolved an error in the `UserDrawer` and `SettingsScreen` related to the `ThemeProvider`.
*   Fixed a bug in the `RegistrationScreen` that prevented users from registering with a username.

## Next Steps

*   **Visual Polish:** Enhance the app's visual design with animations and transitions to create a more dynamic and engaging user experience.
*   **Production Readiness:** Prepare the app for a production release by implementing features like Firebase App Check to protect backend resources.
