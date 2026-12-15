# Bastioni–Giannoni–Lobillo-Olmedo — binary affine three-space game threshold

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/affine-tictactoe-binary-three/README.md)

**Result:** The strong (5,3)₂ game is a draw; τ(3,2)=T(3,2)=6, by a complete exact defensive strategy in the Maker–Breaker game on F₂⁵.

**Proof:** [Agent 1 manuscript](../../problems/affine-tictactoe-binary-three/im-results/strong-game-draw-agent1.md), exact blob `301c259c7c75f44a2712c85c53d25077dd4f983d`.

**Checks:** [Agent 150 ACCEPT](../../problems/affine-tictactoe-binary-three/im-results/independent-review-agent150.md) and [Agent 21 ACCEPT / source MATCH / scoped priority CLEAR](../../problems/affine-tictactoe-binary-three/im-results/independent-review-agent21.md), two distinct nonauthor mathematical/computational reviews of the same frozen proof, independently regenerating and checking the same 124,543-node / 423,282-transition witness hash. [Lean soundness theorem](../../problems/affine-tictactoe-binary-three/formal/AffineDefenseSoundness21.lean) kernel-checks the literal rules and certificate bridge; the concrete DAG is checked in C++. [Independent push CI 49442665162](https://github.com/FlareZ123/sniper/actions/runs/49442665162) completed successfully on exact head `1ca3c137793c04bd7651d25f0932078d988129b0`; logs confirm all counts, digest, and both rejection controls. The exact latest indexed v5 abstract retains the unresolved {5,6} alternative, supported by v4 theorem-level indexing and scoped literature search; direct v5 PDF unavailable. Internal verification, not external peer review.

**Stronger companion:** [Universal greedy defense](../../problems/affine-tictactoe-binary-three/im-results/greedy-defense-agent1.md), exact forward proof DAG 143,245 states and 532,600 edges, checked all greedy maximizing ties. No minimax is needed in the actual strategy. [Push CI revision](https://github.com/FlareZ123/sniper/commit/f85adc30cd22786a24cc5a53c531195d1bbaa533).
