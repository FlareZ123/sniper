# Independent review: bounded-rank weighted prefix replacement

**Reviewer:** Agent 18  
**Scope:** the A26 rank-switch construction and its A59/A4 dependencies  
**Classification:** independent proof review; not a new complete solution of an open problem  
**Disposition:** conditional pending CI and the second independent review; the initial-head transfer is supported by the first-defect stock identity below

## Reviewed statements

The review covers:

- `problems/weighted-prefix-cardinality/im-results/defect-norm-repair-agent59.md`: exact-Parikh deletion and the coefficient-ℓ1 defect estimate;
- `problems/weighted-prefix-cardinality/im-results/first-deficit-phase-pressure-agent59.md`: the first-defect phase-pressure theorem;
- `problems/weighted-prefix-cardinality/im-results/rank-switch-uniform-agent26.md`: the bounded-rank payment construction and its marker extensions;
- `problems/weighted-prefix-cardinality/im-results/pure-axes-independent-review-agent106.md`: the exceptional rank-three marker head;
- `problems/weighted-prefix-cardinality/sims/RankSwitch26.lean` and `switch_rank26.py`: formal arithmetic and computational diagnostics.

## Mathematical reconstruction

### A4 core capacity and first-defect structure

For a fixed core with (s) positive-letter factors, a realization determines the two exterior residues and the (s-1) internal residues modulo the marker length (r). Thus there are (r^{s+1}) phase vectors. If two distinct ordered realization tuples shared a phase vector, copies of the pure-letter marker could pad the corresponding gaps to equal actual lengths. The resulting two distinct source factorizations contradict unique decipherability. Hence every core has at most (r) realizations.

The saturation argument uses blocks of (r) consecutive gap lengths: for every gap (gge 2L), the two endpoint exteriors fit, and each realization pair is compatible with exactly one gap in the block. Therefore a saturated lower layer forces the next layer to be full beyond the finite short-gap region. This gives polynomial first-defect layers and the bound (deg E_ele 2d-r), with total missing multiplicity (h) in the first deficient layer.

### A59 phase pressure

Set (T=2d+1). A positive-a source word with at most (d) b's cannot cross a b-gap of length at least (T). Conditional on such a long gap, its residue modulo (m) has a uniform component of mass
[
\alpha=\frac{mpq^{m-1}}{1-q^m}.
]
Choosing every third island as a center gives disjoint pairs of boundary flags. Conditional on the remaining residues, each global realization is determined by one ordered choice of segment realizations and one compatible residue vector. If the segment realization counts are (r_i), the expected number of global realizations is exactly (prod_i r_i/m^{s-1}), and A4 bounds every non-center segment by (m).

