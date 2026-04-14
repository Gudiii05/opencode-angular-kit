# Skill: Angular Routing and Lazy Loading

Use this skill when defining app routes and feature route boundaries.

## Rules

1. Prefer lazy routes for feature pages.
2. Keep each feature's routes in `feature.routes.ts`.
3. Use functional guards with `inject()`.
4. Avoid eager imports for route components.

## App routes example

```ts
export const APP_ROUTES: Routes = [
  {
    path: 'admin',
    canActivate: [() => inject(AuthService).isLoggedIn()],
    loadChildren: () => import('./admin/feature/admin.routes').then((m) => m.ADMIN_ROUTES)
  },
  {
    path: 'settings',
    loadComponent: () =>
      import('./settings/feature/settings-page.component').then((m) => m.SettingsPageComponent)
  }
];
```

## Avoid

❌ Importing route components directly at top-level for large features.

✅ Load with `loadComponent` or `loadChildren`.
