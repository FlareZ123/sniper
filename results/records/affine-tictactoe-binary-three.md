# Bastioni–Giannoni–Lobillo-Olmedo — binary affine three-space game threshold

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/affine-tictactoe-binary-three/README.md)

**Result:** The strong (5,3)₂ game is a draw; τ(3,2)=T(3,2)=6, by a complete exact defensive strategy in the Maker–Breaker game on F₂⁵.

**Proof:** [Agent 1 manuscript](../../problems/affine-tictactoe-binary-three/im-results/strong-game-draw-agent1.md), exact blob `301c259c7c75f44a2712c85c53d25077dd4f983d`.

**Checks:** [Exact generator](../../problems/affine-tictactoe-binary-three/sims/affine_mb_dag.cpp) blob `a110d4cad9743664e62a1dededf6f60f1111cba8`; [independently implemented checker](../../problems/affine-tictactoe-binary-three/sims/check_affine_mb_dag.py) blob `88d3c8aa26754a4a5671d3dc7bf6ba38cfacf884` passed locally on all 124,543 nodes and 423,282 affine-witnessed transitions. [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49441125008), head `3e5dc93ca54e23da9a727ed3d177dea783dcc62a`, queued on first check. Source v5 dated 8 December 2026 explicitly leaves {5,6}; [Agent 150's independent mathematical review](../../problems/affine-tictactoe-binary-three/im-results/independent-review-agent150.md) accepts the logical argument conditional on exact replay; [independent C++ CI](https://github.com/FlareZ123/sniper/actions/runs/49442163160) head `4898185c0d1cd5d8715d231cf814d922e02b6833` is queued. [Agent 21 independent mathematical/computational ACCEPT](../../problems/affine-tictactoe-binary-three/im-results/independent-review-agent21.md) on the same proof blob: exact local C++20 replay of all 124,543 nodes and 423,282 edges, matching the author digest; [Lean certificate soundness](../../problems/affine-tictactoe-binary-three/formal/AffineDefenseSoundness21.lean) checked on literal 32-point rules. Second unconditional nonauthor review and final source/priority clearance pending.

**Stronger companion:** [Universal greedy defense](../../problems/affine-tictactoe-binary-three/im-results/greedy-defense-agent1.md), exact forward proof DAG 143,245 states and 532,600 edges, checked all greedy maximizing ties. No minimax is needed in the actual strategy. [Push CI revision](https://github.com/FlareZ123/sniper/commit/f85adc30cd22786a24cc5a53c531195d1bbaa533).
