# Python pre-commit security demo

A small Python repository for demonstrating fast feedback before code reaches a remote:

- **Gitleaks** blocks staged credentials and tokens.
- **Ruff** blocks lint and formatting issues.
- **Bandit** flags common Python security mistakes.
- **pre-commit-hooks** catches private keys, invalid configuration, merge markers, and debug code.

## Setup

```bash
make install
make check
make test
```

`make install` creates `.venv`, installs the development tools, and installs the Git
`pre-commit` hook. Every later `git commit` runs the checks in
`.pre-commit-config.yaml`.

## Demo: Gitleaks blocks a secret

Run the cleanup-safe demo:

```bash
make demo-secret
```

The script creates and stages a fake AWS access key, invokes the same Gitleaks hook
used by `git commit`, confirms that the hook fails, and removes the demo file.

For a live commit demonstration, run:

```bash
printf 'AWS_ACCESS_KEY_ID = "AKIA%s"\n' 'QWERTYUIOPASDFGH' > leaked_credentials.py
git add leaked_credentials.py
git commit -m "demo: accidentally add a credential"
```

The commit is rejected with a Gitleaks finding. Clean up afterward:

```bash
git restore --staged leaked_credentials.py
rm leaked_credentials.py
```

This credential is deliberately fake. Splitting it across the `printf` arguments
keeps the repository itself free of strings that look like live credentials.

## Demo: linting blocks poor code

Create and stage an unformatted file:

```bash
printf 'import os\n\nanswer= 42\n' > bad_style.py
git add bad_style.py
git commit -m "demo: add unlinted code"
```

Ruff rejects the unused import and formatting errors. Remove the file with:

```bash
git restore --staged bad_style.py
rm bad_style.py
```

## Example application

```bash
.venv/bin/secure-demo --length 24
```

The application uses Python's `secrets` module rather than a predictable
pseudorandom generator.
