import { Injectable, computed, effect, inject, signal } from '@angular/core';
import { HttpClient, httpResource } from '@angular/common/http';
import { firstValueFrom } from 'rxjs';

export interface TodoDto {
  id: string;
  title: string;
  completed: boolean;
}

@Injectable({ providedIn: 'root' })
export class TodoService {
  private http = inject(HttpClient);
  private readonly apiUrl = '/api/todos';

  readonly error = signal<string | null>(null);
  readonly loading = signal(false);

  private readonly fallbackTodos = signal<TodoDto[]>([]);
  private readonly canUseHttpResource = typeof httpResource === 'function';

  readonly todosResource = httpResource<TodoDto[]>(() => ({
    url: this.apiUrl,
    method: 'GET'
  }));

  readonly todos = computed(() => {
    if (this.canUseHttpResource) {
      return this.todosResource.value() ?? [];
    }
    return this.fallbackTodos();
  });

  readonly openTodos = computed(() => this.todos().filter((todo) => !todo.completed));

  constructor() {
    if (this.canUseHttpResource) {
      effect(() => {
        const resourceError = this.todosResource.error();
        if (resourceError) {
          this.error.set(this.toErrorMessage(resourceError));
        }
      });
    }
  }

  async loadTodos(): Promise<void> {
    this.error.set(null);

    if (this.canUseHttpResource) {
      this.todosResource.reload();
      return;
    }

    this.loading.set(true);
    try {
      const data = await firstValueFrom(this.http.get<TodoDto[]>(this.apiUrl));
      this.fallbackTodos.set(data);
    } catch (error) {
      this.error.set(this.toErrorMessage(error));
    } finally {
      this.loading.set(false);
    }
  }

  async createTodo(title: string): Promise<void> {
    this.error.set(null);

    try {
      const created = await firstValueFrom(
        this.http.post<TodoDto>(this.apiUrl, {
          title,
          completed: false
        })
      );

      if (this.canUseHttpResource) {
        this.todosResource.reload();
      } else {
        this.fallbackTodos.update((prev) => [created, ...prev]);
      }
    } catch (error) {
      this.error.set(this.toErrorMessage(error));
    }
  }

  private toErrorMessage(error: unknown): string {
    return error instanceof Error ? error.message : 'Unexpected API error';
  }
}
