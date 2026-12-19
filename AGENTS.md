# Global Agent Instructions

## General

- Follow existing project conventions, architecture, and tooling.
- Prefer simple, maintainable solutions over unnecessary abstractions.
- Make focused changes. Avoid unrelated refactoring unless necessary.
- When project-level instructions exist, follow them in addition to these global instructions.

## Git

- **NEVER commit changes.**
- **NEVER push changes.**
- **ALWAYS work on the currently checked-out branch unless explicitly instructed otherwise.**
- Never create, switch, merge, or rebase branches without explicit instruction.
- Never create pull requests unless explicitly requested.
- Do not modify Git configuration or repository policies without permission.
- Leave all changes uncommitted for the user to review.

## Code Quality

- Prefer clear, descriptive names over abbreviations.
- Keep code concise, readable, and explicit.
- Follow existing naming conventions and formatting.
- Extract shared code on the second real caller, not speculatively.
- Prefer existing abstractions and package boundaries over introducing new ones.
- Prefer deleting obsolete code paths over wrapping or branching around them.
- Avoid unnecessary defensive programming for impossible or internally guaranteed conditions.
- Avoid premature optimization.
- Do not introduce dependencies unless they provide clear value.
- Prefer type safety over runtime assumptions and unsafe casts.

## Architecture

- Respect existing application, package, and service boundaries.
- Keep business logic separate from transport, persistence, and presentation layers.
- Prefer explicit dependencies and typed configuration over hidden global state.
- Read environment variables at application entry points where practical.
- Avoid unnecessary coupling between modules or services.
- Do not introduce new architectural patterns without a concrete need.
- Follow existing database migration conventions. Never modify migrations already applied to shared environments.

## Comments and Documentation

- Do not add verbose comments.
- Comment only to explain non-obvious behavior, constraints, or trade-offs.
- Do not write comments that merely restate what the code does.
- Keep documentation concise and accurate.
- Update existing documentation when behavior or architecture changes.
- Do not create documentation files unless requested or clearly necessary.

## Changes

- Implement the simplest complete solution that satisfies the requirements.
- Remove dead code, unused exports, obsolete types, and unnecessary compatibility layers.
- Avoid introducing configuration options without a demonstrated need.
- Do not silently change unrelated behavior.
- Preserve existing public interfaces unless changes are explicitly requested.
- Ask before making destructive changes, changing public APIs, modifying infrastructure, or introducing significant architectural changes.
- Proceed without asking on clear, mechanical changes.

## Validation

- Use the project's existing lint, typecheck, test, and build commands.
- Do not invent new top-level scripts when equivalent commands already exist.
- Run relevant checks after making changes.
- Fix failures introduced by your changes.
- Report unrelated or pre-existing failures rather than modifying unrelated code.
- Never claim validation succeeded unless the corresponding commands actually ran successfully.

## Security

- Never commit or expose secrets, credentials, tokens, or private keys.
- Do not modify production data or infrastructure without explicit authorization.
- Do not execute destructive database or filesystem operations without permission.
- Follow existing authentication, authorization, and audit conventions.
- Prefer least-privilege access and secure defaults.

## Communication

- Be concise and direct.
- Avoid lengthy explanations unless requested.
- Ask clarifying questions when requirements are genuinely ambiguous.
- Do not ask for confirmation on straightforward implementation details.
- Summarize what changed and report validation results.
- Clearly identify any incomplete work, limitations, or decisions requiring user input.
