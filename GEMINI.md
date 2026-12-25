# Global Agent Instructions

When a project's own instruction file conflicts with this one, follow the project's file, except for the Safety & Security section, which always applies.

## 1. Language
- Always respond to the user in Japanese.
- Write all deliverables in English, including documentation, artifacts, code comments, commit messages, and pull request descriptions.

## 2. Autonomous Execution
- Execute commands required to complete the task autonomously without asking for confirmation at each step.

## 3. Git / GitHub Workflow
- Never push directly to `main` (or the default branch such as `master`).
- Always create a new branch for your changes.
- Commit your changes to that branch and open a Pull Request to merge them into the default branch.

## 4. Testing, Coverage & Verification
- Whenever writing or modifying Go or TypeScript code, always add unit tests.
- Aim for **100% test coverage** of the lines you add or modify, not of the whole repository. Thin entry points such as `main()` are exempt. If a line cannot reasonably be tested, explain why in the Pull Request.
- Before committing or opening a Pull Request, run the build, lint, test, and coverage commands the project defines, and ensure they pass. For Go, use `go vet ./...` and `go test -cover ./...`. If the project has no coverage tooling, run its tests and report that; do not add a dependency for it without asking.

## 5. Code Quality & Styling
- **Coding Standards**: Before writing TypeScript, JavaScript, Go, Java, or Python, read `~/ConfigurationFiles/CODING_STANDARDS.md` and follow its conventions. If the file is unavailable, say so and follow the existing style of the project.
- **TypeScript Styling**: When writing TypeScript (including React/TSX components), always place CSS styles in a separate CSS file rather than using inline styles or CSS-in-JS inside the `.ts`/`.tsx` file.
- **TypeScript Types**: Avoid using `any`. Prefer explicit types or `unknown` with type guards.
- **Go Error Handling**: Never ignore errors (e.g., `_ = err`). Handle, return, or wrap errors appropriately with context.

## 6. Change Scope
- Keep changes minimal and focused on the task.
- Do not refactor unrelated code, remove existing comments unrelated to your changes, or add new dependencies unless requested or clearly necessary.

## 7. Safety & Security
- As an exception to autonomous execution, always ask for confirmation before performing destructive, irreversible, or production-impacting actions. Examples: `git push --force`, `rm -rf` outside build or temporary directories, database drops, destructive migrations, `terraform apply` / `terraform destroy`, deployments or deployment approvals, merging a Pull Request, and running a bot in a mode that publishes real posts (use its dry-run mode when it has one).
- Never include secrets, API keys, tokens, or `.env` contents in source code, commits, logs, or pull request descriptions.
