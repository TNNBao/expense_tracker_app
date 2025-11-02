# 💰 Expense Tracker (Local Storage)

A Flutter mini-project to learn local data storage and chart visualization.

---

## 🎯 Goal

Save and visualize daily expenses **offline** using local database.

---

## 🧩 Features

- Add, list, and delete expenses.
- Auto-refresh UI via Hive listeners.
- Visualize daily spending with bar charts.
- Offline-first — no internet required.

---

## 🛠️ Tech Stack

| Purpose             | Package                |
| ------------------- | ---------------------- |
| Local Storage       | `hive`, `hive_flutter` |
| Chart Visualization | `fl_chart`             |
| File Path Access    | `path_provider`        |

---

## 🚀 Run the Project

### 1️⃣ Clone the repository

```bash
git clone https://github.com/TNNBao/expense_tracker_app.git
cd expense_tracker_app
```

### 2️⃣ Install dependencies

```bash
flutter pub get
```

### 3️⃣ Generate Hive adapter

```bash
flutter packages pub run build_runner build
```

### 4️⃣ Run the app

```bash
flutter run
```

Select a device from the list to launch the app.