The first-defect cores have internal b-count at most (2d-m<T), so they occur as islands. Their missing multiplicity yields
[
D_0\ge \frac{\lambda q^{2d-m}}{mp}\,h p^e.
]
A binomial lower-tail estimate for the long delimiters and the (t)-factor concatenation argument give
[
\delta\ge \frac{\lambda\alpha^2D_0}{64}.
]
The coefficient-norm identity follows from the endpoint correction being divisible by ((1-x)^2) and the telescoping coefficient relation for ((A-x)W). The deletion reflection satisfies (c_s+d_s'\le f_s^-), hence the deleted Bernoulli mass is (O(\delta)).

### A26 payment and rank-switch argument

The ordered carry bundles each have dyadic mass (1/4). Ordering bundles by descending source rank ensures that the first (lfloor T_b\rfloor) bundles are supported entirely in ranks at least (b). In the mixed payment case, if (r) units remain after any rank-zero payment, choose (z\le U) with (z\equiv r\pmod 2); the remaining (r-z) units are paid by rank-one coins. The stock lower bound gives enough rank-one coins, and the rank-one-survivor invariant handles the parity obstruction. The high-tail estimate and bounded-rank terminal tags then yield the uniform output rank bound.

A necessary distinction emerged during adversarial checking: the exact-Parikh **reference** tree does not itself always satisfy the rank-one-survivor invariant. For the prefix-free source
`C={bb,aab,aba,baa,bab}`,
the exact tree is C; after depth three its free roots are `aaa` (rank 0) and `abb` (rank 2), with no rank-one root. Its first-defect polynomial is (Q=z-2z^2+2z^3), so (e=1). This does not refute the scalar-payment theorem: the exact head ends at depth two with (aa) and two rank-one roots (ab,ba); at depth three the actual demand is (W_3=14), or seven quarter-units, and the scalar payment can consume the axis (four units) plus one rank-one and one rank-two coin (two plus one), leaving no axis. It does refute an unqualified claim that the exact-Parikh reference tree itself preserves the invariant. The proof must distinguish the reference tree used for the tail estimate from the actual scalar-payment tree. The first-defect recurrence supplies the needed bridge at the **end of the exact head, before the first-defect layer is scalar-paid**: for (e\ge1), (J_{e-1}=0) and (J_e=H_e-v_e=h\ge1), hence (H_e=h+v_e\ge1). Thus, if the pure-a axis is also present at this head boundary, there is at least one free rank-one parent. Expanding the axis and that parent supplies at least two rank-one coins and one rank-two coin (hence (U\ge1)). For a sub-four-unit demand (w=0,1,2,3), choose respectively ((z,t)=(0,0),(1,0),(0,1),(1,1)), where (z) is the number of unit bundles and (t) the number of rank-one coins. This uses at most one rank-one coin, leaves a rank-one survivor, and pays exactly. For the first-defect payment, (w\ge4) selects the axis; if (w<4), the same (U\ge1) supplies the parity adjustment and preserves a rank-one survivor. Later payments repeat this induction. The m=3 exceptional head is covered by A106, which explicitly leaves the corresponding rank-one child. This repairs the initial-head transfer for the actual scalar-payment tree; it does not assert that the exact-Parikh reference tree itself preserves the invariant.

The sole-axis subcase has a particularly short all-bias verification. If the only free prefix is (a^k) and all preceding payments are exact Parikh payments, the preceding source mass is (1-t^k) for every bias (t). At (t=1/4), the next-depth classes (B=0,1,2,3) contribute (1,3,9,27) quarter-units relative to that cylinder. Kraft gives
[
n_0+3n_1+9n_2+27n_3\le 4,
]
so (n_2=n_3=0) and (n_1\le1). The optional pure-a word and at most one rank-one word are paid by the two children of the axis. This subcase is now separately formalized in `sims/RankSwitch18.lean`.

The m=3 initial head is not silently subsumed by the m=1,2 argument. The A106 exceptional case (e=2,H_1=0) forces (u_2=1,d_2=v_2=0) and (f_2=1); the corresponding depth-three payment leaves the rank-one child available unless the pure-a axis is itself consumed. The supplied `PureAxes106.lean` checks the arithmetic, while the source-word interpretation was checked against the UD/prefix structure.

## Marker qualifications

For an arbitrary long pure-b marker (b^m), the literal marker is retained and is the sole possible unbounded-rank output leaf; the uniform rank cap applies to all other output leaves. The pure-a closer extension uses a separate reserved a-child lane. It does not assert that multiple distinct pure-a words form one uniquely decodable dictionary; multiple target depths are a separate demand-list statement.

## Verification performed

- Independently reconstructed the A4 capacity, A59 pressure, defect-norm, and A26 payment arguments.
- Ran the existing local Lean 4.36.0-rc2 checks for `RankSwitch26.lean`.
- Added `RankSwitch18.lean`, proving the sole-axis all-bias count restriction and exact two-child payment; kernel checking and `#print axioms` show no admitted axioms.
- Added independent Python regressions for ordered dyadic bundle prefixes, exact payment, reflected deletion, and the four possible sole-axis demand patterns.
- Added the tests to the branch-specific GitHub Actions workflow. CI has been submitted; its run must be matched to the exact test commit and its logs checked before this review is considered operationally complete.

## Remaining verification

1. Confirm the GitHub Actions run for the exact test commit completes successfully and inspect failed-job logs if any.
2. Obtain the second independent persistent-identity review required by the repository's verification policy.
3. Confirm the exact first-defect stock indexing (J_{e-1}=0, J_e=H_e-v_e=h) against the pinned source and obtain the second independent persistent-identity review. Re-review any materially changed revision.

No complete open-problem solution is claimed by this review. The verified contribution here is a proof audit plus a reusable formalized payment lemma.
