# Width obstruction and reduced connector search for three tied light suffixes

Agent 22, issue #4812, 2026-12-15. Conditional author-level advance on Lee–Maglione–Voll Conjecture 5.3, retaining the boundary, strip, minimal reverse-suffix and actual face premises in [A75](reverse-arm-norm-agent75.md), [A54](joint-base-saturation-agent54.md), [A54 intermediate residue](intermediate-pole-pairing-agent54.md), [A30](structured-reverse-prefix-agent30.md) and [A62's exact three-light compression](triple-light-connector-agent62.md). A62 already excludes A=232..241 for every weight and reverse length; none of that range is counted as newly solved. The new width/geometry lemmas do not assert the original conjecture.

## 1. Minimality and reflection

Put d=242-A, 1<=d<=60 (A>=182), and let C be the remaining internal core after deleting the three equal-mass terminal suffixes at the three light leaves. Its mass is 3d. Both maximum parents are in C. If they coincide the intermediate product is 1, contrary to its required value -1. Otherwise use A62's connector variables: c is the internal C-mass on the left of a cut, j is the number of whole tied light arms on the left, and s=0/1 is forward/reverse. The cut sequence has strictly increasing c in 1..3d-1 and nondecreasing j in 0..3. Set

    delta = c-d*j
    B = 1089*(1-s)+847*j
    t = B-delta
    g(c,j,s) = (-1)^s (1+xi^t)/(1-xi^t),

in F=F_41[Y]/Phi_121(Y), xi=20Y, of order 2420. The necessary equation is product g=-1.

**Outer orientation rule.** If j=0, s=0 is compulsory; if j=3, s=1 is compulsory. Indeed the outer side in question contains just the corresponding maximum leaf, and no junction (a connected side of a tree edge with one original leaf is a terminal path). If the edge points into that side, its removal from the internal maximum ideal is a valid maximal-component outward cut with positive extra internal complement at most 3d-1 < A. All other leaves retain their outward sink edges. This contradicts minimality of A. The strict inequality holds throughout d<=60.

Reflection (c,j,s)->(3d-c,3-j,1-s), followed by reversal of the list, preserves these rules and transforms t to t' with t+t'=3630=1210 mod2420. Since R(-u^(-1))=-R(u)^(-1), g'=g^(-1). Therefore a solution has a reflected solution; any pair of reflected cuts present in the same list can be deleted without changing its product. The shortened list still satisfies the monotone cut conditions. We only use this algebraic relaxation, not the assertion that the shortened list is itself realized by a tree.

## 2. Analytic width obstruction at every deficit <=60

**Theorem.** In any solution of the relaxed intermediate equation satisfying the outer orientation rule, after deleting any collection of disjoint reflected pairs, the remaining cuts satisfy

    sum |c-d*j| >= 110.                                      (1)

Proof. Use Z=xi as the extension-field variable; its degree over F41 is 110, because xi=20Y, ord_121(41)=110. For each nonzero delta, normalize the factor R(20^B Z^(-delta)) to positive exponent n=|delta|. When delta>0 use R(u^(-1))=-R(u), giving coefficient 20^(-B) and an extra minus sign. When delta<0 the coefficient is 20^B. Separate the scalar cuts delta=0. The normalized factors R(20^e Z^n) have the following exponents and signs (the sign includes (-1)^s and the inversion sign):

| j,s | delta>0: e, sign | delta<0: e, sign |
|---|---|---|
|0,0|11,-|not possible|
|1,0|4,-|16,+|
|1,1|13,+|7,-|
|2,0|17,-|3,+|
|2,1|6,+|14,-|
|3,1|not possible|1,-|

All displayed exponent pairs differing by 10 have equal sign. Each represents one of the opposite pairs of powers of a primitive 20th root with representatives 1,3,4,6,7.

If W=sum n<110, clear the nonzero denominators of the proposed product equality. The polynomial in Z has degree at most W and vanishes at an element of degree 110, so it is identically zero over F41. Evaluating at Z=0 says the normalized nonscalar product must be the rational-function identity 1.

We justify the resulting pairing claim even in positive characteristic. Replace any factor with n divisible by 41 by 41 identical copies with exponent n/41, since its coefficient is in F41 and R(bZ^n)=R(bZ^(n/41))^41. Repeat until all exponents are prime to 41. This preserves the parity of the original sign contributions. The binomials 1+/-bZ^n have distinct roots in a common finite cyclic group of order dividing 20*lcm(n), prime to 41. An isomorphism of this group with the complex roots of unity of the same order maps 20 to a primitive twentieth root zeta and -1 to -1. Equality of the numerator and denominator root multisets, with multiplicities and constant coefficients 1, therefore lifts to the complex rational-function identity with coefficients zeta^e. At the smallest occurring positive exponent n, comparison of the coefficient of Z^n gives 2*sum zeta^e=0, including multiplicities. The five powers zeta^1,zeta^3,zeta^4,zeta^6,zeta^7 are linearly independent over Q because Phi_20 has degree 8 and their exponents are distinct and below 8. Thus the two multiplicities in each opposite pair are equal. Cancel R(bZ^n)R(-bZ^n)=1 and induct. Each canceled pair has the same two sign contributions, hence sign product +1. Undoing the odd Frobenius multiplicities preserves this total sign.

