# 🧭 Destini - Interactive Story Adventure App

A modern Flutter-based interactive storytelling game where users shape the story by making choices. Each decision leads to a different narrative path, creating a simple but engaging "Choose Your Own Adventure" experience.

---

## 🎯 Project Overview

Destini is a practice project built to demonstrate core Flutter concepts such as state management, object-oriented programming, and separation of logic from UI.

The app presents a story scenario with two possible choices at each step. Based on the user’s selection, the story dynamically progresses through different branches until it reaches an ending, where the user can restart the experience.

---

## ✨ Features

- 🌍 Interactive storytelling with branching paths
- 🔀 Multiple story outcomes based on user decisions
- ⚙️ Dynamic UI updates using Flutter `setState()`
- 🧠 Clean separation between UI and logic layers
- 🔁 Restart functionality without restarting the app
- 🎨 Simple modern dark-themed UI with background image

---

## 📁 Project Structure

lib/

├── main.dart        # UI layer and user interaction handling

├── story_brain.dart # Core story logic and navigation system

└── story.dart       # Story data model


---

## 🧠 Key Concepts Used

- StatefulWidget for dynamic UI updates
- setState() for real-time state changes
- Object-Oriented Programming (OOP)
- Encapsulation of logic in a separate controller class
- Model-based architecture

---

## ⚙️ How It Works

1. App starts with an initial story node
2. User is presented with two choices
3. Each choice updates the story state in `StoryBrain`
4. UI rebuilds based on updated state
5. Endings allow the user to restart the story

---

## 🚀 Tech Stack

- Flutter
- Dart
- Object-Oriented Programming (OOP)

