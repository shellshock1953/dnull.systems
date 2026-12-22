# dnull.systems

Personal site of Bohdan Sukhomlinov (shellshock / dnull): a landing page and public notes.
Deployed by ArgoCD from `main` via `kustomization.yaml`.

- Landing: edit `index.html` (inline CSS and JS, no build step).
- Notes: `notes/<slug>.uk.md` and `notes/<slug>.en.md` become `/uk/<slug>` and `/en/<slug>`.

## Add or edit a note

1. Write both languages. Add a new note to `notes/index.*.md` and to `kustomization.yaml`.
2. Run `just build` (needs Docker) and commit `notes/dist` too. `just preview` serves it locally.
3. Open a PR. CI rebuilds the notes and runs the leak check.

This repo is public, including its history and PR branches: anything pushed is published.
Never copy internal docs here. Write notes from scratch, with no internal hostnames, IPs,
paths, accounts or library contents, and run `just check-leaks` before every push.
