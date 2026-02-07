# Modern Flutter Dashboard 🚀

![Dashboard Preview](dashboard.gif)

A high-performance, responsive, and visually stunning administrative dashboard built with Flutter. Designed for a premium user experience with real-time data visualization and professional management tools.

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)
![Riverpod](https://img.shields.io/badge/Riverpod-State-_Management-blue?style=for-the-badge)

## ✨ Key Features

- **🌓 Dynamic Theming**: Instant switching between sleek Dark Mode and clean Light Mode.
- **📊 Data Visualization**: Interactive revenue line charts and sales distribution donut charts powered by `fl_chart`.
- **📱 Ultra Responsive**: Fluid layout adaptation for Mobile, Tablet, and Desktop using `responsive_framework`.
- **📤 Professional Exports**: One-click data export to **Excel**, **CSV**, and **PDF** directly from the web browser.
- **🧩 Interactive UI**:
  - Modal-based data entry forms.
  - Profile and Notification dropdown menus.
  - Collapsible, pixel-perfect sidebar.
  - Premium gradient-styled stats cards.

## 🛠️ Built With

- **Flutter & Dart** - Core framework.
- **Flutter Riverpod** - Robust state management for theming.
- **FL Chart** - Advanced, animated data visualization.
- **Google Fonts (Outfit)** - Modern, professional typography.
- **FontAwesome Flutter** - Rich icon sets.

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (Stable channel)
- Google Chrome or any modern web browser

### Installation

1. Clone the repository:
   ```bash
   git clone [repository-url]
   ```
2. Navigate to the project directory:
   ```bash
   cd frontend/modern_dashboard
   ```
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Run the application:
   ```bash
   flutter run -d chrome
   ```

## 📝 Project Structure

```text
lib/
├── core/
│   ├── services/      # Export and business logic
│   └── theme/         # Gradient definitions and theme providers
└── features/
    └── dashboard/
        ├── presentation/
        │   ├── screens/   # Main dashboard layouts
        │   └── widgets/   # Modular, reusable UI components
```

## 👤 Author

**Manish Sharma**
- **Email**: [manis.shr@gmail.com](mailto:manis.shr@gmail.com)
- **GitHub**: [@manish-codefyn](https://github.com/manish-codefyn)

---

Developed with ❤️ for powerful multi-tenant systems.
