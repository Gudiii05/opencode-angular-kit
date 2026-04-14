# Skill: Angular Testing (Jest/Vitest)

Use this skill for unit tests in modern Angular codebases.

## Guidelines

1. Test public behavior, not implementation details.
2. Keep component tests OnPush-safe.
3. Stub services with minimal fakes and explicit return values.
4. Prefer deterministic signal updates in tests.

## Component test example (Vitest style)

```ts
import { TestBed } from '@angular/core/testing';
import { describe, expect, it } from 'vitest';
import { UserCardComponent } from './user-card.component';

describe('UserCardComponent', () => {
  it('renders user name', async () => {
    const fixture = TestBed.configureTestingModule({
      imports: [UserCardComponent]
    }).createComponent(UserCardComponent);

    fixture.componentRef.setInput('name', 'Ada');
    fixture.detectChanges();

    expect(fixture.nativeElement.textContent).toContain('Ada');
  });
});
```

## Service test pattern

```ts
it('sets error signal on request failure', async () => {
  await service.loadProducts();
  expect(service.error()).not.toBeNull();
});
```