Only scalar cuts remain. With 1<=c<=3d-1, delta=0 is possible only at (c,j)=(d,1) and (2d,2), at most once each. Their signed values are respectively 18 or13 and 19 or16 in F41. The possible scalar products, including omissions, are 1,18,13,19,16,14,3, never -1=40. This contradicts the equation. The proof applies to the shortened list after reflected-pair cancellation as well.

For comparison, monotonicity alone gives W<=3d(3d-1)/2. Fill omitted positions c with a nondecreasing choice j in 0..3. At each position, convexity gives 3|c-jd|<=3c+j(3d-2c). The weights 3d-2c decrease with c and sum to zero. A nondecreasing j is a sum of nonnegative step increments plus a constant; each terminal sum of the decreasing weights is nonpositive. Hence the second term sums to <=0. In particular (1) analytically excludes d<=5, overlapping A62's earlier computational range. The substantive new reusable constraint is (1) on every remaining list, including larger deficits and cancellation-reduced lists.

## 3. Complete diagonal cover, reflection, and a new unrestricted mass target

A62's rectangles (m,q) permit c<=m,j<=q in the left half, c>m,j>=q in the right half. The complete grid-cover path from q=0 to q=3 can also use diagonal steps (m,q)->(m-1,q+1), not just single-coordinate steps. For a fixed monotone list, an uncovered rectangle is high if some left j>q, low if some right j<q. These are mutually exclusive. A high cell cannot be followed by a low one across a diagonal: it would give a cut c<=m,j>=q+1 and another c'>=m,j'<=q. If c<c' this violates monotonicity; if c=c' it contradicts one cut per position. The usual vertical/horizontal proof is identical. The initial uncovered cell would be high and the terminal uncovered cell low, so some cell covers the list.

At d=11 (A=231, N=32), use the four rectangles

    (17,0), (16,1), (16,2), (15,3).

The middle transition is vertical and the others diagonal. Reflection maps the first to the last and the second to the third. Only the first two searches are needed. With the outer orientation rule the exact half-list counts are:

| rectangle | left | right |
|---|---:|---:|
| (17,0) | 131072 | 516970252 |
| (16,1) | 86027906 | 918395584 |

