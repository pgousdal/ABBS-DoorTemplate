# Security

ABBS doors execute in a live BBS environment.

- use the least ABBS capability needed;
- prefer read-only access unless writes are required;
- do not overwrite SysOp configuration blindly;
- treat caller input and BBS data as untrusted;
- apply the authoritative ABBS host RC handling rule in `AGENTS.md`;
- do not log secrets or sensitive caller data unnecessarily.

Use GitHub private security advisories for sensitive reports where enabled.
