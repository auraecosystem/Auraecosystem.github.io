# Security Policy

Aura Ecosystem is an experimental repository containing independent software examples, documentation, notebooks, and prototypes. Not every component is maintained to production security standards.

## Supported scope

Security reports are welcome for vulnerabilities that affect code or workflows maintained in this repository. Reports involving third-party packages, external services, or copied reference material should identify the affected dependency and the relevant repository path.

## Reporting a vulnerability

**Please do not publish exploitable vulnerability details in a public issue or pull request.**

Use GitHub's private vulnerability reporting feature for this repository when it is enabled:

1. Open the repository's **Security** tab.
2. Select **Report a vulnerability**.
3. Include the affected path, impact, reproduction steps, and any safe proof of concept.

If private vulnerability reporting is unavailable, contact the repository maintainer through the GitHub profile and request a private channel. Do not include credentials, personal data, or live exploit payloads in a public message.

## What to include

- A concise description and severity assessment.
- Affected file, workflow, component, and revision.
- Reproduction steps and expected versus actual behavior.
- Potential impact and any suggested mitigation.
- Whether the issue is known to affect a released or deployed artifact.

## Response expectations

This is an experimental project maintained on a best-effort basis. Acknowledgement, triage, remediation, and disclosure timelines are not guaranteed. Please allow reasonable time for review and coordinate public disclosure with the maintainer.

## Security practices

- Never commit API keys, access tokens, passwords, private keys, or production credentials.
- Keep notebook execution and scripts that access the network or filesystem under review.
- Pin third-party GitHub Actions to immutable commit SHAs where practical.
- Grant workflows the minimum permissions they require.
- Treat downloaded binaries, datasets, notebooks, and external dependencies as untrusted until verified.
- Do not interpret a passing CI workflow as a complete security assessment.
