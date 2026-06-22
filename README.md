# Task Tracker App

A clean, scalable, and maintainable Task Tracker application built with Flutter. This project is developed to demonstrate strong Flutter fundamentals, including architecture design, state management, asynchronous handling, and offline support.

## How to Run the Project

This project is designed for a frictionless review experience. You do not need to set up any external database, Docker, or local backend server. The app uses an in-memory Mock API combined with Local Storage.

1. Ensure you have Flutter SDK installed (version >=3.0.0).
2. Clone this repository.
3. Fetch dependencies by running the following command in your terminal:

   flutter pub get

4. Run the app on your preferred emulator or physical device:

   flutter run

## Architecture Explanation

This project implements a simplified Feature-First Clean Architecture. The codebase is separated into distinct layers to ensure high scalability and maintainability:

* Domain Layer (lib/features/task/domain): The core business logic. It contains pure Dart entities (`TaskEntity`) and abstract repository contracts. It is completely independent of Flutter or any external libraries.
* Data Layer (lib/features/task/data): Handles data operations. It implements the repository contract, serializes data via Models (`TaskModel`), and orchestrates data flow between the Remote Data Source (Mock API) and Local Data Source (Hive).
* Presentation Layer (lib/features/task/presentation): The UI layer. It strictly handles rendering the widgets and listening to state changes provided by the State Management, with zero business logic mixed into the UI code.

## State Management Explanation

I chose Provider for the state management in this application.

* Why Provider? For an application of this scope (CRUD operations), Provider strikes the perfect balance between simplicity and power. It eliminates the heavy boilerplate often associated with Bloc/Riverpod, while still providing robust reactivity and excellent separation of concerns.
* Implementation: The `TaskProvider` holds the single source of truth for the UI. It comprehensively handles all possible UI states gracefully: Loading, Loaded, Error, and Empty State, ensuring a smooth User Experience.

## Key Technical Decisions & Approaches

1. Mock API Strategy: Instead of building a simple Node/Golang backend that requires local setup from the reviewer, I implemented a Mock API (`TaskRemoteDataSource`). It deliberately simulates network latency and asynchronous flow, allowing the app to demonstrate proper loading states without the hassle of configuring a local server environment.
2. Offline-First Support (Bonus Point): I integrated `hive_ce` for local caching. Whenever the app successfully fetches or creates data, it mirrors it to local storage. If a network failure occurs, the repository automatically falls back to the cached data, demonstrating strong error handling.
3. Declarative Routing (GoRouter): Migrated from standard imperative navigation to `go_router` to demonstrate scalability awareness, preparing the app for potential deep-linking and web integration.
4. Dependency Injection (GetIt): Used `get_it` as a Service Locator to decouple classes. The Presentation layer doesn't know how the Repository is built, and the Repository doesn't know how the Data Sources are constructed.
5. Strict Linter: Implemented strict `analysis_options.yaml` to ensure high code readability and consistency across the project.