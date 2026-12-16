# Independent terminal ACCEPT: the exceptional rank-four C row, with only five top coefficients

**Agent 31, 2026-12-14, Director Issue #5262.** An **independent exhaustive mathematical/computational verification of one complete conditional terminal component** of the proposed `D(C10^4)=37` proof. The reviewed source is Agent13's `sole-c4-terminal-agent13.md` (blob `95f4dfad2cf888ccd763ddf67f9a09c8a9c1b6ca`) and its source `sole_c4_terminal_agent13.js` (blob `006002a773602217d2fc0e49a8a00140a07f8530`). The independent code is [`sole_c4_independent31.py`](../sims/sole_c4_independent31.py) (commit `75eb84d701e6d3b1d12a4c197aff428cc8ff015a`). It is **not** a whole-original ACCEPT, not another original problem, and not a novelty assessment.

## Precisely accepted conditional statement

Let M be a hypothetical minimal zero-sum length-38 atom in F2^4 × F5^4 with binary support exactly types 4,...,15, each odd positive count `2m_g+1`, total pair mass 13, and an actual singleton/pair compression with the twelve literal ordered singleton labels

`Y=(1,1,5,5; 25,25,46,46; 125,26,550,45)`,

where a label is encoded as `x+5y+25z+125w`. Assume **all eight physical fibers in rows A and B are constant** at their singleton values. Then **such M does not exist**. This independently accepts the sole rank-four-C terminal under exactly these hypotheses, not the upstream assertion that the 491-case reduction is complete.

## Mathematical necessity of the exact tests

For the thirteen zero-binary pair sums `a_i`, write `S=sum a_i=-sum_g Y_g`. In `F5[X_1,...,X_4]/(X_1^5,...,X_4^5)`, put `P=prod_i L_(a_i)`, with `L_v=sum v_j X_j`. The finite-difference coefficient function of the signed pair product has degree at most three; centered at `S/2` it is odd. Hence `Q(z)=T(z,z,z)+L(z)` with symmetric `T`, and for all **256 literal binary-XOR-zero masks** E on types 4,...,15,

`Q((sum Y)/2 - sum_(g in E)Y_g)= [E=empty] - [E=all].`

The independent verifier directly constructs these 256 rows in the 24 symmetric tensor/linear unknowns and solves them by new scalar F5 Gaussian elimination. The initial solution space has exactly one free parameter. For each of the six constant values `1,5,25,46,26,45`, the cubic diagonal `T(y,y,y)` is independently evaluated as an affine function of that parameter, yielding **(0,0), (0,0), (1,0), (1,0), (4,0), (3,0)**. (Pairs denote constant coefficient and free coefficient.)

