# Ember + DaisyUI + Vite Boilerplate

## Purpose

This is a **boilerplate/starter application** for building modern web apps with Ember.js, DaisyUI, and TailwindCSS v4. AI assistants often struggle with the initial setup of these latest frontend frameworks together, so this repo provides a working, pre-configured starting point.

## Tech Stack (Current Versions)

| Technology  | Version | Purpose                             |
| ----------- | ------- | ----------------------------------- |
| Ember.js    | 6.11.0  | Frontend framework (Octane edition) |
| Ember CLI   | 6.11.0  | Build tooling and generators        |
| Vite        | 7.x     | Build tool and dev server           |
| TailwindCSS | 4.x     | Utility-first CSS framework         |
| DaisyUI     | 5.x     | Tailwind component library          |
| TypeScript  | 5.9.x   | Type safety                         |
| Embroider   | 4.x     | Modern Ember build system           |

## Project Structure

```
app/
├── components/          # Glimmer components (.gts files)
│   ├── navbar.gts       # Navigation bar with theme switcher
│   └── theme-switcher.gts  # DaisyUI theme selector (32 themes)
├── templates/           # Route templates (.gts files)
│   ├── application.gts  # Root template with navbar
│   └── index.gts        # Homepage with hero section
├── styles.css           # TailwindCSS + DaisyUI config
├── router.ts            # Route definitions
├── utils/               # Helper utilities
│   └── eq.ts            # Equality helper for templates
└── config/              # App configuration
config/
├── environment.js       # Environment-specific config
└── targets.js           # Browser targets
tests/                   # QUnit test files
```

## Key Patterns

### Component Format (.gts)

This project uses Glimmer template syntax (`.gts` files) which combines TypeScript and templates:

```gts
import Component from '@glimmer/component';
import { tracked } from '@glimmer/tracking';

export default class MyComponent extends Component {
  @tracked myState = 'initial';

  <template>
    <div class='btn btn-primary'>{{this.myState}}</div>
  </template>
}
```

### TailwindCSS v4 + DaisyUI Configuration

TailwindCSS v4 uses CSS-based configuration. See `app/styles.css`:

```css
@import 'tailwindcss';
@plugin "daisyui" {
  themes:
    sunset --default,
    light,
    dark,
    /* ... */;
}
```

### Safari Compatibility

DaisyUI dropdowns require special handling for Safari due to a CSS focus bug. Use `div` with `tabindex="0"` and `role="button"` instead of `<button>` elements:

```gts
<!-- ❌ Doesn't work in Safari -->
<button class="btn">Dropdown</button>

<!-- ✅ Works in all browsers -->
<div tabindex="0" role="button" class="btn">Dropdown</div>
```

## Common Commands

```bash
pnpm start          # Start dev server (Vite HMR at localhost:4200)
pnpm build          # Production build
pnpm test           # Run tests
pnpm lint           # Run all linters (JS, CSS, templates, types)
pnpm lint:fix       # Auto-fix linting issues
pnpm format         # Format with Prettier
```

## Adding New Features

### New Route

```bash
pnpm ember generate route my-route
```

This creates `app/routes/my-route.ts` and `app/templates/my-route.gts`

### New Component

```bash
pnpm ember generate component my-component
```

Creates `app/components/my-component.gts`

## AI-Specific Notes

### Common Setup Challenges This Boilerplate Solves

1. **TailwindCSS v4 + Ember integration** - Uses `@tailwindcss/vite` plugin correctly configured in `vite.config.mjs`
2. **DaisyUI v5 plugin syntax** - CSS-based `@plugin` directive (not JS config)
3. **Embroider + Vite configuration** - Properly configured `@embroider/vite` with babel
4. **TypeScript + Glimmer** - `@glint/template` and `@ember/app-tsconfig` v2 configured
5. **ESLint v9 flat config** - Modern ESLint with `babel-plugin-ember-template-compilation` v4 async compatibility

### When Extending This Boilerplate

- **Vite handles HMR** - Don't manually restart the dev server after changes
- **Use DaisyUI classes** - Prefer `btn`, `card`, `hero`, etc. over raw Tailwind for consistent theming
- **Theme switching** - Already implemented via `data-theme` attribute on `<html>`
- **Tracked properties** - Use `@tracked` decorator for reactive state

### Testing

- Uses QUnit + `@ember/test-helpers`
- Test files go in `tests/` directory
- Run with `pnpm test` (builds first, then runs tests)

## Deprecation Notes

- Legacy `ember-template-compiler.js AMD bundle` warning will appear - this is informational and will be addressed before Ember 7.0

## Repository

This boilerplate is maintained and kept up-to-date with the latest stable versions of all dependencies.
