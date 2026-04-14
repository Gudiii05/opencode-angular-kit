# opencode-angular-kit

![Version](https://img.shields.io/badge/version-v1.0.0-blue)
![License](https://img.shields.io/badge/license-MIT-green)
![Angular Compatibility](https://img.shields.io/badge/angular-v17%20to%20v21-red)

A focused rule pack for OpenCode that improves Angular code generation quality with modern Angular patterns (signals, standalone defaults, typed forms, lazy routes, and minimal-change debugging), tuned for Angular v20 and v21.

## Quick Install

```bash
curl -fsSL https://raw.githubusercontent.com/opencode-angular-kit/opencode-angular-kit/main/install.sh | bash
```

Optional flags:

```bash
# Copy AGENTS.md into your current project folder too
curl -fsSL https://raw.githubusercontent.com/opencode-angular-kit/opencode-angular-kit/main/install.sh | bash -s -- --local

# Test actions without writing files
curl -fsSL https://raw.githubusercontent.com/opencode-angular-kit/opencode-angular-kit/main/install.sh | bash -s -- --dry-run

# Install from a fork or a different branch
curl -fsSL https://raw.githubusercontent.com/YOUR_ORG/opencode-angular-kit/main/install.sh | bash -s -- --repo YOUR_ORG/opencode-angular-kit --branch main
```

## Before vs After

| Scenario | Before (common LLM output) | After (with this kit) |
| --- | --- | --- |
| Control flow | `*ngIf`, `*ngFor`, `ngSwitch` | `@if`, `@for (...; track item.id)`, `@switch` |
| Component IO | `@Input()` and `@Output()` | `input()`, `output()`, `model()` |
| DI style | `constructor(private api: ApiService)` | `private api = inject(ApiService)` |
| Reactivity | Manual subscription in `ngOnInit` | `toSignal()` or `takeUntilDestroyed(inject(DestroyRef))` |
| Change detection | Default strategy | `ChangeDetectionStrategy.OnPush` |
| Routing | Eager component imports | `loadComponent: () => import(...)` |

## What's Included

| Type | File | Purpose |
| --- | --- | --- |
| Global rules | `AGENTS.md` | Base Angular guidance for project-level instructions |
| OpenCode config | `opencode.json` | References local/global instructions and Angular official guidance |
| Main agent | `agents/angular.md` | Full Angular v20-v21 generation rules |
| Component agent | `agents/angular-component.md` | Focused rules for UI component generation |
| Service agent | `agents/angular-service.md` | Service/data layer patterns with signals and HTTP |
| Debug agent | `agents/angular-debug.md` | Minimal, version-safe bug fixing workflow |
| Skill | `skills/angular-signals.md` | Signal/computed/effect/linkedSignal patterns |
| Skill | `skills/angular-standalone.md` | Standalone-first structure and migration guardrails |
| Skill | `skills/angular-testing.md` | Test strategy for Jest/Vitest + Angular TestBed |
| Skill | `skills/angular-routing.md` | Lazy loading, feature route boundaries, guards |
| Skill | `skills/angular-forms.md` | Typed reactive forms patterns |
| Examples | `examples/*.ts` | Real copyable examples for components/services/routes |

## Usage

Use in OpenCode prompts:

```text
@angular Build a feature with list + detail pages using signals and lazy routes.
@angular-component Create ProductCard with typed input/output and OnPush.
@angular-service Create ProductApiService with error signal and loading state.
@angular-debug Fix this template parse error without changing architecture.
```

Recommended workflow:

1. Start broad with `@angular` for feature scaffolding.
2. Use specialized agents for focused tasks.
3. Use `@angular-debug` for targeted fixes before larger refactors.

## Manual Installation

If you do not want to use scripts:

1. Copy `AGENTS.md` to your project root, or to `~/.config/opencode/AGENTS.md` for global behavior.
2. Copy files from `agents/` to `~/.config/opencode/agents/`.
3. Copy files from `skills/` to `~/.config/opencode/skills/`.
4. Add `opencode.json` to your Angular workspace root.

Example:

```bash
mkdir -p ~/.config/opencode/agents ~/.config/opencode/skills
cp AGENTS.md ~/.config/opencode/AGENTS.md
cp agents/*.md ~/.config/opencode/agents/
cp skills/*.md ~/.config/opencode/skills/
```

## Angular Version Compatibility

| Angular | Supported | Behavior |
| --- | --- | --- |
| v17 | Yes | Applies modern patterns where available, avoids deprecated templates |
| v18 | Yes | Signals + control flow + standalone-first guidance |
| v19 | Yes | Same as v18 with stricter modern defaults |
| v20 | Yes | Full ruleset including standalone defaults and modern APIs |
| v21 | Primary target | Version-aware ruleset with modern APIs and safe fallbacks |

## Known Limitations

1. `httpResource()` behavior can vary across Angular minor releases and tooling presets, so services include fallback guidance.
2. Legacy projects using NgModules may require incremental migration rather than full replacement in one pass.
3. Existing team conventions can intentionally differ from this kit; rules may need local overrides.
4. Generated imports still depend on real project paths and barrel organization.

## Contributing

1. Open an issue with the exact bad output and expected output.
2. Add or refine rules in `AGENTS.md`, `agents/*.md`, or `skills/*.md`.
3. Include at least one concrete ✅/❌ example in each rule change.
4. Keep guidance version-aware and avoid breaking older supported Angular versions.
5. Submit a PR with focused commits and updated examples when needed.

## Spanish Translation

Resumen rapido en espanol:

- Este repositorio mejora como OpenCode genera Angular.
- Prioriza Angular moderno: signals, control flow nativo, standalone, rutas lazy y formularios tipados.
- Incluye agentes especializados para componentes, servicios y debugging.

## License

MIT