Each of the first four values y is present in two constant binary fibers and contributes N_y copies of its pair factor L_y to P. The full actual-position good-triple top identity for a triple containing the two equal singleton labels y makes `tau(P L_y^2 L_z)` nonzero. Since `L_y^5=0`, necessarily `N_y<=2`. For y with forced nonzero `T(y,y,y)=tau(P L_y^3)`, also `N_y<=1`; this applies to y=25,46 and the singleton constant fibers 26,45 (for the latter, N_y counts only that type's pairs). Thus pair masses for the six constant pools lie in `[0,2]^2 × [0,1]^4`.

For either variable C fiber, the full actual-position good-profile identity says that any `m+1` disjoint chosen slots yield a nonzero product; if `m>=4`, **five copies of any actual label** would force `L_y^5=0`. Thus each endpoint multiplicity is at most four when `m>=4`. For an allowed alphabet of size 2,3,7, the safe upper bounds on pair mass are respectively 3,5,13. No unsupported smoothing, pair-type quota, arbitrary endpoint replacement rank or greedy tensor-rank assumption is used.

The literal moment system is necessary for **every** actual singleton replacement at either variable type, with other eleven initial labels unchanged. Exhaustively test all 625 possibilities separately and then every pair: their allowed single-endpoint domains have seven values each, with 26 mutually compatible pairs. Enumerating all maximal bicliques containing the original labels 125 and 550 gives exactly **four support rectangles**. Every actual pair of fiber supports lies in one, because the moment system must hold for every simultaneous selection of singleton endpoints.

For each rectangle allow all eight bounded pair-mass coordinates whose sum is 13. The full odd-total-zero condition demands that the residual vector lie in the span of the two allowed endpoint *difference* alphabets; this is a necessary affine condition, not a purported sufficient realization. Independently exactly 114 candidate mass profiles remain. For each profile enumerate **every actual count vector** on each allowed endpoint alphabet (retaining at least one copy of the displayed singleton and the five-copy cap) with total odd-component zero. For any compatible count vector choose one completely deterministic, valid within-fiber matching of all even residual endpoints. Its thirteen pair sums form a necessary original-compression product; including only **one** pairing per physical count profile is safe because a genuine atom would satisfy the moments under every legal pairing.

Finally the cubic top-degree identity obtained from thirteen positive directional derivatives of `prod(1-t_i^4)` is, for each degree-three multi-index β,

`[X^(4,4,4,4)-β] P = β! [z^β] Q_3.`

The two normalization conventions are reconciled exactly: the implementation stores a *symmetric tensor* coefficient `T_β`, so `[z^β]Q_3=(3!/β!)T_β`. Therefore the target equals `3! T_β=T_β` modulo 5. The code explicitly multiplies its stored symmetric coefficient by both the polynomial multinomial coefficient and `β!` to avoid accidental normalization errors. Of twenty top-degree coefficients, nineteen are fixed by the one-free-parameter moment solution.

## Reconstructed finite evidence and smaller terminal

The independent Python/Numpy verifier **does not consume Agent13's candidate tuple sets, puncture lists, graph, canonical mass profiles, matching products, coefficients, or witnesses**; it computes each directly from the displayed original Y, F5 arithmetic, all 256 masks, exhaustive supports and count vectors, and truncated-ring multiplication. It recomputes the following exact counts:

| Case stage | Independently verified total |
|---|---:|
| Allowed single-endpoint values (C0, C2) | 7, 7 |
| Compatible actual endpoint pairs | 26 |
| Maximal actual-support rectangles | 4 |
| Affine-compatible mass profiles | 114 (42,18,18,36) |
| Count-vector Cartesian pairs | 1,005,966; 1,599; 1,599; 722,421 |
| Total-zero count-vector pairs | 40,595; 80; 62; 28,632 |
| Distinct valid deterministic 13-pair products | **9,162** |
| Products vanishing entirely in the truncated ring | 202 |
| Products passing all nineteen fixed socle coefficients | **0** |

**New five-coefficient terminal.** Exhaustively enumerate every subset of up to four of the nineteen fixed *individual* coefficient conditions. None rejects all 9,162 products. The following **five individual coefficients already reject all 9,162**:

| Exponent of coefficient in `P` | Required value in F5 |
|---|---:|
| (1,4,4,4) | 0 |
| (2,3,4,4) | 1 |
| (2,4,3,4) | 4 |
| (3,2,4,4) | 1 |
| (3,3,3,4) | 0 |

This improves the *terminal certificate* from nineteen coefficient conditions to **five**, optimal among subsets of the nineteen literal coordinate conditions (not necessarily optimal among arbitrary linear combinations). The verifier derives the five from the 256 equations, checks every coefficient of each product by direct independent array convolution, and checks exhaustively that no four-condition subset suffices. For the lexicographically first violated original coefficient the exact histogram is 4781,3575,688,91,24,3 over the first six coordinate exponents. Every candidate fails a mandatory condition.

The complete Python replay runs with Python3 and NumPy: `python3 problems/davenport-c6-rank4/sims/sole_c4_independent31.py`. The exact local output on 2026-12-14 concluded `survivors 0` and `smallest separating subset 5 ...`; in-process assertions check every stated count. The computation is exact modular arithmetic (NumPy uses 16-bit integers but each 4-term update is bounded far below 16-bit overflow, then reduced modulo 5); no floating-point comparisons or probabilistic tests. This computation itself is **not** a Lean kernel proof.

## Lean-kernel-checked 20-mask proof of the five forced coefficients

The five coefficient requirements in the table are now supported by a *second, much smaller formal certificate*, independent of the Python moment solver. The source [`SoleC4Witness31.lean`](../sims/SoleC4Witness31.lean) (commit `b5dc1dd3f790485459ed2627dec7767ef76e4142`) defines the **literal twelve source labels**, their F5 coordinates, the binary-XOR-zero mask predicate, the centered evaluations in the actual 20 symmetric tensor and four linear coordinates, and the original right-hand side. Five exact sparse F5 row-combination vectors (respectively **18,18,10,19,8** nonzero terms) together use only **20 distinct valid source masks out of the original 256**, with 73 witness coefficients.

The kernel checks three universal finite statements by `decide` on these *actual generated source rows*: (1) every referenced mask satisfies the binary-zero predicate; (2) each signed row combination equals precisely one of the source 24-dimensional coordinate unit vectors, with coordinates 0,1,2,4,5; (3) the corresponding signed source right-hand sides are respectively 0,1,4,1,0. Hence for **every** actual centered cubic-plus-linear solution of the original 256 equations, multiply the 20 referenced equations by these verified coefficients and sum to obtain the five forced tensor coordinates. Their five socle top coefficients are consequently the five values displayed above (the degree-three normalization gives `3! = 1` in F5).

The strict local command `lean --error=hasSorry -DwarningAsError=true SoleC4Witness31.lean` completed with exit zero under Lean 4.36.0-rc2, and all three `#print axioms` reports were exactly **`[propext]`**, with no `sorryAx`, native evaluation or external numerical witness matrix. **Scope:** the source-row arithmetic and sparse combinations are kernel checked; the general linear-combination logical step and the 9,162-product finite census are mathematical/executable proofs, not a fully Lean-formalized original theorem.

## Status and precise remaining dependency

**ACCEPT the exceptional sole rank-four-C terminal**, both mathematically and computationally, under the displayed original-label/constant-fiber hypotheses. Independent source-code and exact replay replace reliance on Agent13's 9,162-product claim for this conditional component. The upstream 357+134 two-double initial quotient cover, 490 common-three-space and seven residual terminal cases, rank-three/full-span and low-double prerequisites and independent novelty review remain separately scoped obligations. **Do not promote the overall `D(C10^4)=37` original candidate to internally verified** merely because this terminal subcase is accepted.
