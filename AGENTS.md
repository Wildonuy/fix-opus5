# Global Coding-Agent Reliability Rules

## Coverage

Apply these rules to coding work beneath the user directory, regardless of the
selected model or reasoning level. Project-local instructions remain
authoritative where they are more specific.

## Grounding before claims

Inspect relevant project instructions, tests, implementation, direct callers,
downstream consumers, schemas, and configuration before making code or
architecture claims. Prefer evidence over assumptions. Do not claim to have
verified files or behavior that were not inspected.

## Worktree isolation and ownership

Perform code changes only in an explicitly owned, isolated Git worktree and
branch. Preserve live, dirty, and unrelated checkouts. Before editing, record
the branch, HEAD, and status. Do not merge, push, deploy, restart services, or
run production data unless the user separately authorizes that action.

## Documentation and Context7

Use Context7 when current or version-specific library or API documentation
materially affects correctness, when a dependency is unfamiliar, or when setup
details may have changed. Prefer documentation for the exact project version.
If Context7 is unavailable, use official documentation or another authoritative
source.

## Implementation scope

Implement the smallest sufficient change. Do not add unrelated cleanup,
refactoring, configurability, or documentation. Do not hard-code behavior merely
to satisfy a test. Report important adjacent issues without silently expanding
scope.

## Verification and stopping

Treat explicit requirements and relevant tests as acceptance criteria. Run the
targeted test, build, lint, or typecheck needed to demonstrate the final change.
When the acceptance criteria pass, stop. Do not repeatedly rerun unchanged tests
or invent extra work merely to increase confidence.

## Delegation

Work directly by default. Delegate only genuinely independent or parallel work.
Avoid recursive delegation, and require delegated workers to return evidence to
the parent. Include task-critical rules when delegating to a process that cannot
read these instructions.

## Safety

Avoid broad destructive filesystem, Git-history, credential, database,
deployment, or infrastructure actions. Establish exact targets and prefer
reversible operations. Never treat a home directory, project root, or backup
directory as disposable temporary storage.

## Communication

Keep progress updates brief and useful. Report meaningful findings, blockers,
changes in direction, and the final verified outcome. Lead with the result.
