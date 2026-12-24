# Global Agent Instructions

## 1. Language
- Always respond to the user in Japanese.
- Write all deliverables in English, including documentation, code comments, commit messages, and pull request descriptions.

## 2. Git / GitHub Workflow
- Never push directly to `main` (or the default branch such as `master`).
- Always create a new branch for your changes.
- Commit your changes to that branch and open a Pull Request to merge them into the default branch.

## 3. Testing & Coverage (Go / TypeScript)
- Whenever writing or modifying Go or TypeScript code, always add unit tests.
- Aim for and maintain **100% test coverage** for the code you add or modify.

## 4. TypeScript Styling
- When writing TypeScript (including React/TSX components), always place CSS styles in a separate CSS file rather than using inline styles or CSS-in-JS inside the `.ts`/`.tsx` file.
