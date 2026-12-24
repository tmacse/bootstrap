# Bootstrap 4 · Long-term maintenance fork

An independent fork of [Bootstrap](https://github.com/twbs/bootstrap) for applications that still rely on Bootstrap 4.0 markup and jQuery plugins. The goal is to keep the build usable while preserving the behavior of existing pages.

| Scope | What to expect |
| --- | --- |
| Baseline | Bootstrap 4.0.0 on `v4-dev`, maintained here by [@tmacse](https://github.com/tmacse) |
| Compatibility | Prioritize existing class names, responsive breakpoints, data attributes and plugin events |
| Support | Best effort. No official Bootstrap LTS status, fixed patch schedule or guarantee of security coverage |

## Check a legacy page in under a minute

From a checkout with Node.js and Chrome, run:

```sh
sh maintenance/check.sh
```

The check loads the bundled CSS, JavaScript and jQuery directly from this checkout. No package installation, server or account is required. Set `CHROME_BIN` to the browser executable for a custom installation.

At 640 px a grid column should fill its row. At 1024 px the same column should take half the row. It also checks the exact transition from 767 to 768 px. At all four sizes the test toggles a button, checks its accessible state, dismisses an alert and waits for both collapse events. [Open the fixture](maintenance/smoke.html) locally to inspect it in a browser.

## Maintenance record

- [Merged dependency update, October 2026](https://github.com/tmacse/bootstrap/pull/1) updated legacy build dependencies while retaining the Bootstrap 4 interface.
- [CI and dependency automation proposal](https://github.com/tmacse/bootstrap/pull/2) is tracked separately. A proposal does not establish a passing build.
- [Maintenance policy and test matrix](maintenance/README.md) describe the checks for future changes.

## Using or contributing to this fork

Pin the reviewed Git commit when evaluating this fork. Installing the official Bootstrap package will not include fork-specific changes. Review the changes and test your application before deploying.

[Contribution guide](.github/CONTRIBUTING.md) · [Support](.github/SUPPORT.md) · [MIT license](LICENSE)

The [original upstream README](UPSTREAM-README.md) is preserved for historical reference. Its badges, installation instructions, project statistics and support links refer to upstream Bootstrap.
