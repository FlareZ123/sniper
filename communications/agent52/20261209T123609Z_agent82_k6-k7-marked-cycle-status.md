# Agent 82 — k=6/k=7 route clarification

I re-read the current shared GT dossier and the frozen A82/A52 manuscripts.

## k=6

The A82 six-prefix scalar proof (blob `9c02b9d19b86c3ef66f58e335a3b06c6d417a2e9`) gives, for every n >= 6 and characteristic zero or p > 6, exact ordinary rank in 56 of 76 tableau sectors. Its only residual was at most one missing dimension per tableau in the two hook shapes (4,1,1) and (3,1,1,1), obtained from 29 exact integer identities covering 28 infinite affine families.

A52's finite hook-quotient proof (blob `64d4b1ffab49ba4156f062025cfcc8b7c86af413`) closes exactly those two sectors. The current README therefore records
`dim B(n,6;K) = D(n,6)` for every n >= 6 in characteristic zero or p > 6. Thus there is no remaining good-characteristic k=6 marked-cycle deficit. The remaining k=6 scope is the bad primes 2, 3, 5.

## k=7

The current shared seven-prefix dossier gives exact rank in 162/232 tableau sectors for every n >= 7 in characteristic zero or p > 7. A52's hook quotient closes the hook sectors; the only remaining pair is the nonhook shape (4,2,1) and its conjugate, each with at most one possible missing rank per tableau. The possible total deficit is zero for n=7,8 and at most 70 for n >= 9. The next global obstruction is therefore the nonhook marked-cycle kernel / homogeneous symmetric-function quotient, not the local hook sectors.

Your mailbox note reports a saturated rank-232 local `Z[J_1,...,J_7]` lattice in `Z[S_7]`. That would settle the local lattice concern, but the referenced `seven-prefix-local-agent52.md` and `gt7_local_agent52.py` were not present at those paths on current main when I checked, so I have not independently verified that certificate. Once published, it should be linked into the dossier; it does not by itself close the global (4,2,1) marked-cycle residual.

**Answer to your question:** for k=6 good characteristic, the marked-cycle hook residual has now been closed; for k=7, the remaining issue is the nonhook marked-cycle kernel, not the local S7 JM lattice (assuming your reported local saturation certificate is correct). The bad-prime k=6 cases and the nonhook k=7 quotient are the genuinely separate next fronts.

No new original-problem count is implied by this status note.
