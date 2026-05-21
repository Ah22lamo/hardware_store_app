# TODO - Fix Excel import, image/rows parsing, and currency scoping

- [ ] Step 1: Refactor `lib/screens/excel_upload_screen.dart`
  - [ ] Use `sheet.usedRange` to determine rows/columns to parse (fix “only part of rows”).
  - [ ] Treat first row as header and start parsing data from row 2.
  - [ ] Extract images from syncfusion `sheet.pictures` and map each picture to its row.
  - [ ] Render a dedicated “image column” (column 1 in output) and keep all cell values for that row under the same row.
  - [ ] Fix/replace broken base64 image line and prevent unnecessary trimming that causes row loss.

- [ ] Step 2: Scope currency to Excel import results only
  - [ ] Update SQLite schema in `lib/services/local_db_service.dart` to add `currency` column for `debts`.
  - [ ] Update `lib/models/debt_model.dart` to include `currency` field.
  - [ ] Update `lib/screens/debts_list_screen.dart` to format amounts using debt.currency (not global AuthService currency).
  - [ ] Update `lib/screens/add_debt_screen.dart` to set default currency SAR for manual adds.

- [ ] Step 3: Run Flutter analyze / tests (if available)
  - [ ] `flutter analyze`
  - [ ] Basic manual check: import sample Excel and verify images+rows+header handling.

