# Aura Ecosystem Architecture

## 1. Architectural position

Aura Ecosystem is a **multirepository-style workspace contained in one Git repository**. Its top-level directories represent independent workstreams and imported or experimental materials. The repository should not be modeled as a single deployable application.

The architecture is intentionally conservative: preserve independent projects, document their interfaces, and integrate only where a concrete use case and verification path exist.

## 2. Logical domains

| Domain | Representative paths | Responsibility | Current boundary |
|---|---|---|---|
| Public web surface | `index.html`, `static/`, `web/`, `www/` | Human-facing project entry point and web experiments | GitHub Pages is a static publishing target; the repository root is not a unified web app. |
| Research and notebooks | `Notebook/`, `src/` | Exploratory analysis, reproducible notes, research proposals | Notebook dependencies and execution requirements vary by notebook. |
| AI and LMLM materials | `lmlm/`, `lmstudio.ai/`, `webllms/` | Model and LLM research assets | Presence of notes or assets does not prove an integrated model runtime. |
| Developer tooling | `tools/`, `bin/`, `script/`, `Api/` | Utilities, scripts, and API references | Each tool needs its own interface and dependency documentation. |
| MCP experiments | `Mcp/`, `mcp_config.default.json`, `MCPToolsListView.swift` | MCP configuration and UI concepts | Not a verified end-to-end MCP server/client deployment. |
| Language examples | `lib/`, `src/app/`, `web/`, Swift files | Dart, Flutter, and Swift experiments | No common root package manifest or universal build command. |
| Documentation | `Docs/`, `docs/`, root Markdown | Architecture, research, usage, and governance | Uppercase and lowercase documentation directories are distinct. |

## 3. Publishing architecture

The root `index.html` is the canonical human-facing landing page. The current GitHub Pages workflow uploads the repository root, so the published artifact includes more than the landing page. This is a known publishing-boundary limitation: repository content and website content are not yet separated into a dedicated site build directory.

The Jekyll workflow validates a root-level Jekyll build; it is not the authoritative publishing path. Keep the publishing workflow and the validation workflow conceptually separate.

## 4. Build and test boundaries

There is no root-level manifest that coordinates all languages. CI must therefore validate components only when their required project manifests and toolchains are present.

- Python: `requirements.txt` provides a broad notebook and analysis environment; it is not a pinned, reproducible lockfile.
- Notebooks: execute only the selected notebook with its required dependencies and reviewed inputs.
- Dart/Flutter: select the actual package directory and canonical manifest before running SDK commands.
- Swift: a `Package.swift` is required before Swift Package Manager build/test commands can run.
- C/C++: configure/build commands require a project build definition such as `configure`, `CMakeLists.txt`, or a Makefile.

A successful component check must not be described as a whole-repository build.

## 5. Integration rules

1. A component owns its dependencies and runtime configuration.
2. Cross-domain communication must use documented interfaces, not implicit filesystem assumptions.
3. Secrets and environment-specific configuration stay outside source control.
4. External services are optional dependencies and must be clearly identified.
5. Proposed formats and research concepts remain proposals until an implementation and tests exist.
6. The public website should link to source and documentation without claiming unverified capabilities.

## 6. Evolution path

The preferred direction is a curated site surface plus isolated, independently testable workspaces. A future site generator or package workspace should be introduced only after the target content, build requirements, and deployment boundary are defined. Avoid a wholesale migration that would erase research history or silently change the behavior of existing experiments.
