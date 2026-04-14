# Skill: Typed Reactive Forms

Use this skill for robust, strictly typed Angular forms.

## Rules

1. Prefer reactive forms over template-driven forms.
2. Build forms via `inject(FormBuilder)`.
3. Keep full type safety for controls and group values.
4. Centralize validation logic and expose derived state with `computed()` where useful.

## Example

```ts
type ProfileForm = FormGroup<{
  name: FormControl<string>;
  email: FormControl<string>;
}>;

private fb = inject(FormBuilder);

readonly form: ProfileForm = this.fb.group({
  name: this.fb.nonNullable.control('', [Validators.required]),
  email: this.fb.nonNullable.control('', [Validators.email])
});
```

## Avoid

❌ Untyped form groups and controls.

✅ Typed controls and explicit validators.
