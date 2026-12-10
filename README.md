# Sidd's Kitchen

## Student Information

- Name: KHADKA SIDDHARTHA
- Student ID: 2024691079
- University: Kyungsung University
- Course: Mobile App Design

## Project Description

Sidd's Kitchen is a simple meal recipe application
developed using Flutter and Dart.

The application allows users to explore food categories,
search for meals, view cooking instructions and save
their favorite recipes.

The meal information is provided by TheMealDB API.

## Flutter Version

Flutter 3.47.9 • channel stable • https://github.com/flutter/flutter.git

Dart 3.13.7

## Application Features

- Browse food categories
- View meals by category
- View meal details and images
- View ingredients and measurements
- Read cooking instructions
- Search meals by name
- Display a message when no meals are found
- Add and remove favorite meals
- Save favorites using SharedPreferences
- Bottom navigation bar
- Loading indicators
- Error messages and Retry button
- Personalized application theme
- About dialog with student information and photograph
- Reusable meal card widget

## Technologies Used

- Flutter
- Dart
- TheMealDB API
- HTTP package
- SharedPreferences
- Git and GitHub
- Visual Studio Code

## How to Run the Application

1. Clone or download this GitHub repository.
2. Open the project folder in Visual Studio Code.
3. Install the required dependencies:

```bash
flutter pub get
```

4. Start an Android emulator.
5. Select the Android emulator as the target device.
6. Run the application:

```bash
flutter run
```

An internet connection is required to retrieve
meal information from TheMealDB API.

## Project Structure

```
lib/
  models/
    category.dart
    meal.dart

  services/
    meal_api.dart
    favorites_storage.dart

  screens/
    home_screen.dart
    meal_list_screen.dart
    meal_detail_screen.dart
    search_screen.dart
    favorites_screen.dart

  widgets/
    meal_card.dart

  main.dart

assets/
  profile.jpg

screenshots/
  home.png
  meals.png
  details.png
  search.png
  favorites.png

test/
  widget_test.dart
```

## API

The application uses TheMealDB API to retrieve
food categories, meal information and recipes.

API Base URL:

https://www.themealdb.com/api/json/v1/1/

## Testing

The application was manually tested on an Android emulator.

Manual tests included:

- Food category display
- Meal list display
- Recipe details and ingredients
- Meal search
- Adding and removing favorites
- Favorites persistence after restarting
- Internet connection error handling
- Retry button
- About dialog

Three automated widget tests were completed:

- Search field display
- Meal name input
- Empty favorites message

All three automated tests passed.

Run the tests using:

```bash
flutter test
```

Check the code using:

```bash
flutter analyze
```

The project was also cloned into a separate folder
from GitHub and successfully tested on an Android emulator.

## Screenshots

### 1. Home Screen

Displays available food categories.

<img src="screenshots/home.png" width="300">

### 2. Meal List Screen

Displays meals from the selected food category.

<img src="screenshots/meals.png" width="300">

### 3. Meal Details Screen

Displays meal information, ingredients and instructions.

<img src="screenshots/details.png" width="300">

### 4. Search Screen

Allows users to search for meals by name.

<img src="screenshots/search.png" width="300">

### 5. Favorites Screen

Displays the user's saved favorite meals.

<img src="screenshots/favorites.png" width="300">

## Optional Extensions

No optional extensions implemented.

## Conclusion

Through this project, I practiced Flutter application
development, API integration, JSON data handling,
navigation, local storage and reusable widgets.

I also learned how to organize project files,
test an application and manage changes using GitHub.