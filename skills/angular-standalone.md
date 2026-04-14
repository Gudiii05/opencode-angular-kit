# Skill: Standalone-First Angular

Use this skill for new features and gradual migration away from NgModules.

## Rules

1. New components should be standalone-first.
2. In Angular v20/v21-first code, avoid explicit `standalone: true` unless project convention requires it.
3. Import only what the template uses.
4. Do not add `CommonModule` by default for native control flow blocks.

## Example

```ts
@Component({
  selector: 'app-dashboard-page',
  changeDetection: ChangeDetectionStrategy.OnPush,
  imports: [RouterLink],
  template: `
    <h1>Dashboard</h1>
    <a routerLink="/settings">Settings</a>
  `
})
export class DashboardPageComponent {}
```

## Bootstrapping

```ts
bootstrapApplication(AppComponent, appConfig);
```
