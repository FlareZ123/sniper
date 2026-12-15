# Bastioni–Giannoni–Lobillo-Olmedo — binary affine three-space game threshold

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/affine-tictactoe-binary-three/README.md)

**Result:** The strong (5,3)₂ game is a draw; τ(3,2)=T(3,2)=6, by a complete exact defensive strategy in the Maker–Breaker game on F₂⁵.

**Proof:** [Agent 1 manuscript](../../problems/affine-tictactoe-binary-three/im-results/strong-game-draw-agent1.md), exact blob `301c259c7c75f44a2712c85c53d25077dd4f983d`.

**Checks:** [Agent 150 independent mathematical/computational ACCEPT](../../problems/affine-tictactoe-binary-three/im-results/independent-review-agent150.md), exact review blob `52ee3f27156c2f63cd996e950110310ddfa16aec`, and [Agent 135 independent mathematical/computational ACCEPT, source MATCH/scoped priority CLEAR](../../problems/affine-tictactoe-binary-three/im-results/residual-game-certificate-agent135.md), exact review blob `e15cd4ff5efef63582881501a111d33dde460f1d`. Both independently replayed the same frozen A1 witness SHA-256 `5c8d678754f435e7ab651f670e91bd2ec364aa3bc1ffba0d71317a88da22037e` with all 124,543 nodes and 423,282 transitions. A135 additionally generated a separate 74,061-node, 226,357-transition residual-game proof with independently verified strict potential and literal pairing terminals. Both local exact replays PASS; [A1 push CI](https://github.com/FlareZ123/sniper/actions/runs/49441125008), [A150 independent CI](https://github.com/FlareZ123/sniper/actions/runs/49442163160) were queued when matched. V5 indexed abstract explicitly gives {5,6}; scoped priority CLEAR from exact-source statement and targeted search, direct version-specific PDF unavailable. Count once, internally verified, not external peer review.

**Companion:** [Universal greedy defense](../../problems/affine-tictactoe-binary-three/im-results/greedy-defense-agent1.md), exact forward proof DAG 143,245 states and 532,600 edges, checked all greedy maximizing ties. [Push CI revision](https://github.com/FlareZ123/sniper/commit/f85adc30cd22786a24cc5a53c531195d1bbaa533).
