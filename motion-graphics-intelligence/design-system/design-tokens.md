# Design Tokens

## Canvas

| Token | Value |
|---|---|
| `--canvas-master` | `1920x1080` |
| `--canvas-aspect` | `16 / 9` |
| `--safe-margin-x` | `96px` |
| `--safe-margin-y` | `54px` |

## Spacing scale

`4, 8, 12, 16, 24, 32, 48, 64, 96`

| Token | Value |
|---|---|
| `--space-1` | `4px` |
| `--space-2` | `8px` |
| `--space-3` | `12px` |
| `--space-4` | `16px` |
| `--space-6` | `24px` |
| `--space-8` | `32px` |
| `--space-12` | `48px` |
| `--space-16` | `64px` |

## Grid

- 12-column logical grid
- Shared left/right anchors
- 24px content gutters
- 96px outer safe region
- One reading direction

## Lines

- Fine: 1px
- Technical: 2px
- Emphasis: 3–4px
- Corner radius: 0–8px; prefer low-radius technical surfaces

## States

Every component must define normal, active, complete, warning and disabled states when applicable.
