# Coding Standards

Conventions for Go, TypeScript, JavaScript, Python, and Java. Read the Common section and the section for the language you are writing.

**Precedence:** a project's own instruction file and tool configuration (formatter, linter, compiler) come first, then this file, then the referenced style guide. In existing files, match the surrounding style instead of reformatting unrelated code.

Rules about workflow, test coverage, and safety live in `GEMINI.md` and are not repeated here.

## Common

- **Readability first**: Prefer clear code over short or clever code.
- **Naming**: Use names that state the role. Avoid unclear abbreviations; conventional ones such as `id`, `url`, and `ctx` are fine. Include the unit when a type does not carry it (`timeoutMs`, `sizeBytes`).
- **Single responsibility**: Keep functions and modules focused on one job. Use guard clauses to keep nesting shallow.
- **Comments**: Explain why, not what. Do not leave commented-out code. Give each `TODO` a reason or an issue link.
- **Errors**: Never swallow an error. Handle it, or pass it on with context. Log or return an error, not both.
- **Constants**: Name magic numbers and strings that carry meaning.
- **Boundaries**: Validate external input (HTTP, environment variables, files, LLM output) where it enters the program. Load configuration once at startup and fail early when it is invalid.
- **Network calls**: Always set a timeout. Retry only temporary failures, with a limit and backoff, and only when repeating the operation is safe.
- **Time**: Store and transmit timestamps in UTC. Convert to an explicitly named time zone only for display or calendar logic.
- **Logging**: Use structured logs in services. Never log secrets, tokens, or personal data.
- **Dependencies**: Prefer the standard library. Commit lock files.
- **Tests**: Test behavior rather than implementation. Cover error paths and boundary values. Tests must not depend on the real network, the current time, or execution order.

## Go

