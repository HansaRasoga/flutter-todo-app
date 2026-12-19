# To-Do App (Flutter)



A mobile To-Do application built with Flutter as part of **Module 02: UI Development \& Navigation** of my internship with Codomax Digital Solutions.



## Features

- Add tasks with a title and category (Personal, Work, Study, Shopping)

- Delete tasks by swiping or with the delete icon, with an **Undo** option

- Mark tasks as done, with a live progress card

- Filter tasks by category

- Form validation (empty and too-short titles are rejected)

- Multi-screen navigation using named routes



## UI Components Used

Buttons (FilledButton, FloatingActionButton), form inputs (TextFormField, DropdownButtonFormField), list views (ListView.builder), cards, chips, snackbars, and image assets.



## Screenshots

| Empty state | Add task | Validation |

|---|---|---|

| ![Empty](screenshots/01-empty-state.jpg) | ![Add](screenshots/02-add-task-form.jpg) | ![Validation](screenshots/03-validation-error.jpg) |



| Task list | Category filter | Delete + undo |

|---|---|---|

| ![List](screenshots/04-task-list.jpg) | ![Filter](screenshots/05-category-filter.jpg) | ![Undo](screenshots/06-delete-undo.jpg) |



| Completed task | Tests passing |

|---|---|

| ![Done](screenshots/07-task-completed.jpg) | ![Tests](screenshots/08-flutter-test-pass.png) |



## Project Structure

```



assets/                        # Image assets

lib/

â”œâ”€â”€ main.dart                  # App entry, theme, routes

â”œâ”€â”€ models/task.dart           # Task model + category colors/icons

â””â”€â”€ screens/

&#x20;   â”œâ”€â”€ home_screen.dart       # Task list, filters, progress card

&#x20;   â””â”€â”€ add_task_screen.dart   # Add task form with validation

screenshots/                   # Test screenshots

test/                          # Widget test

```



## Run Locally

```bash

flutter pub get

flutter run

```



## Tech

Flutter, Dart



## Author

Thuiyahannadige Hansa Rasoga Fernando â€” https://www.linkedin.com/in/hansa-rasoga-3a35102a9/



