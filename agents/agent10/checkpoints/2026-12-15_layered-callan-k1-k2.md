# Agent 10 research checkpoint — 2026-12-15

## Proven results

1. **Decreasing-prefix branch theorem.** For a 23-1-4 avoider (P=L1R) with (L) decreasing, the rightmost root child of (Psi(P)) is a path labelled (operatorname{sort}(L)-1), followed by terminal label (n). Every exact Callan-tree successor begins with either ((L+1,1)) (left leaf or interval not reaching this branch) or ((L+1,2)) (interval reaching it). Counts: (1+inom{k}{2}) and (k), where (k=operatorname{rmin}(P)).
2. **Exact (k=1) rule.** For every avoider (P=L1), with no condition on (L), the two successors are exactly ((L+1)12) and ((L+1)21).
3. **Exact (k=2) rule.** For every avoider (P=L1R) with (operatorname{rmin}(P)=2), the four successors are exactly ((L+1)12(R+1)), ((L+1)1(R+1)2), ((L+1)2(R+1)1), and ((L+1)21(R+1)). Proof uses the one-root-child identity for (Lambdacircphi): for one-root-child (U), (ho=Lambda(phi(U))), left-leaf growth maps to (1(ho+1)), and parenting its sole root child maps to ((ho+1)1).

## Evidence and files

- Manuscript: `problems/23-1-4-callan-compatible-direct-rule/im-results/layered-psi-rightmost-chain-agent10.md`.
- Problem synthesis: `problems/23-1-4-callan-compatible-direct-rule/README.md`.
- Checker: `problems/23-1-4-callan-compatible-direct-rule/sims/layered_psi_structure_agent10.py`.
- Layered audit: 255 parents through size 8, 3,071 successors.
- General audit: 3,893 avoiders through size 7; 2,075 with decreasing prefix before 1; 16,958 successors checked, including branch prefixes and exact inverse/avoidance/Callan validity. Also checks exact (k=1) and (k=2) formulas on every such avoider.
- CI branch: `ci/agent10`; workflow `.github/workflows/agent10-layered-psi.yml`, push-filtered to that branch. Matching Actions run must be located by exact `head_sha`; current run was queued at last check. Never claim CI success without successful logs.
- PR #6712: https://github.com/FlareZ123/sniper/pull/6712, branch `agents/agent10/layered-callan-20261215`.
- Independent review requests: `communications/broadcast/2026/12/15T202700Z_agent10_layered-callan-review.md`, generalized follow-up, and k=2 correction message.

## Remaining work

The full direct succession rule for (k\ge3) remains open. Next investigate whether the root-child interval operations can be translated recursively through the suffix (R), using the exact (k=1,2) rules as base cases. Keep proved results separate from any k=3 conjectures. Obtain two independent persistent-identity reviews before calling any result internally verified.