Base: [Effective Go](https://go.dev/doc/effective_go) and the [Google Go Style Guide](https://google.github.io/styleguide/go/).
Checks: `gofmt -l .` (must print nothing), `go vet ./...`, `go test ./...`.

- **Names**: Use `MixedCaps`, keep initialisms in one case (`userID`, `HTTPClient`), and use short lowercase package names. Avoid `util` and `common`. Use the same one or two letter receiver name on every method of a type.
- **Errors**: Wrap with `fmt.Errorf("fetch feed: %w", err)`. Compare with `errors.Is` / `errors.As`, never by message text. Start messages in lowercase without final punctuation. Do not use `panic` for ordinary errors.
- **Exiting**: Call `os.Exit` or `log.Fatal` only from `main`, because they skip deferred calls.
- **Context**: Pass `ctx context.Context` as the first parameter. Do not store it in a struct.
- **Interfaces**: Define small interfaces in the package that uses them. Accept interfaces and return concrete types.
- **Concurrency**: Every goroutine needs a clear way to end. Run `go test -race ./...` when changing concurrent code.
- **Resources**: Close with `defer` right after a successful open, and check the error from `Close` when writing data.
- **Logging**: Use `log/slog` with key-value attributes.
- **Layout**: Keep `cmd/<name>` thin and put logic in `internal/`.
- **Doc comments**: Start the comment on each exported identifier with its name.
- **Tests**: Use the standard `testing` package, table-driven cases with `t.Run`, and `httptest` for HTTP.

```go
item, err := client.Fetch(ctx, id)
if err != nil {
	return fmt.Errorf("fetch item %q: %w", id, err)
}
```

## TypeScript

Base: [Google TypeScript Style Guide](https://google.github.io/styleguide/tsguide.html).
Checks: the project's type check, test, and build scripts.

- **Compiler**: Enable `strict` and `noUncheckedIndexedAccess`. Do not weaken compiler options to make code pass.
- **Types**: Do not use `any`; use `unknown` and narrow it. Avoid `as` and `!`. When one is unavoidable, explain why it is safe. Give exported functions explicit return types.
- **Suppressions**: Do not use `@ts-ignore`. Use `@ts-expect-error` with a reason.
- **Modeling**: Use `interface` for object shapes and `type` for unions. Prefer string literal unions to `enum`, and discriminated unions to groups of optional fields.
- **Names**: `camelCase` for values, `PascalCase` for types and classes, `UPPER_SNAKE_CASE` for module-level constants, and `kebab-case` for file names (unlike the base guide, to match existing projects).
- **Modules**: Use named exports unless a tool requires a default export, and `import type` for type-only imports.
- **Values**: Use `const` by default and never `var`. Use `===`. Use `??` for defaults when `0`, `""`, or `false` is valid.
- **Async**: Prefer `async` / `await`. Do not leave a promise unhandled. Use `Promise.all` for independent work.
- **Errors**: Throw `Error` or a subclass. Check `response.ok` after `fetch`, which does not reject on HTTP error statuses.
- **Styling**: Put CSS in separate `.css` files. Never insert untrusted data as raw HTML.

```ts
function isEdition(value: unknown): value is { editionId: string } {
  return (
    typeof value === "object" &&
    value !== null &&
    "editionId" in value &&
    typeof value.editionId === "string"
  );
}
```

## JavaScript

Follow the TypeScript section except for its type syntax, and also:

- Write new application code in TypeScript. Use JavaScript for small scripts, tool configuration, and projects already written in it.
- Use ES modules in new code. Follow the existing module system in older projects.
- Describe exported functions with JSDoc types, and add `// @ts-check` where the project supports it.

## Python

Base: [PEP 8](https://peps.python.org/pep-0008/) and [PEP 257](https://peps.python.org/pep-0257/).
Checks for new projects: `ruff format --check .`, `ruff check .`, `mypy --strict .`, `pytest`. In existing projects, use the tools already configured.

- **Names**: `snake_case` for functions and variables, `PascalCase` for classes, and `UPPER_SNAKE_CASE` for constants.
- **Types**: Annotate every function signature. Use built-in generics (`list[str]`) and `X | None`. Avoid `Any`.
- **Data**: Use `dataclass` for structured values instead of loose dictionaries. Never use a mutable default argument.
- **Errors**: Catch specific exceptions, never a bare `except:`. Keep the cause with `raise ... from err`. Do not use `assert` for runtime validation, because `python -O` removes it.
- **Resources**: Use `with` for files, locks, and connections. Use `pathlib` for paths and pass `encoding="utf-8"` for text files.
- **Time**: Use timezone-aware values such as `datetime.now(timezone.utc)`.
- **Logging**: Use `logging` in applications and keep `print` for command-line output.
- **Entry points**: Put script logic in `main()` behind `if __name__ == "__main__":`.
- **Environment**: Use a virtual environment for each project and declare dependencies in `pyproject.toml`.

```python
try:
    text = path.read_text(encoding="utf-8")
except OSError as err:
    raise ConfigError(f"cannot read config: {path}") from err
```

## Java

Base: [Google Java Style Guide](https://google.github.io/styleguide/javaguide.html), formatted with `google-java-format` in new projects.
Checks: the project's Maven or Gradle `verify` / `check` task, through the wrapper when there is one.

- **Names**: `UpperCamelCase` for types, `lowerCamelCase` for methods and fields, and `UPPER_SNAKE_CASE` for constants. Do not use wildcard imports.
- **Immutability**: Make fields `final` where possible. Use `record` for plain data and return unmodifiable collections.
- **Null**: Return `Optional` when a result may be absent. Do not use `Optional` for fields or parameters. Return empty collections instead of `null`.
- **Errors**: Catch specific exceptions and keep the cause when wrapping. After catching `InterruptedException`, rethrow it or call `Thread.currentThread().interrupt()`.
- **Resources**: Use try-with-resources for every `AutoCloseable`.
- **Dependencies**: Use constructor injection, not field injection.
- **Values**: Compare objects with `equals`. Use `java.time` instead of `Date` and `Calendar`, and `BigDecimal` for money.
- **Streams**: Use them for simple transformations without side effects. Otherwise write a loop.
- **Logging**: Use SLF4J with placeholders in applications, not `System.out`.
- **Tests**: Use JUnit 5 or later for new tests.

```java
try (var reader = Files.newBufferedReader(path)) {
  return parse(reader);
} catch (IOException e) {
  throw new ConfigException("cannot read config: " + path, e);
}
```
