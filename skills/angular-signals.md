# Skill: Angular Signals Patterns

Use this skill when implementing or refactoring local component/service state.

## Preferred primitives

- `signal()` for writable state
- `computed()` for derived values
- `linkedSignal()` for derived + user-overridable state
- `effect()` for side effects only
- `toSignal()` for Observable interop

## Patterns

```ts
readonly query = signal('');
readonly products = signal<Product[]>([]);
readonly filtered = computed(() => {
  const q = this.query().toLowerCase();
  return this.products().filter((p) => p.name.toLowerCase().includes(q));
});
```

```ts
readonly selectedId = linkedSignal(() => this.filtered()[0]?.id ?? null);
```

```ts
readonly user = toSignal(this.userApi.user$, { initialValue: null });
```

## Avoid

❌ Synchronizing one signal into another inside `effect()`.

✅ Prefer `computed()` for deterministic derivation.
