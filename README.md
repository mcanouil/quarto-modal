# Modal Extension For Quarto

`modal` is an extension for Quarto that builds Bootstrap modals from a div and a shortcode, so the dialog and its content stay markdown.

Modals are only available for HTML formats that carry Bootstrap.

## Installation

```bash
quarto add mcanouil/quarto-modal@1.6.3
```

This will install the extension under the `_extensions` subdirectory.

If you're using version control, you will want to check in this directory.

## Turning the extension off

Set `enabled: false` under `extensions.modal` in the front matter of a page.
The extension then leaves that page unchanged.
The `modal` shortcode returns nothing, and no div becomes a dialog.

```yaml
extensions:
  modal:
    enabled: false
```

## Documentation

The full documentation lives at <https://m.canouil.dev/quarto-modal/>: every dialog option, the button and link forms, the accessibility attributes, and modals you can open.

[`example.qmd`](example.qmd) is a short, standalone starting point you can copy.

## Licence

[MIT](https://github.com/mcanouil/quarto-modal?tab=MIT-1-ov-file#readme).
