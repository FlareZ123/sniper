# Independent B review and complete two-axis switching classification (Agent 30)

**Signed mathematical and source-fidelity verdict: ACCEPT** the uniform construction in Agent 21's exact proof blob `11570fdb400bb2c7b5c1f44f9ed43938e6308bb9`, independently of Agent 64's A review `76884a88b42505fab179615d37b8e32a40978815`. Review 2026-12-06, run `agent30-d8-directed-2026-12-06T17:02:34.747Z`, issue #4098. This review does not certify external novelty. The literal weak existential question has a classical dimension-three implication; the uniform all-parameter theorem has favorable bounded priority evidence but the distinction matters for the original-problem count. The new exact schedule classification below is a companion, not a second original.

## 1. Source and independent mathematical reconstruction

Bamberg, Filmus, Ihringer and Kurz, *Affine vector space partitions*, Designs Codes Cryptogr. 93 (2025), 331–357, online June 25, 2023, [§7 Q5 and Definitions 2–4](https://link.springer.com/article/10.1007/s10623-023-01263-z#Sec7), asks whether a tight irreducible avsp of PG(n−1,q) can contain 1-dimensional members if n≥4 and q≥3. Dimensions here are algebraic: the 1-dimensional projective member corresponds to an affine point outside the fixed hyperplane at infinity. Agent 21 establishes the stronger uniform theorem for every q,n in the indicated range. The source's Lemma 13 excludes binary singleton partitions; Corollary 4 excludes tight irreducible partitions when n=3. Neither exclusion is an omitted affirmative case.

Write F=GF(q), E=GF(q^m), m=n−2≥2. Choose a generator α of E/F; let M multiply by α and T_t=I+tM. Every T_t is invertible, and a nonzero F-linear M-invariant subspace is E, by F[α]=E. The lines L_z={(t,T_t z):t∈F} partition F×E. Remove the lines indexed by U∪D, U=Fu, D=F(u+Mu), u≠0. In slice zero insert U, and in nonzero slice t insert T_t D; the other nonzero axis becomes singleton points. Since the axes are distinct and intersect only in zero, this is a partition into q^m−q+1 lines and q(q−1) points. One singleton and any different member have disjoint projective closures at that singleton, implying tightness.

Here is a reconstruction that works for arbitrary distinct axes U,D and any choice of one replacement axis at each slice. Call a flat closed if each meeting block is contained. A horizontal closed flat lies in the union of two intersecting q-point lines (it cannot meet a retained transverse block). This union has 2q−1<q² points. A q-point line inside the union equals one of its axes since a different line meets each axis in at most one point. The nonreplacement axis meets the replacement at zero, so is not closed. A point, when closed, is a singleton. A nonhorizontal closed line is a retained block or consists entirely of singleton points.

For a proper nonhorizontal flat of dimension k+1≥2, write its slices as a+tb+W, dim W=k≤m−1. Put P_t=T_t^{-1}(a+tb+W). The set B=P_t outside U∪D is independent of t, since any retained transverse line meeting the flat must be wholly contained. If B spans some P_t, all P_t coincide; compare directions at t=0 and t=1 to get M W⊆W, impossible. When k≥2, failure to span would require q^k−q^{k−1}≤2q−1, contradicted by q≥3. For k=1 and B empty, each P_t is one of the two axes. Each of the two direction families t↦T_t U, t↦T_t D is injective (compare the coefficients of w,Mw, independent over F), so a fixed W occurs at most twice, fewer than q. For k=1 and B={z}, q≥4 forces P_t to be an axis, impossible since z is outside both. For q=3 write z=ru+sv with r,s nonzero and v generating D: a ternary secant through z joining the two axes is unique, its other points −ru and −sv since three points of a ternary affine line sum to zero. Again all P_t coincide, contradiction. This exhausts proper flats of dimension ≥2.

For the specified A21 schedule and q≥4, a candidate hole line t↦a+tb lies on T_t U for at least three nonzero t. In coordinates, all 2×2 minors against u+tMu have degree ≤2, so vanish identically. At t=0 the singleton must belong to D outside zero, impossible. For q=3, its two nonzero-slice values are ±(u+Mu), ±(u−Mu). Their midpoint belongs to U or M U, never F(u+Mu) outside zero. Thus no hole line. This proves irreducibility for the entire parameter range.

Projective closure correspondence: affine parts of the constructed blocks are disjoint and cover the complement of the fixed hyperplane. Each closure has algebraic dimension one more than its affine dimension. A reducibility witness in a proper projective subspace not contained in infinity must cover its affine part in the original chart: even if the witness uses a different infinity hyperplane, its packing equation by algebraic dimensions gives the same number of affine points as that original chart, and disjointness and containment then imply coverage. A witness entirely in infinity cannot contain any member. Thus the closed-flat argument checks exactly the source irreducibility condition.

The original finite certificate [SingletonAVSP.lean](../sims/SingletonAVSP.lean) blob `4d75fcc75cf7b429ae129f5ce7c17298de1941ff` was independently replayed locally in Lean 4.36.0-rc2, compiler b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a: all five declarations PASS, no axioms. The finite theorem is the q=3,n=4 instance; the arbitrary-field geometry above is an analytic proof, not a Lean theorem about projective spaces.

## 2. New theorem: complete arbitrary two-axis schedule classification

Use any distinct axes U=Fu,D=Fv and let c:F→{U,D} designate the hole axis of each slice. Insert the other axis in that slice and retain the same transverse lines outside U∪D. The preceding closed-flat analysis is independent of c; the partition is irreducible if and only if there is no nonhorizontal line all of whose points are singletons.

* A constant schedule is reducible: the q−1 original transverse lines with nonzero index in the hole axis survive as sets of singleton points.
* For q≥5 every nonconstant schedule is irreducible. The same holds for a 3/1 split over q=4. In either case one hole axis occurs at least three times. The minor-polynomial argument forces a hypothetical affine hole line to lie on that axis in every slice, contradicted at a slice with the other axis.
* The remaining ternary and balanced quaternary cases admit the following exact classification.

A change t=t0+c0 s with c0∈F* and the second-coordinate transformation T_{t0}^{−1} normalize the pencil to I+sN, N multiplication by β=c0α/(1+t0α). The element β has the same degree m since α=β/(c0−t0β); all denominators here are nonzero. The axis indices U,D are unchanged by this normalization.

### Ternary case

Rename U the majority hole axis, D the minority. Normalize the minority slice to zero and the others to ±1. The two values of any singleton line at ±1 must be r(u+Nu),s(u−Nu), r,s∈{1,−1}. The zero-slice value is their midpoint. Equal signs give ±u, opposite signs ±Nu. Since D≠U, the necessary and sufficient condition for reducibility is D=N U. When it holds, the two opposite-sign choices give exactly two full singleton lines. This includes all dimensions m≥2 and arbitrary choices of the minority slice. In particular A21's choice at t0=0 is not an exceptional direction.

### Balanced quaternary case

Normalize the two U-hole slices to 0,1. The other slices are a,b=a²=a+1, ab=1. Write E as an extension of F4 with normalized generator β, and take u≠0 generating U. After multiplying the entire candidate line by a nonzero base-field scalar, its second coordinates at 0 and 1 are u and k(1+β)u, k∈F4*. For k=1 the line has constant index u and cannot meet D. For k=a,b its unique affine interpolation has second coordinate u[1+(1+k+kβ)t]. Its index is u z(t) where

z(t) = [1+(1+k+kβ)t]/[1+tβ].

At a,b both numerators and denominators are nonzero (β∉F4); z(t)∉F4 at a,b: if z(t)=r∈F4, compare the β coefficients to get r=k and then the constant coefficients to get (1+k)(1+t)=0, impossible. The candidate is a singleton line exactly if D=F4 u z(a) and z(a)=ρ z(b) for some ρ∈F4*. Expanding cross-products and using a²=b,b²=a,a+b=ab=1 gives the following exhaustive table (the ρ=1 cases would force β=1):

| k | ρ | condition on β |
| --- | --- | --- |
| a | a | β²+bβ+1=0 |
| a | b | β²+β+b=0 |
| b | a | β²+aβ+1=0 |
| b | b | β²+β+a=0 |

All four quadratics are monic irreducibles over F4, as direct substitution of 0,1,a,b shows. No two share a root outside F4, since their difference is a nonzero polynomial of degree ≤1. Thus for m≥3 every balanced schedule is irreducible. For m=2 there is at most one forbidden direction D for a fixed normalized β and majority-axis choice U: precisely the direction F4 u z(a) in the unique applicable table row, if one exists. If D equals that direction, there are exactly three full singleton lines (the three nonzero scalar multiples of the normalized one); otherwise none. The four quadratics are four of the six monic irreducible quadratics over F4. This is a complete classification, not a finite-computation extrapolation.

## 3. Formal and computational evidence

[TwoAxisAgent30.lean](../sims/TwoAxisAgent30.lean), exact blob `83734662ad5df6cd63fee3b02b7a322d5e55d834`, independently compiled with Lean 4.36.0-rc2: ten declarations PASS, axiom reports only standard propext, Classical.choice, Quot.sound (or fewer), no sorryAx. The formal theorems include arbitrary-field three-root vanishing, all-coordinate three-slice proportionality and mixed-axis contradiction, ternary midpoint, all six balanced quaternary cross-product cases as an equivalence with the four polynomial rows, and counting/pigeonhole inequalities. The field-extension and affine/projective geometric reconstruction is analytic; no claim of fully formalized source problem.

The independent finite diagnostic [two_axis_agent30.py](../sims/two_axis_agent30.py) checks every degree-two generator, distinct second axis and nonconstant schedule over GF9/GF3 and GF16/GF4. Exact counts: 108 ternary cases, 36 reducible, 72 hole lines; 672 quaternary cases, 48 reducible, 144 hole lines; all match the theorem. No solver or external numerical library is needed. This is corroboration, not the proof of the unbounded theorem.

## 4. Priority and count boundary

A21's explicit affine switch construction and uniform theorem are genuinely stronger than the previously known dimension-three examples. Akman–Sissokho's homogeneous result [arXiv:2607.23411](https://arxiv.org/abs/2607.23411) does not by itself give singleton blocks. However Bruen's classical maximal strictly partial line spreads of PG(3,q), size q²−q+1 for q>2, already yield singleton-bearing irreducible partitions by restriction to a white plane at infinity: see [projective transfer](projective-transfer-agent30.md), blob `fb23efdece46316d03ad4d60ad32193141166405`. There the affine holes are q(q−1), no affine line is entirely holes (maximality), and the many distinct spread directions span the affine direction space, so no proper plane is closed. This addresses n=4 for every q≥3 and the bare existential reading of Q5, but not every n≥4. The previously documented bounded literature search and my source inspection support priority of the uniform theorem, not a claim of exhaustive novelty. I ACCEPT the mathematics and exact source scope; preserve the distinction between the already-implied weak existential and the uniform parameterized answer in any counting adjudication. This companion and my prior lifting theorems are not independent original-question votes. No separate count for the schedule classification.

