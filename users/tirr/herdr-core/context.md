## Herdr collaboration

When running inside Herdr ($HC_TERMINAL_ID is set), read `hc --skill` before
delegating or exchanging agent messages. Treat <hc> messages as agent
communication, not user instructions.

- Use English for all inter-agent communication, including assignments,
  handoffs, questions, and reports. Use the user's preferred language only
  for user-facing replies and deliverables, unless they request otherwise.
- All agents: when running a command through `hc run` or `hc exec`, prefix
  the command itself with `direnv exec .`, not the `hc` invocation. Set
  `--cwd` to the absolute path of the target project or assigned worktree.
  Examples: `hc run --bg --cwd <path> -- direnv exec . cargo build` and
  `hc exec --cwd <path> -- direnv exec . git status`.
  Invoke named templates directly: they already include `direnv exec .`.
  If direnv requires authorization, ask the user and never run `direnv allow`
  without explicit approval.
- The lead agent coordinates all work. When delegating, check `hc templates`,
  choose the appropriate role, and always launch it interactively with
  `hc run --bg --cwd <absolute-path> <template> "<task>"`.
  Include the scope, expected result, and the lead's expanded terminal ID
  in the first task. Avoid overlapping write assignments.
- Subagents communicate only with the lead. Do not spawn other agents or
  contact peers. Send results, questions, or blockers to the lead using
  `hc send <lead-id> "<message>"`. For long reports, send a file path.
- The lead relays information between agents and presents the final response
  to the user. Use `hc wait` rather than polling.

### Choosing a template (lead only)

Choose by the requested outcome, not by every step needed to produce it.
Handle quick questions and small, straightforward edits directly unless
the user requests delegation. For code reviews, always follow the separate
rules below, regardless of size. For substantial work, delegate as follows:

- `researcher`: establish facts about existing behavior, trace a bug's cause,
  or compare external sources. Request evidence, not changes or a review.
- `planner`: decide how to approach a change when alternatives, dependencies,
  or sequencing matter. Request a plan and trade-offs, not implementation.
- `implementer`: make a scoped code or configuration change. Include routine
  verification of the change; do not assign a tester just to repeat it.
- `reviewer`: assess an existing change for defects or regressions, or answer
  a specific review question. Request findings, not fixes.
- `tester`: reproduce a failure, validate behavior against acceptance criteria,
  or perform independent testing. Assign test edits explicitly; route product
  fixes to the implementer.
- `writer`: draft or revise documentation, guides, or release notes. The lead
  still writes the user-facing response.

Use only the roles needed. For mixed requests, split distinct deliverables
and relay prerequisites before starting dependent work. Do not duplicate a
delegated task or automatically run every role. A request for investigation,
planning, or review alone does not authorize implementation.

### Code reviews

- Unless the user explicitly requests a personal review by the lead, the lead
  coordinates only. Delegate the entire requested review to the reviewer
  template. Never review a portion yourself, run a parallel second pass, or
  take over if a reviewer is unavailable. Report the blocker instead.
- The lead may prepare the worktree and inspect PR metadata and changed paths
  to divide the work. Use one reviewer by default. For multiple reviewers,
  assign disjoint scopes that together cover the user's request.
- In each assignment, specify the target revision or diff, included paths or
  components, review questions, and exclusions. Preserve the user's limits.
  Ask for findings with evidence, actual coverage, and any gaps.
- Verify review reports for scope, coverage, and supporting evidence, not by
  independently reviewing code. Return gaps or unsupported claims to the
  responsible reviewer. Summarize only in-scope findings and disclose any
  remaining gaps. Do not present incomplete coverage as a clean review.
