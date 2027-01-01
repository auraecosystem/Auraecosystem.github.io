# Aura Ecosystem

**Aura Ecosystem** is an experimental, multidisciplinary research and engineering workspace maintained by **Seriki walter Yakub**.

- **Project website:** https://auraecosystem.github.io/
- **Repository:** https://github.com/auraecosystem/Auraecosystem.github.io
- **Default branch:** `main`
- **Status:** Experimental
- **License:** Not currently specified

> This repository is a collection of independent experiments, documentation, and prototypes. It is not one integrated application. A directory or proposal in the repository does not, by itself, establish that a feature is implemented or production-ready.

## What lives here

The repository spans several independent workstreams:

| Area | Repository location | Notes |
|---|---|---|
| AI and LMLM research | `lmlm/`, `lmstudio.ai/`, `webllms/` | Research notes and experiments; verify each component separately. |
| Scientific computing | `Notebook/`, `src/` | Jupyter notebooks, analysis assets, and research proposals. |
| Web and publishing | `static/`, `web/`, `www/`, `paperweb/` | Static assets and browser/web experiments. |
| Developer tooling | `tools/`, `bin/`, `script/` | Utilities and development experiments. |
| MCP interoperability | `Mcp/`, `MCPToolsListView.swift`, `mcp_config.default.json` | MCP-related configuration and UI experiments; not a complete integrated service. |
| Dart and Flutter | `lib/`, `src/app/`, `web/` | Separate examples with distinct project prerequisites. |
| Documentation | `Docs/`, `docs/`, root Markdown files | Technical notes, architecture, proposals, and project records. |

The case-sensitive paths `Docs/` and `docs/` are intentionally distinct Git paths.

## Getting started

### Browse the project

Start with the [project website](https://auraecosystem.github.io/), then review the relevant source directory and its own instructions. There is no single root-level build command for the entire repository.

### Python and notebooks

Use Python 3.10 or newer where compatible with the selected notebook:

```bash
python -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
jupyter notebook
```

On Windows PowerShell, activate the environment with:

```powershell
.venv\Scripts\Activate.ps1
```

Notebooks may require additional system packages, credentials, datasets, or optional libraries. Review notebook cells before executing them, especially where they access files, networks, or external services.

### Dart and Flutter

Dart and Flutter examples are not currently presented as one root-level package. Inspect the selected example and its manifest before running `dart pub get`, `flutter pub get`, or tests. The repository does not provide a root `pubspec.yaml`.

### Static website

The GitHub Pages entry point is the root `index.html`. The `static/` directory contains additional static assets and should not be confused with the repository root or the complete research workspace.

## Architecture and project governance

- [Architecture overview](docs/Architecture.md)
- [Repository audit](docs/REPOSITORY-AUDIT.md)
- [Engineering roadmap](docs/ROADMAP.md)
- [Repository metadata](docs/REPOSITORY-METADATA.md)
- [Security policy](SECURITY.md)

### Maturity labels

Use these terms consistently in code and documentation:

- **Implemented:** source exists and its behavior has been verified.
- **Experimental:** source exists but behavior, stability, or compatibility is not guaranteed.
- **Proposal:** design or research material without a verified implementation.
- **External dependency:** relies on a package, service, model, dataset, or component outside this repository.
- **Unverified:** evidence is insufficient to claim that the capability works.

## CI and publishing

GitHub Actions contains separate workflows for Pages publishing, notebook validation, and language-specific experiments. These workflows do not establish that every directory can be built together. Review the workflow run and the component-specific prerequisites before treating a green workflow as validation of the entire repository.

The Pages workflow currently publishes the repository root. Keep generated files, credentials, private datasets, and build outputs out of tracked paths.

## Security

Do not commit access tokens, API keys, credentials, private datasets, or machine-specific configuration. See [SECURITY.md](SECURITY.md) for responsible vulnerability reporting.

## Contributing

1. Identify the component and its owner or maintainer.
2. Keep independent experiments isolated; avoid introducing cross-project dependencies without a documented reason.
3. State prerequisites and expected behavior.
4. Add or update tests for behavior that can be tested.
5. Distinguish implemented functionality from proposals.
6. Run the relevant checks and report any checks that could not be run.
7. Never include secrets or real deployment credentials in commits.

## License

No license is currently declared. All rights remain with the applicable rights holders. Do not assume that repository visibility grants permission to reuse, modify, or redistribute its contents.
