import {
  ChangeDetectionStrategy,
  Component,
  DestroyRef,
  ElementRef,
  computed,
  effect,
  inject,
  input,
  model,
  output,
  signal,
  viewChild
} from '@angular/core';
import { NgOptimizedImage } from '@angular/common';
import { takeUntilDestroyed, toSignal } from '@angular/core/rxjs-interop';
import { RouterLink } from '@angular/router';
import { fromEvent, interval, map, startWith } from 'rxjs';

interface Product {
  id: string;
  name: string;
  price: number;
}

@Component({
  selector: 'app-product-list',
  changeDetection: ChangeDetectionStrategy.OnPush,
  imports: [RouterLink, NgOptimizedImage],
  template: `
    <section class="product-list">
      <header>
        <h2>Products</h2>
        <p>Viewport: {{ viewportWidth() }}px | {{ now() | date:'mediumTime' }}</p>
      </header>

      <label>
        Search
        <input
          type="search"
          [value]="query()"
          (input)="query.set(($any($event.target).value ?? '').trim())"
          placeholder="Type a product name"
        />
      </label>

      @if (filteredProducts().length === 0) {
        <p>No products found.</p>
      } @else {
        <ul #productList>
          @for (product of filteredProducts(); track product.id) {
            <li [class.selected]="selectedId() === product.id">
              <img
                ngSrc="/assets/product-placeholder.webp"
                width="72"
                height="72"
                alt="Product preview"
              />
              <span>{{ product.name }} - {{ product.price | currency }}</span>
              <a [routerLink]="['/products', product.id]">Details</a>
              <button type="button" (click)="selectProduct(product)">Select</button>
            </li>
          }
        </ul>
      }

      @defer (on idle) {
        <aside>
          <h3>Selected product</h3>
          @if (selectedProduct(); as current) {
            <p>{{ current.name }} - {{ current.price | currency }}</p>
          } @else {
            <p>Nothing selected yet.</p>
          }
        </aside>
      }
    </section>
  `
})
export class ProductListComponent {
  products = input.required<Product[]>();
  selectedId = model<string | null>(null);
  selected = output<Product>();

  query = signal('');
  viewportWidth = signal(0);
  productListRef = viewChild<ElementRef<HTMLUListElement>>('productList');

  filteredProducts = computed(() => {
    const normalizedQuery = this.query().toLowerCase();
    return this.products().filter((product) => product.name.toLowerCase().includes(normalizedQuery));
  });

  selectedProduct = computed(() => {
    const currentId = this.selectedId();
    return this.filteredProducts().find((product) => product.id === currentId) ?? null;
  });

  now = toSignal(interval(1000).pipe(map(() => new Date()), startWith(new Date())), {
    initialValue: new Date()
  });

  private destroyRef = inject(DestroyRef);

  constructor() {
    this.viewportWidth.set(window.innerWidth);

    fromEvent(window, 'resize')
      .pipe(takeUntilDestroyed(this.destroyRef))
      .subscribe(() => this.viewportWidth.set(window.innerWidth));

    effect(() => {
      const current = this.selectedProduct();
      if (current) {
        console.debug('[ProductListComponent] selected', current.id);
      }
    });
  }

  selectProduct(product: Product): void {
    this.selectedId.set(product.id);
    this.selected.emit(product);
  }

  scrollToList(): void {
    this.productListRef()?.nativeElement.scrollIntoView({ behavior: 'smooth', block: 'start' });
  }
}
