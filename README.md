# QuickQuiz 💡

A simple, multi-platform quiz application built with Flutter. This project demonstrates basic state management, navigation, and custom UI design for a straightforward quiz app.

## About This App

`QuickQuiz` is a general knowledge quiz app with a clean, user-friendly interface. The app flow is simple:

1.  **Home Screen:** A welcome page (`home_page.dart`) with a "Start Quiz" button.
2.  **Quiz Screen:** (`quiz_page.dart`) The user is presented with a series of multiple-choice questions one at a time. A linear progress bar at the top tracks their progress.
3.  **Results Screen:** (`result_page.dart`) After the last question, the user sees their final score displayed as a percentage inside a `CircularProgressIndicator`. They also receive a motivational message based on their performance and an option to "Retry Quiz".

## Key Features

* **Multi-Platform:** Designed to run on Android, iOS, Web, and Windows from a single codebase.
* **Clean UI:** Built with Material 3, using the [Google Fonts](https://pub.dev/packages/google_fonts) package (Poppins) for custom typography.
* **Simple State Management:** Uses `StatefulWidget` (`quiz_page.dart`) to manage the current question index and the total score.
* **Page Navigation:** Uses `MaterialPageRoute` to navigate between the home, quiz, and results screens.
* **Local Data:** All questions and answers are hardcoded in `lib/question_model.dart`.

## Project Structure (`lib/`)

* `main.dart`: The main application entry point. Configures the `MaterialApp` and the global theme (color scheme, font styles).
* `home_page.dart`: The widget for the welcome/home screen.
* `quiz_page.dart`: The stateful widget that handles the logic and UI for the quiz itself.
* `result_page.dart`: The widget that displays the final score and results.
* `question_model.dart`: Defines the `Question` and `Answer` data models and provides the static list of quiz questions.

---

## Getting Started (Default Flutter Guide)

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
