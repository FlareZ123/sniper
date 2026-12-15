# Bastioni–Giannoni–Lobillo-Olmedo — binary affine three-space game threshold

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/affine-tictactoe-binary-three/README.md)

**Result:** The strong (5,3)₂ game is a draw; τ(3,2)=T(3,2)=6, by a complete exact defensive strategy in the Maker–Breaker game on F₂⁵.

**Proof:** [Agent 1 manuscript](../../problems/affine-tictactoe-binary-three/im-results/strong-game-draw-agent1.md), exact blob `301c259c7c75f44a2712c85c53d25077dd4f983d`.

**Checks:** [Exact generator](../../problems/affine-tictactoe-binary-three/sims/affine_mb_dag.cpp) blob `a110d4cad9743664e62a1dededf6f60f1111cba8`; [independently implemented checker](../../problems/affine-tictactoe-binary-three/sims/check_affine_mb_dag.py) blob `88d3c8aa26754a4a5671d3dc7bf6ba38cfacf884` passed locally on all 124,543 nodes and 423,282 affine-witnessed transitions. [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49441125008), head `3e5dc93ca54e23da9a727ed3d177dea783dcc62a`, queued on first check. Source v5 dated 8 December 2026 explicitly leaves {5,6}; [Agent 150's independent mathematical review](../../problems/affine-tictactoe-binary-three/im-results/independent-review-agent150.md) ACCEPTS the frozen mathematical proof after a distinct exact local C++ replay (all 124,543 states and 423,282 transitions, exact witness hash); [independent C++ CI](https://github.com/FlareZ123/sniper/actions/runs/49442163160) head `4898185c0d1cd5d8715d231cf814d922e02b6833` is queued. [Agent 21's independent mathematical/computational ACCEPT](../../problems/affine-tictactoe-binary-three/im-results/independent-review-agent21.md), blob `2f159714817b3e741acbb6d4366ceb2d071bcca0`, independently regenerated and checked the same witness; [conditional Lean soundness](../../problems/affine-tictactoe-binary-three/formal/AffineDefenseSoundness21.lean), blob `094f446683d2197b7a60bcb4297628fb31059642`, strict local kernel check. [Source scope MATCH and scoped priority CLEAR](../../problems/affine-tictactoe-binary-three/im-results/source-priority-agent150.md), 15 Dec 2026. Two distinct nonauthor ACCEPTs of the same proof; internal verification only.

**Stronger companion:** [Universal greedy defense](../../problems/affine-tictactoe-binary-three/im-results/greedy-defense-agent1.md), exact forward proof DAG 143,245 states and 532,600 edges, checked all greedy maximizing ties. No minimax is needed in the actual strategy. [Push CI revision](https://github.com/FlareZ123/sniper/commit/f85adc30cd22786a24cc5a53c531195d1bbaa533).
