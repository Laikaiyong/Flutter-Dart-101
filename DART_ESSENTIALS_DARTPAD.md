# Dart Essentials (DartPad Teaching Guide)

Use this guide while coding live in [DartPad](https://dartpad.dev/).

## How To Use This In Class

1. Open [https://dartpad.dev/](https://dartpad.dev/).
2. Select **Dart** mode (not Flutter UI mode) for core language practice.
3. Paste one section at a time.
4. Ask learners to predict output before pressing **Run**.

## 1) Variables And Types

```dart
void main() {
  var name = 'Ava';         // type inferred as String
  int age = 21;             // explicit type
  final city = 'Kuala Lumpur'; // set once
  const pi = 3.14159;       // compile-time constant

  print('$name is $age and lives in $city');
  print('Pi = $pi');
}
```

## 2) Strings And Interpolation

```dart
void main() {
  var topic = 'Dart';
  var level = 'beginner';
  print('Learning $topic at $level level');
  print('Upper: ${topic.toUpperCase()}');
}
```

## 3) If/Else And Switch

```dart
void main() {
  int score = 78;

  if (score >= 90) {
    print('Grade A');
  } else if (score >= 75) {
    print('Grade B');
  } else {
    print('Keep practicing');
  }

  String mood = 'focused';
  switch (mood) {
    case 'focused':
      print('Deep work mode');
      break;
    case 'tired':
      print('Take a short break');
      break;
    default:
      print('Start with one small task');
  }
}
```

## 4) Loops

```dart
void main() {
  for (var i = 1; i <= 5; i++) {
    print('for loop: $i');
  }

  var items = ['Text', 'Row', 'Column'];
  for (final item in items) {
    print('for-in: $item');
  }

  var n = 3;
  while (n > 0) {
    print('while: $n');
    n--;
  }
}
```

## 5) Collections (List, Set, Map)

```dart
void main() {
  var list = [2, 4, 6, 6];
  var set = {2, 4, 6, 6}; // duplicates removed
  var map = {'name': 'Mia', 'role': 'Student'};

  print('List: $list');
  print('Set: $set');
  print('Map: $map');

  var doubled = list.map((n) => n * 2).toList();
  var evenOnly = list.where((n) => n.isEven).toList();
  var sum = list.fold<int>(0, (total, n) => total + n);

  print('Doubled: $doubled');
  print('Even only: $evenOnly');
  print('Sum: $sum');
}
```

## 6) Functions

```dart
int add(int a, int b) {
  return a + b;
}

String badge(int score) => score >= 80 ? 'Gold' : 'Silver';

void main() {
  print(add(10, 5));
  print(badge(88));
}
```

## 7) Null Safety Basics

```dart
void main() {
  String? nickname; // nullable
  print(nickname);  // null

  nickname = 'CodeStar';
  print(nickname.length); // safe now

  String? maybeName;
  print(maybeName?.toUpperCase()); // null-aware call

  var finalName = maybeName ?? 'Guest'; // fallback value
  print(finalName);
}
```

## 8) Classes And Objects

```dart
class Student {
  Student(this.name, this.score);

  final String name;
  int score;

  bool get passed => score >= 50;

  void updateScore(int value) {
    score = value;
  }
}

void main() {
  final s = Student('Jay', 45);
  print('${s.name} passed: ${s.passed}');

  s.updateScore(72);
  print('${s.name} passed: ${s.passed}');
}
```

## 9) Future And Async/Await (Essential Intro)

```dart
Future<String> fetchLesson() async {
  await Future.delayed(Duration(milliseconds: 600));
  return 'Lesson loaded';
}

Future<void> main() async {
  print('Loading...');
  final result = await fetchLesson();
  print(result);
}
```

## 10) Mini Practice Tasks (For Students)

1. Write a function `isAdult(int age)` that returns `true` if age >= 18.
2. Create a list of numbers and print only odd numbers.
3. Build a map for a user profile and print each key/value.
4. Create a `Task` class with `title` and `done` fields.
5. Simulate a delayed API call using `Future.delayed`.
