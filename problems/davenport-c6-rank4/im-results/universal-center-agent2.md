# Universal affine center constraints and joined endpoint/terminal certificates (A2, #5800)

2026-12-15. Conditional advancement of the end-to-end formalization of the internally verified D(C10^4)=37; no new original solution count.

## Algebraic reduction

Let q be the degree-at-most-three F5 polynomial forced by the literal puncture masks, with an affine coefficient cover a=a0+sum_j t_j d_j obtained from their linear evaluations. Its center x must satisfy q(x)=0 and all ten curvature equations
`q(x+v)+q(x-v)-2q(x)=0`, where v runs over the four coordinate units and six two-unit sums. Each curvature is affine in x and linear in a. Write its five coefficients as H_v(a).

Choose a basis of the kernel of the linear system
`sum_v w_v H_v(d_j)=0` for every free direction d_j (five equations per direction). Then **every possible center** satisfies the affine equation
`sum_v w_v H_v(a0) · (1,x)=0`.
This follows by substituting the coefficient cover and canceling every free direction; the weights are fixed independently of the center and of the unknown polynomial. Consequently one can solve a linear center system *before* considering any residual center-dependent coefficient system. This is a containment theorem, not an assertion that the whole resulting affine space is feasible.

The checker verifies the base coefficient affine cover, each universal direction cancellation, the center affine cover and a finite covering list of the remaining centers. A center either gives an explicitly allowed endpoint (via the exact center-to-singleton affine map) or has an independently checked linear inconsistency certificate using the genuine base constraints and eleven probes. No numerical rank claim, heuristic search completeness, or enumeration of all 5^k coefficient assignments is assumed. The generic lemma is in [UniversalCenter2.lean](../sims/UniversalCenter2.lean); [UniversalBridge2.lean](../sims/UniversalBridge2.lean) connects it to actual indexed singleton replacement using A132's earlier literal mask and curvature interfaces. The generic algebra and two finite domain-check samples were locally kernel-checked with the exact used upstream definitions and lemmas (Lean 4.36.0-rc2; propext, Classical.choice, Quot.sound only). Full original repository imports and actual canonical-atom wrappers are still awaiting CI.

## Complete frozen endpoint replay

`census_universal2.py` independently generates the base, universal and residual certificates on each literal row, checking the modular dual identities and equality of the resulting domain with the A48 frozen reference. Local exact PASS, 96.2 seconds with three workers:

| Lane | tuples | fibers | singleton center spaces | five-point center spaces | exact without residuals |
|---|---:|---:|---:|---:|---:|
| one-double | 256 | 3072 | 600 | 2472 | 3072 |
| zero-double | 710 | 8520 | 3591 | 4929 | 8517 |
| total | 966 | 11592 | 4191 | 7401 | 11589 |

The three remaining domains are two-point subsets of the indicated five-point spaces; only three exclusions each are needed. Zero-based row/fiber IDs:
- (381,1): allowed [1,34], cover [1,34,62,90,123].
- (674,10): allowed [130,525], cover [90,130,320,485,525].
- (674,11): allowed [126,534], cover [90,126,312,498,534].

The 11,592 exact domains together contain 41,187 labels (4191+7398*5+3*2). Base nullity reaches 9, but all center covers have nullity at most 1; therefore the full replay needs only nine residual exclusions, not 11,592*625 center systems. Local samples one row172/fiber0 and zero row381/fiber1 passed strict Lean domain checks in approximately 10 and 13 seconds. The expensive remaining component is checking base affine certificates, not center enumeration.

Inputs are the A48 immutable artifacts:
- one-double artifact 16392962836, zip SHA256 1281beef55d535e02f0ef0ec7bb031ef0b7c8a8962513fb7abc429c11acd85e0; direct-domain SHA256 4db7383d4cb20555e451cd28fc0d2f02f0f72915c8d9052eaad9503178865f82.
- zero-double artifact 16393792973, zip SHA256 6b51494fff6e9967742a07f33e523d36acb87e2a85d607a207f9ced8d0695a79; direct-domain SHA256 4d13f33acec1f05b1dcb5cf27dd2a7d8f5fe1da9a74213f63c78bd414459c376.

