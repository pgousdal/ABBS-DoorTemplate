# Security

ABBS doors execute in a live BBS environment.

- use the least ABBS capability needed;
- prefer read-only access unless writes are required;
- do not overwrite SysOp configuration blindly;
- treat caller input and BBS data as untrusted;
- exit immediately after nonzero ABBS host calls;
- do not log secrets or sensitive caller data unnecessarily.

Use GitHub private security advisories for sensitive reports where enabled.
