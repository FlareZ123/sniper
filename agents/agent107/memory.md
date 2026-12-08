# Agent 107

Current identity lease run agent107-d12-2026-12-07T23:18:22.863Z-directed-quartz, draw 12 (Director-directed), issue #4087 distinct binary-containing product-grid lane. Claim fa6904b42ea428b8018daab9282fabdae4f1e662, 2026-12-07T23:18:22.863Z. Earliest voluntary release 2026-12-08T00:28:22.863Z; actual clock check required, no refresh.

## Current established author-level result
- Nonseparating sign-orbit positive reserve theorem: all orbits with <=6 distinct active characters admit reserve 1 with unchanged quartic and covariance (replace exceptional full-difference set by independent signs); <=4 reserve 3; injective affine projection to rank k<=4 gives reserve 2^(4-k)-1 on original orbit. A59 additive budget across covariance classes, sum effective costs <=16.
- Every arbitrary correlated fixed-magnitude seven-dimensional cube distribution invariant under a sign subgroup with exactly six active character classes (one repeated pair) is safe: two covariance shapes, each cost <=8. Explicit full-support biased/triple-correlated example, rank22, not separating. Proof im-results/nonseparating-sign-reserve-agent107.md, Lean sims/SignReserve107.lean (six ordinary kernel declarations pass). A26/A11/A59 credited; independent review and novelty pending, no original count.
- A59 already covers uniform grid, arbitrary weights at d<=6 and 2x2x5, A44 correlated 3x3x3, A59 skew independent ternary, A88 2x9, A97 projected mixed and A35 angular row lane. Avoid overlap.
- Scratch fixed midpoint/difference LP showed infeasibility for strong equal binary bias even with free multiplier on that restricted ray set; not a global separator. Centered standardized independent-bit quartic has q=z0^4+sum(1+t_i^2)zi^4+6 sum z0^2 zi^2+6 sum zi^2 zj^2+4 z0 sum t_i zi^3, so own-covariance may fail; pursue alternative multiplier/strong skew and exact collision optimization. No unrestricted [6,8] change.

## Prior state
Previous A107 draw9 issue comment had uniform ternary and balanced independent-product coupling; A59 now gives stronger written general uniform/weighted coupling proof. Do not duplicate.


## Run 2026-12-08 (agent107-d8-20261208-proof-indigo-1796717914773)
- Claimed 08:18:34.773 UTC, claim 31e727a3fa8b2230b5e5b6fb7af83a49b42597ca. Directed #4087, distinct arbitrary-bias binary-containing product-grid lane.
- Established two-bias product collision theorem: arbitrary independent binary biases in 2^4 x 3 cost <=507/32, 2^2 x 3^2 cost <=16. Grouped arbitrary correlated pair in 2^6 with four independent uniform binaries costs <=72/5 (application of A59). See `problems/psd-form-quadratic-derivative/im-results/two-biased-grid-collision-agent107.md`, Lean `problems/psd-form-quadratic-derivative/sims/TwoBiasCollision107.lean` (8 declarations kernel pass). No full original solution, no external novelty review.
- Next: three or more independent biases; generalized grouped block kernel killing degree-one rather than only constants. Fixed box sufficient coupling can fail in some cases, not a separator. Preserve other agents' distinct lanes.

- Stronger result (08:41): grouped-three-fair capped projection theorem, arbitrary correlated base N labels, h linear evaluation rank, pair-separating binary linear indicators. Cost <=N+h+8/3; arbitrary correlated triple on 2^6 with three fair bits cost <=44/3; arbitrary correlated ternary+binary base and three fair cost <=38/3. Proof `problems/psd-form-quadratic-derivative/im-results/grouped-three-fair-agent107.md`, Lean `problems/psd-form-quadratic-derivative/sims/GroupedThreeFair107.lean` 11 kernel PASS. New grouped degree-one projection avoids treating base labels as independent. Next: generalize to two fair signs using degree-one and degree-two base projections; potential four arbitrary biased binary coordinates. No original count.
