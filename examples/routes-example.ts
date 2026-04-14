import { Injectable, signal } from '@angular/core';
import { Routes, inject } from '@angular/router';

@Injectable({ providedIn: 'root' })
export class AuthService {
  private authenticated = signal(true);

  isLoggedIn(): boolean {
    return this.authenticated();
  }
}

const canActivateAccount = () => inject(AuthService).isLoggedIn();

export const APP_ROUTES: Routes = [
  {
    path: '',
    pathMatch: 'full',
    redirectTo: 'home'
  },
  {
    path: 'home',
    loadComponent: () =>
      import('./home/feature/home-page.component').then((m) => m.HomePageComponent)
  },
  {
    path: 'account',
    canActivate: [canActivateAccount],
    loadChildren: () =>
      import('./account/feature/account.routes').then((m) => m.ACCOUNT_ROUTES)
  },
  {
    path: 'settings',
    loadComponent: () =>
      import('./settings/feature/settings-page.component').then((m) => m.SettingsPageComponent)
  },
  {
    path: '**',
    loadComponent: () =>
      import('./shared/feature/not-found-page.component').then((m) => m.NotFoundPageComponent)
  }
];
