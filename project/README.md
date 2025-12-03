# Daily Adhkar Tracker

A beautiful Flutter mobile app UI for tracking daily Islamic remembrance (Adhkar).

## Features

- **Today Screen**: Displays centered Arabic text with English translation and an interactive counter
- **History Screen**: Shows past daily counts with dates in a scrollable list
- **Modern Design**: Clean, Islamic-themed UI with green (#0F8D42) and gold (#D4A017) colors
- **Smooth Animations**: Tap animation on the increment button
- **Bottom Navigation**: Easy navigation between Today and History screens

## Project Structure

```
lib/
├── main.dart                 # App entry point and navigation
├── screens/
│   ├── today_screen.dart     # Today's Adhkar tracking screen
│   └── history_screen.dart   # Historical records screen
└── widgets/
    └── adhkar_card.dart      # Reusable Adhkar card component
```

## Color Palette

- Primary Green: `#0F8D42`
- Gold Accent: `#D4A017`
- Background: `#F5F5F5`

## Fonts

- **Google Fonts Poppins**: For headings and English text
- **Google Fonts Amiri**: For Arabic text

## Note

This is a UI-only implementation focusing on visual design and user experience. No backend logic or data persistence is included.
