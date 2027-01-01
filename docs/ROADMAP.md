# Aura Ecosystem — Engineering Roadmap

This roadmap separates immediate repository hygiene from later architectural work. It does not imply that proposed features are already implemented.

## Phase 1 — Establish a trustworthy project surface

- [x] Add a root-level website entry point.
- [x] Replace the README with a concise, accurate project overview.
- [x] Add a responsible vulnerability reporting policy.
- [x] Document the current architecture and component boundaries.
- [x] Record a baseline repository audit and its limitations.
- [ ] Validate the landing page and documentation in CI.
- [ ] Review all existing workflow runs and classify failures by component.

## Phase 2 — Make component validation honest

- [ ] Guard Dart, Swift, and C/C++ workflows on the presence of their required build manifests.
- [ ] Give each runnable package an explicit working directory and dependency manifest.
- [ ] Add reproducible dependency management for Python notebooks where practical.
- [ ] Add a lightweight repository-level validation workflow for HTML, JSON, notebook structure, and documentation paths.
- [ ] Document which notebooks can run without external credentials or datasets.

## Phase 3 — Separate website and research artifacts

- [ ] Define a dedicated website source directory and an explicit Pages artifact allowlist.
- [ ] Preserve existing research files and historical paths during any publishing migration.
- [ ] Add a content/navigation map for public documentation.
- [ ] Add accessibility, link, and metadata checks to the site build.
- [ ] Verify preview builds before changing the production publishing workflow.

## Phase 4 — Component maturity and integration

- [ ] Assign each major workstream a maturity label: implemented, experimental, proposal, external dependency, or unverified.
- [ ] Add component-level READMEs with setup, inputs, outputs, dependencies, and tests.
- [ ] Specify stable interfaces before connecting AI, MCP, notebook, and web components.
- [ ] Add security review and dependency update practices for maintained components.
- [ ] Define release criteria only for components with repeatable builds and tests.

## Acceptance principles

- No feature is called implemented without source evidence and a verification path.
- No project is migrated or deleted merely to make the directory tree look cleaner.
- No secret, private dataset, or production credential is committed.
- No production deployment workflow is changed without an explicit publishing plan and preview validation.
- Every CI result states exactly what it tested and what it did not test.
