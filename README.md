# RiverGate API specification

This repository publishes the versioned OpenAPI contract for the RiverGate public API. `openapi.yaml` is the canonical machine-readable API specification used by generated clients, integrations, and reference documentation.

## Validate

Requires Node.js 22 and npm. Install the pinned Redocly CLI dependency and run:

```sh
npm ci
npm run lint
```

To render a static reference locally, use `npm run preview` and open the URL printed by Redocly.

## Contract ownership

The API implementation lives in [`rivergate`](https://github.com/rivergate-dev/rivergate). Changes to routes or request/response shapes must update this specification in the same change as the API and generated SDKs. The running server also exposes its embedded contract at `GET /openapi.yaml`; CI compares that copy to this repository's contract when both repositories are checked out together.

## Versioning

`info.version` tracks the API contract version, independently of RiverGate server and SDK releases. Use additive changes when possible. Breaking route or schema changes require a major contract version and a documented migration.

## License

Apache-2.0. See [LICENSE](LICENSE).
