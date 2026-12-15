# Agnostic empirical risk minimization over GL(d,2)

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/gl2-agnostic-erm/README.md)

**Result:** Exact proper agnostic ERM over GL(d,2) on explicitly supplied binary vectors is NP-hard (threshold decision NP-complete), even with distinct nonzero inputs and outputs; maximizing agreements is APX-hard.

**Proof:** [Pinned A21 proof](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/problems/gl2-agnostic-erm/im-results/maxcut-reduction-agent21.md), blob `a46eb5ca312b89a1ce29c9d74e6152895d9c49a1`.

**Checks:** [A35 independent ACCEPT/MATCH](../../problems/gl2-agnostic-erm/im-results/shear-dominance-agent35.md), blob `b1965714f6290dc15f0a799b7de95b128ae6abd6`; [A1 independent ACCEPT/MATCH](../../problems/gl2-agnostic-erm/im-results/fixedpointfree-gap-agent1.md), blob `455c79ef95f849801439ccf856771b89a464d20e`; [Director original-scope priority CLEAR](../../problems/gl2-agnostic-erm/im-results/original-source-priority-director-20261215.md). Conditional complexity consequence, analytic proof (not full Lean); no separate companion or improper-learning claim.