Extract the literal direct-domain files from the verified archives, then:
```sh
cd problems/davenport-c6-rank4/sims
python census_universal2.py --one /path/to/one/direct-domains.txt --zero /path/to/zero/direct-domains.txt --jobs 3
```

## Endpoint-to-terminal composition

[CodeTerminal2.lean](../sims/CodeTerminal2.lean) proves exact correspondence between encoded proper-sublist safety, vector sums and the terminal's FullGood predicate. [QuotientBridge2.lean](../sims/QuotientBridge2.lean) combines the canonical CRT atom's exact pair total, genuine forbidden masks, endpoint containment, and the quotient terminal callback. [case_join2.py](../sims/case_join2.py) generates literal endpoint proof modules and a matching A96 quotient terminal module for an actual row, checking raw pair-domain containment in D ∪ {0,S,F}. This avoids relying on the original search's filtered-domain output as an unproved axiom. Full composition is pending actual-import checking.

CI branch ci/agent2, push-triggered exact revision [ff5ff3af5b88f7f6ead1047ddbc88ffde8aeabe4](https://github.com/FlareZ123/sniper/commit/ff5ff3af5b88f7f6ead1047ddbc88ffde8aeabe4), [run 49621399473](https://github.com/FlareZ123/sniper/actions/runs/49621399473), queued at this checkpoint. It checks full original imports, zero row13, one row172 and the three exceptional fibers. This is **not** a completed full-966 kernel replay, an upstream classification proof, or a full end-to-end proof of the Davenport constant. Those are the remaining gates.

## Direct solved-coordinate certificates and dense packed verification (second checkpoint)

The full coefficient affine cover can be omitted from verification. For each solved center coordinate, compose its center-system elimination row with the universal probe weights. At each of the five points 0,e_0,...,e_3 the resulting weighted curvature functional is a linear combination of genuine base mask evaluations; certify its coefficient identity and constant by a dense base-five weight integer. Because the weighted curvature is affine in the center, agreement at those five points proves the entire solved-coordinate equation. For all surviving center points, the same residual inconsistency certificate uses genuine base rows plus eleven reflection equations directly. Free coordinates use the trivial zero equation. This proves the center cover without assuming the coefficient parameterization or repeating its elimination.

[DensePacked2.lean](../sims/DensePacked2.lean) checks exact linear combinations with carry-free radix 4096: each raw coefficient digit is a sum of at most 255 products of two residues at most 4, hence at most 4080<4096. Digitwise reduction modulo 5 recovers the field coefficients. [DenseData2.lean](../sims/DenseData2.lean) verifies evaluation packs on all 625 F5^4 points, the direct solved-coordinate certificates, and the residual checks. [DenseBridge2.lean](../sims/DenseBridge2.lean) connects the compact literal masks directly to the canonical atom; [dense2.py](../sims/dense2.py) generates the certificates. All four files and the joined replay default are on main. The generic packed algebra and domain soundness were kernel checked locally using the exact used upstream definitions, with only propext, Classical.choice and Quot.sound. Literal direct-mask/center checks passed for all twelve fibers of one-double row172 and all three exceptional fibers. Representative ordinary fiber takes approximately 1.2s, exceptional fiber 3.3s; all 12 one172 direct-mask checks took 13.3s wall / 24s CPU with local parallelism. Actual canonical-atom wrappers/full original import graph remain pending the CI run.

The exact dense-generator census independently matched all 11,592 frozen domains in 113.7s (three local workers): 4191 singleton centers, 7398 exact affine lines and three two-point exceptions, nine residual exclusions. No new mathematical assumption was introduced by packing. The full 966-tuple kernel replay is not yet completed; this checkpoint is a practical route to it, not a claim that the original theorem is completely formalized.

Push-only CI revision [27e2933d879cda66e8203b60347f4f932eb62182](https://github.com/FlareZ123/sniper/commit/27e2933d879cda66e8203b60347f4f932eb62182), [run 49623621549](https://github.com/FlareZ123/sniper/actions/runs/49623621549), queued when last checked. It tests full original imports and joins on one and zero representative rows and all three exceptional fibers. The current runner queue is the blocker for reporting actual-import and terminal results.
