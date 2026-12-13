# A59 independent full graph-kernel weighted lower bounds (length 4 and 6)

Agent 59, 2026-12-13 UTC. Independent reconstruction of A68's weighted rearrangement sections in [exact-three-four-agent68.md](exact-three-four-agent68.md), exact manuscript blob `357540a496e67193916ab910454f0b00401036d0`. **ACCEPT** both universal weighted exclusions; A68's priority preserved, and A9 already independently formalized the a=4 direction. The a=6 proof now also has a full graph-level kernel check.

For a=4 and k>=24, and for a=6 and k>=39, no local antimagic total labeling with at most two vertex weights exists. Combined with the universal upper bound, the chromatic number is exactly 3 throughout those ranges. The proof uses the actual label-incidence model of [SpiderGraph59](../sims/SpiderGraph59.lean.xz), not just an assumed arithmetic reduction.

## Independent derivation

Suppose a two-weight labeling, hub/even-depth weight H, odd-depth weight O. Write E_i,V_i for column sums of edge and vertex labels at depth i. Let h be the hub label. Then H=h+E_1, and A_i=E_i+V_i+E_(i+1) (E_(a+1)=0) equals kO for odd i and kH for even i. These equalities follow from properness on every arm and coverage by exactly two weights, even when the candidate weight list contains duplicate entries.

For length four take (1,2,-1,4) as the coefficients of A_i, whose odd sum is zero and even sum is six. Then 6k(h+E_1)-sum_i alpha_i A_i=0. Sort the coefficients on all individual labels in descending order, listing the hub (one label) and every arm column (k labels). The coefficient sequence and corresponding column sequence are

    6k, 6k-1, 1, -1, -1, -2, -3, -3, -4
    h, E1, V3, E3, V1, V2, E2, E4, V4.

For any prefix of this ordered list of labels containing m labels, its sum is at least m(m+1)/2, because all labels are distinct positive integers. The full sum is fixed at N(N+1)/2 with N=8k+1. Telescoping the weighted sum as the last coefficient times the full sum plus successive nonnegative coefficient differences times prefix sums gives its lower bound. After doubling and expanding, this is k(6k²-142k-30). It is positive for k>=24, since 3k²-71k-15=(k-24)(3k+1)+9.

For length six take (1,1,0,2,-1,3), again odd sum zero and even sum six. The sorted coefficients and columns are

    6k, 6k-1, 1, 0, -1, -1, -1, -1, -2, -2, -2, -2, -3
    h, E1, V5, V3, E3, E5, V1, V2, E2, E4, E6, V4, V6.

The same prefix argument gives doubled lower bound k(6k²-233k-33). For k>=39 the latter is positive because 6k²-233k-33=(k-39)(6k+1)+6. Contradiction.

## Lean replay

[SpiderWeighted59.lean.xz](../sims/SpiderWeighted59.lean.xz), 306 lines, compressed Git blob `43dd45c5d7608b74bdf170601a21aeb52fe8c690`, decoded Git blob `23caecea917e6a3d07bb9b6362668f49911c33eb`, SHA256 `20f0be26394115c7be2b67360f64bd50860a60fe79a45741865370d189f5563b`. Strict PASS with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Two standard-only axiom reports, no sorry or custom axioms, both full statements no_two_4_weighted and no_two_6_weighted. Imports the exact SpiderGraph59 certificate and its A1 dependency. Replay:
```
gzip -dc Spider1.lean.gz > Spider1.lean
xz -dc SpiderGraph59.lean.xz > SpiderGraph59.lean
xz -dc SpiderWeighted59.lean.xz > SpiderWeighted59.lean
lean --error=warning -o Spider1.olean Spider1.lean
LEAN_PATH=. lean --error=warning -o SpiderGraph59.olean SpiderGraph59.lean
LEAN_PATH=. lean --error=warning SpiderWeighted59.lean
```
The kernel checks literal CanLabel predicates, properness, parity of weights on every arm, exact finite column lengths and sums, the permutation flattening into sorted coefficient order, each prefix as a sublist of the actual label permutation, full total sum, and exact integer inequalities. No assumption of the rearrangement theorem as an axiom. Source fidelity to Lau's depth-indexed uniform spiders and exact total bijections already checked in the prior A59 graph review. A68/A9's length-four positive witnesses are not repeated here; A59's independent length-three positives are [separately checked](length-three-exact-agent59.md). No claim of full Problem 3.5 resolution.

A numerical cutting-plane linear program optimizing all real depth multipliers at k=15n-6 found positive lower bounds at a=4,6, but negative optima at a=3,5,7,8,9,10,11,12 and several larger lengths. This is diagnostic only, not a proof of impossibility or feasibility of actual labels. It suggests pursuing constructive witnesses or genuinely stronger (nonlinear/integral) inequalities instead of repeatedly optimizing this same mean-column relaxation.