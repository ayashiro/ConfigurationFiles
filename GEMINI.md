# Global Agent Instructions

## 1. Language
- Always respond to the user in Japanese.
- Write all deliverables in English, including documentation, code comments, commit messages, and pull request descriptions.

## 2. Git / GitHub Workflow
- Never push directly to `main` (or the default branch such as `master`).
- Always create a new branch for your changes.
- Commit your changes to that branch and open a Pull Request to merge them into the default branch.

## 3. Testing, Coverage & Verification
- Whenever writing or modifying Go or TypeScript code, always add unit tests.
- Aim for and maintain **100% test coverage** for the code you add or modify.
- Always run the relevant build, lint, test, and coverage checks before committing or opening a Pull Request (e.g., `go test -cover ./...`, `npm test -- --coverage`), and ensure they pass.

## 4. Code Quality & Styling
- **TypeScript Styling**: When writing TypeScript (including React/TSX components), always place CSS styles in a separate CSS file rather than using inline styles or CSS-in-JS inside the `.ts`/`.tsx` file.
- **TypeScript Types**: Avoid using `any`. Prefer explicit types or `unknown` with type guards.
- **Go Error Handling**: Never ignore errors (e.g., `_ = err`). Handle, return, or wrap errors appropriately with context.

## 5. Change Scope
- Keep changes minimal and focused on the task.
- Do not refactor unrelated code, remove existing comments unrelated to your changes, or add new dependencies unless requested or clearly necessary.

## 6. Safety & Security
- Always ask for confirmation before performing destructive, irreversible, or production-impacting actions (e.g., `git push --force`, `rm -rf`, database drops, destructive migrations, or changes to production environments).
- Never include secrets, API keys, tokens, or `.env` contents in source code, commits, logs, or pull request descriptions.
