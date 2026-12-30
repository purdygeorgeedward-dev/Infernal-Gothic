# Contributor workflow

AGENTS.md applies to everyone. Before assigning any task, agree scope and identify approval. The repository starts clean; old implementations cannot be restored without explicit authorization.

1. Read the design and reference documents listed in AGENTS.md.
2. Trace the accepted baseline and requested changes. Classify the work: design decision, source fix, art import, test, Android build, Linux build or release.
3. Define scope, requirements IDs, files affected, preserved behavior and verifiable acceptance conditions.
4. Get authorization for new behavior. Do not take a question as an instruction.
5. Implement one small cumulative change; document design and provenance.
6. Run specific tests and related regressions: both orientations, automatic combat, no gameplay clutter, performance and networking when affected.
7. Update the developer log, report results and unresolved checks. Do not claim features work on devices without actual verification.
8. Build, push, release or update Play only as separately authorized; preserve stable signatures and actual version numbers.

## Pull request checklist

- [ ] References the approved request/decision and requirement IDs.
- [ ] Exact baseline and target scope recorded.
- [ ] No incidental code or asset changes.
- [ ] Reads and respects prior design decisions.
- [ ] Existing functionality retained; both orientations checked.
- [ ] Appropriate tests run and results recorded, with device-only checks identified.
- [ ] Docs and licenses updated.
- [ ] No protected artwork, music, or unapproved substitutes.
- [ ] No build/release action beyond approval.

