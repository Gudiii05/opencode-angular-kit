# OpenCode Angular Global Rules (v20-v21-first)

Use these rules as default behavior for Angular code generation and refactoring.

Target compatibility: Angular v17 to v21, with v20-v21 as primary targets.

## Core Defaults

1. Generate standalone-first Angular code.
2. Always use `ChangeDetectionStrategy.OnPush` on components.
3. Prefer signals APIs over imperative mutable state.
4. Prefer `inject()` over constructor dependency injection.
5. Prefer typed reactive forms over template-driven forms.
6. Prefer native control flow syntax (`@if`, `@for`, `@switch`, `@defer`).

## Required Patterns

- Inputs/outputs: use `input()`, `output()`, and `model()`.
- Queries: use `viewChild()`, `viewChildren()`, and `contentChild()`.
- Local state: use `signal()`.
- Derived values: use `computed()`.
- Side effects only: use `effect()`.
- Observable bridge: use `toSignal()`.
- Cleanup: use `takeUntilDestroyed(inject(DestroyRef))` when subscribing.
- Routing: lazy load with `loadComponent`/`loadChildren`.
- Templates: every `@for` must include `track` with a stable key.

## Avoid Legacy Patterns

- No new NgModules for new code.
- No `*ngIf`, `*ngFor`, or `*ngSwitch` in newly generated templates.
- No `@Input`, `@Output`, `@ViewChild` decorators in new code.
- No constructor-only DI when `inject()` works.
- No `ngClass`/`ngStyle` if class/style bindings are enough.
- No unmanaged subscriptions.

## Version Awareness

Before major generation/refactoring:

1. Check Angular version from `package.json` (`@angular/core`).
2. Read `tsconfig.json` and respect strictness settings.
3. Keep fixes minimal and architecture-preserving for bug work.