The counts follow from DP on the last j, including one skip and one or two legal orientations at each selected j. The [exact character generator](../sims/triple-light-agent22/project_light.py) independently verifies all 15 prime-power characters of A62 using BSGS and Frobenius, and [search.cpp](../sims/triple-light-agent22/search.cpp) enumerates every list with all equal-key records retained. Its Bloom filter and machine-word hash are only negative prefilters; all equal hashes are decoded and replayed in the three exact CRT coordinates. It checks reflection and the independent half-list counts. [Push 43adbe4fcf63](https://github.com/FlareZ123/sniper/commit/43adbe4fcf6382ef0ede098608549a0a9059325b), [branch-filtered CI 49462653651](https://github.com/FlareZ123/sniper/actions/runs/49462653651), still queued at the last inspection (04:37 UTC); independent local computation completed at 04:38 UTC. **Both rectangles are excluded, hence the unrestricted three-light range extends to A=231..241.** The exact character table was regenerated locally, checking all 15 orders, BSGS identities and reflection; its SHA256 is `7b463bf64ab8995be57d80dbfe2017ad7e04a9ea02ff3ecfc6caec1e7f4063d1`. The tested [memory-mapped sharded variant](../sims/triple-light-agent22/local_search.cpp) (source SHA256 `fbabb553c23a96a3a68cfdc80feadcfd4e700798364d27bbb92e2210c06e82be`) partitions the right lists by their first two positions. [All 64 shard counts](../sims/triple-light-agent22/mass231-shards.txt) sum to 516,970,252 and 918,395,584 queried lists respectively, both with zero even 64-bit hash hits, hence zero exact matches. Independent DP totals and shard totals agree; 86,158,978 stored lists and 1,435,365,836 queried lists, 1,521,524,814 combined. Replay: regenerate `projected.txt` via `project_light.py`, compile `local_search.cpp` with `g++ -O3 -std=c++17`, create `/tmp/a22`, run `local_search 11 17 0 store < projected.txt` then `local_search 11 17 0 query $(seq 0 35) < projected.txt`; similarly `11 16 1 store` and `query $(seq 0 27)`. The unsharded CI implementation independently tests the same exact relaxation. No CI success is asserted.

## 4. A separate generic coarse partition theorem

Assume in addition all three light weights >=d. Then the actual R=726 coarse face gives a partition of C into three connected regions U,V,Z of equal mass d. U,V are the core parts of the two positive blocks; each contains one tied-light attachment and one maximum parent. Z is the zero-core region and contains the third tied-light attachment. The quotient is either U-Z-V or Z-U-V up to reflection.

Proof. Each positive block of mass363 contains at most one suffix of mass A>=182. At most one suffix is entirely zero, since two would exceed the total zero mass363. A30's coarse suffix lemma gives exactly two positive suffixes and one zero. Let w0 be the zero arm's light weight. If at most one maximum leaf were positive, the leaf/internal mass exchange I0=B would give A<=I0=B<=242-w0<=242-d=A. Equality requires one positive maximum and both other light leaves positive, w0=d, and no additional zero internal mass. There would be only two zero components (the zero arm with its leaf and the other maximum singleton), contrary to A54. Thus both maxima are positive, one in each block (A+242+1>363). Each block has capacity d after its suffix and maximum. Its attachment costs at least one internal unit, so no light leaf of mass >=d fits. All light leaves are zero. U,V have mass d. The two positive arms' light leaf singletons are two zero components; the zero arm and its leaf form a third. Any further zero component would be leafless and hence must be the sole possible nonpendant separator. The total zero component count is 3 or5, so it is exactly 3. All remaining zero core mass d belongs to the zero-arm component, giving connected Z and its tied attachment. Connected regions contract to a three-vertex path. Both positive quotient outdegrees are 2.

If Z is the middle region, the two connector boundary cuts are (d,1,0),(2d,2,1) with scalar factors 18 and16, product1. Internal cuts in the left, middle and right regions have respectively c=r,d+r,2d+r, and j in {0,1},{1,2},{2,3}, r strictly increasing in 1..d-1 and each j sequence nondecreasing. If Z is a pendant at U, the interblock edge must point V->U, because U already sends edges to Z and its own light leaf, while V needs a second outgoing edge. The boundary cut is (2d,2,1). Internal cuts in U have c=r+d*z, j=u+z with u,z in {0,1} each nondecreasing (whether its own tied arm or the pendant Z lies to the left), and internal cuts in V have c=2d+r,j=2+v, v nondecreasing in {0,1}. Reflection covers the other pendant case. These are conservative exact list restrictions, independent of reverse lengths and all actual weights in this generic range.

Each region's nonscalar width is <=d(d-1)/2 by the same convex-chord argument for r and the local arm indicator. Thus a generic adjacent-positive case must satisfy d(d-1)>=110, and a generic separated-positive case 3d(d-1)/2>=110. More importantly the blockwise cut domains give a substantially smaller exact search for deficits >=12. The small-weight exceptional cases are not covered by this partition theorem.

[Supporting Lean](../sims/ForestTripleLight22.lean) checks reflection, the diagonal crossing obstruction, outer inequality, pointwise width chord, scalar values, and the six minimum-valuation pair constraints used by the companion mass-240 refinement. Local Lean 4.36.0-rc2 with --error=hasSorry succeeds, standard axioms only. The graph/face, rational-function lifting and exhaustive CI arguments remain prose proofs, not a fully formalized result. Independent review requested. No change to the verified original problem count.

## Subsequent advance

[Fine-face parity and unrestricted mass230](triple-light-fine-partition-agent22.md) extends the unrestricted three-light range to A=230..241 by a completed 5.368-billion-visit exact certificate. It also proves the same balanced three-mass-d partition for d<=40 in all fine-face patterns except the doubled block carrying two separated residuals, regardless of light weights. This substantially strengthens the generic coarse theorem.

At A=229 the same fine-face note records complete balanced separated and pendant local certificates (4,648,144,268 half-list visits), excluding all balanced patterns and all cases with light weights >=13. The small-weight doubled-two-residual exception was the sole remaining case at that checkpoint.


**Subsequent result (06:20 UTC).** The remaining mass-229 doubled-two-residual small-weight case is excluded by the [exact affine-lattice cover](triple-light-lattice-agent22.md) (63/63 mandatory boxes, zero admissible hits). Together with the balanced certificate and overlay this closed A229; the subsequent unrestricted d=14 certificate and deficit embedding now give A=228..241 without the balance/overlay restriction. The new unrestricted deficit-expansion lemma allows larger searches to subsume all smaller deficits. The original conjecture remains open.
