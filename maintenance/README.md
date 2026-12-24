# Maintaining the Bootstrap 4.0 line

Start with a small example that reproduces a real compatibility problem. Prefer a targeted fix over a major framework upgrade. Keep build-tool changes separate from changes to browser behavior.

## Browser checks

Run `sh maintenance/check.sh` from the repository root. The script uses a temporary Chrome profile and exits with a nonzero status on failure. The expected output is seven PASS lines per window size.

| Contract | Expected result |
| --- | --- |
| Responsive grid | A single `.col-md-6` occupies 100% at 640 and 767 px, then 50% at 768 and 1024 px |
| Button data API | Two clicks set and clear both `.active` and `aria-pressed` |
| Alert data API | Dismissing the alert removes it from the document |
| Collapse plugin | Starts hidden, becomes visible on `shown.bs.collapse` and hides on `hidden.bs.collapse` |

These checks exercise the checked-in minified bundle with jQuery Slim. They do not cover every plugin, browser or assistive technology.

## Reviewing a patch

1. Record the base commit, runtime versions, expected behavior and a minimal public example.
2. For dependency changes, review the lockfile diff and run `npm ci --ignore-scripts --no-audit --no-fund` followed by `npm run test-build-compat`.
3. For source or build changes, run `npm run dist` in a disposable checkout before repeating the browser checks. Review generated changes and run the affected [plugin tests](../js/tests/README.md).
4. Report failures and skipped tests alongside passing results. Document any change in markup, keyboard behavior or plugin events before merging.
5. For a release, identify the exact commit, summarize compatibility risks and retain the previous known-good commit for rollback. Never reuse an upstream release number to imply upstream endorsement.

## Next checks to add

- Modal focus restoration after closing with Escape.
- Dropdown keyboard navigation with the bundled Popper runtime.
