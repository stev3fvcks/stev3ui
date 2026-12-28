# Security Policy

`stev3ui` is a pure SwiftUI presentation package: it performs no networking,
reads no files, stores no credentials and executes no external code. The main
risk surface is therefore dependency hygiene and future changes that would
introduce one of those capabilities.

Please report vulnerabilities privately through GitHub's **Security → Report a
vulnerability** form on this repository. Do not open a public issue.

Supported versions: the latest commit on `main`.
