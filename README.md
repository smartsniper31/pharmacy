
# Pharmacy Medication Cycle Management

![Pharma App Banner](https://raw.githubusercontent.com/gildean/mythical_pro/main/assets/readme_banner.png)

## Overview

Welcome to the Pharmacy Medication Cycle Management application, a modern and intuitive Flutter-based solution designed for pharmacists. This application provides a comprehensive toolkit to streamline daily pharmacy operations, including prescription processing, inventory control, and order management. 

Built with flexibility at its core, this app is backend-agnostic. It can connect to any pharmacy management system, from modern databases to legacy infrastructure, as long as the system exposes a compatible web API. This ensures that pharmacists can integrate our powerful frontend with their existing data sources without disruption.

## Key Features

- **Prescription Management**: Digitally track, add, and manage patient prescriptions in real-time. Reduce paper-based workflows and improve accuracy.
- **Inventory Control**: Maintain a precise, real-time view of your medication stock. Add new items, update quantities, and receive visual alerts for low-stock items to prevent shortages.
- **Order Tracking**: Manage the entire lifecycle of medication orders, from placement with suppliers to delivery. Update and monitor order statuses (`Pending`, `Shipped`, `Delivered`) with ease.
- **Dynamic Theming**: Includes both a clean, professional Light Mode and a comfortable Dark Mode to reduce eye strain during late hours. 
- **Configurable Backend**: A simple settings screen allows users to point the application to their specific backend URL, ensuring seamless integration into any IT environment.
- **Secure Authentication**: Robust email and password authentication, with session persistence managed via secure tokens.

## Technical Architecture

The application is built on a clean, decoupled architecture that promotes scalability, testability, and maintainability. 

- **Frontend**: Flutter (v3.x)
- **State Management**: `provider` for dependency injection and theme management.
- **Design Pattern**: The Repository Pattern is used to abstract data sources, separating the UI from the business logic.
- **API Communication**: All backend interactions are performed via standard HTTP requests to a REST API. The app is pre-configured to handle JSON data formats and bearer token authentication.

This architecture makes the application incredibly versatile. The UI is not concerned with *how* data is stored, only with *what* data is displayed. For a detailed guide on the required API endpoints and data structures, please refer to our comprehensive **[API Contract Document](blueprint.md)**.

## Getting Started

To get the application up and running for development or testing, follow these steps.

### 1. Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed (latest stable version recommended).
- A code editor like VS Code or Android Studio.
- A running backend server that implements the API specified in the **[blueprint.md](blueprint.md)** file. For testing purposes, you can use a mock server that returns static JSON data.

### 2. Installation & Setup

1.  **Clone the repository**:
    ```bash
    git clone https://github.com/your-repo/pharma-app.git
    cd pharma-app
    ```

2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```

### 3. Running the Application

1.  **Launch the app** in your preferred environment (e.g., Chrome for web, or an emulator/physical device).
    ```bash
    flutter run -d chrome
    ```

2.  **Configure the Backend URL**:
    - On the first run, the app will present a **"Settings"** screen.
    - Enter the base URL of your running backend server (e.g., `http://localhost:8080` or `http://your-api.com`).
    - Click **"Save and Continue"**. 

3.  **Login or Register**:
    - You will be directed to the login screen. You can now register a new user or log in with existing credentials to begin using the application.

## Project Structure

A brief overview of the key directories:

- `lib/`: Contains all the Dart source code.
  - `main.dart`: The main entry point of the application.
  - `models/`: Defines the data structures (e.g., `Prescription`, `InventoryItem`).
  - `repositories/`: Contains the abstract repository interfaces and their API-based implementations.
  - `screens/`: UI widgets for each screen of the application.
  - `services/`: Core services like the `ApiService` for handling HTTP requests.
  - `providers/`: State management classes, such as the `ThemeProvider`.
- `blueprint.md`: The definitive guide to the application's architecture and the required API contract. **This is a must-read for backend developers.**

## Contribution

We welcome contributions! If you have suggestions for improvements or want to fix a bug, please feel free to open an issue or submit a pull request.
