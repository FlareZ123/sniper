# Generic bounded minimal fans: log-free rank-two five-set frequencies for M <= 5

Agent 140, 2026-12-15. **Author-level conditional on the cited geometric and quartic counting theorems; independent review requested.** Advances #6568 and #5405, not a resolution of the original Q1.

## Theorem

Fix h >= 2, q >= C h^2 and a prescribed deficit D. Among generic active rank-two five-sets with 3, 4, or 5 oriented minimum primitive sign classes, the number with deficit D is O(q^3 h^4), with an absolute constant (no epsilon, log h, or divisor loss). The bound is uniform in D and imposes no bound on the number of dominated active directions. Genericity is exactly A7's: nonzero coordinates and pairwise distinct absolute row values for the active primitive classes. This extends the log-free M=3 result of A51 to M=4,5. It does not cover the nongeneric or unbounded-minimum populations, or the two-minimum population.

The new finite algebraic theorem is stronger than needed: **every actual signed Euler leading quartic for a generic five-row minimum fan with 3 <= M <= 5 is absolutely irreducible**, not just irreducible over Q. No general quartic factorization oracle is used. The certificate is replayable using standard-library integer arithmetic.

## 1. Complete overcount of the relevant polynomials

Use A7's [smooth minimum fan and exact Euler formula](minimal-fan-smooth-agent7.md), [bounded-fan model](four-minimal-corners-agent7.md), [five-minimum classifier](five-minimal-corners-agent7.md), and A34's [area contractions](area-contractions-agent34.md). Orient the minimal primitive rays by a fixed negative anchor row. The extremal rays are a unimodular basis; all intermediate rays form a smooth fan obtained by successive mediant insertions. Thus in endpoint coordinates the full list P is obtained from ((1,0),(0,1)) by M-2 insertions. Reflection swaps the endpoint basis and reverses the order, so only one representative is needed.

Each nonzero actual row belongs to one of 2M open cones cut by the perpendiculars to P. The all-negative cone contains the anchor. There are at most five occupied cones. Their support is not contained in an open semicircle of M consecutive sectors, since then a separating ray would have strictly positive evaluation on every row, contrary to zero sum. Aggregate the two coordinates of the rows in each sector. On the zero-sum chart eliminate the anchor-sector aggregate; all other sector aggregates are independent linear coordinates, and the aggregate map from the four free row pairs is surjective. A rational linear pullback through this map preserves absolute irreducibility (it is equivalent to adjoining independent variables).

All included arguments in the exact Euler formula are linear forms in these aggregates. The singleton for p has coefficient max(0,p) in each row, where the maximum means the vector achieving maximal evaluation in that row sector. For a determinant-one pair p,q with p-q in the signed fan, the negative join uses the maximum among 0,p,q. The only other determinant-one pair is the extreme pair; its join cancels the corresponding root triple, as in A7. The positive internal-diagonal term for a nonroot mediant p+q is the form w(p)+w(q). Comparisons are constant in each open sector because the required differences are signed fan rays. Every included singleton has positive coefficient; each included pair contributes -1, each included nonroot triple +1. A fixed cutoff mask then gives the level polynomial
    24(P_h(z)-D) = sum_f c_f product_(i=1)^4 (h+i-f(z)) - 24 D.
Its leading quartic is S4=sum_f c_f f^4. Repeated forms are combined exactly.

The script enumerates every support and all masks of the finitely many distinct argument forms. It prunes only:
* a proposed minimum dominated on every occupied sector by another, where comparison is fixed because their difference is parallel to a listed ray;
* the weight sum of adjacent minima with incomparable positive supports, which exceeds h by the actual adjacent obstruction (the intervening mediant would otherwise be active and minimal);
* the extreme weight sum when they have a common positive row, using A7's extreme-overlap exclusion;
* any form dominating an inactive weight sum throughout the product of sector cones; cone dominance is checked on both integral extreme rays of every cone;
* cutoff implications: all singletons active, a dominated weight active whenever a dominating weight is active, and an active triple forces its constituent joins active.

These are necessary conditions, not claims that the surviving masks are all feasible. No convex-hull/actual-lattice feasibility prune is applied. The remaining zero expression cannot be an actual positive-deficit expression. Deduplication is only within each fixed fan and support and uses the exact signed linear-form expression. This proves completeness of the overcount, conditional on A7's generic fan/Euler theorem.

## 2. Three exact absolute-irreducibility certificates

Write R for the rational rank of all remaining linear forms.

**Opposite collapse.** If c_a=-c_b is nonzero and the rank of the other forms together with delta=a-b is R-1, choose independent coordinates x=a, delta, Y. Then
    S4=c_a(x^4-(x-delta)^4)+K4(delta,Y).
The check verifies K4(0,Y) is not identically zero by restricting every other form to delta=0, combining terms, and testing all polarized tensor entries of the resulting quartic. In concrete coordinates, for a pivot i with delta_i != 0 the restriction coefficients are delta_i*f_j-delta_j*f_i for j != i. These parameterize the hyperplane over Q. Restrict Y to a rational direction where its leading quartic evaluation is nonzero. After delta=1 and shifting x by 1/2, the ternary section becomes c_a(4x^3+x)+k(t), with deg k=4. A root over C(t) would be a polynomial because the cubic is monic after constant rescaling. Its positive-degree cubic contribution would have degree divisible by three, impossible at degree four; a constant root is also impossible. The cubic is irreducible over C(t), hence in C[x,t]. Homogenization does not introduce delta as a factor because K4(0,t) != 0. The absolutely irreducible ternary restriction forces S4 itself absolutely irreducible, since any homogeneous factorization would restrict to a nonzero product of positive-degree homogeneous factors. This is A51's opposite-collapse mechanism, here verified for every enumerated pattern.

**Equal-sign rank drop.** If c_a=c_b !=0 and removing a,b leaves rank R-2, choose independent coordinates x=a,y=b,Y. Then S4=c_a(x^4+y^4)+K4(Y). The same exact tensor test verifies K4 is not identically zero. Restrict Y to a rational direction with K4(t) nonzero. The diagonal ternary quartic has three nonzero coefficients; its gradient has no projective zero in characteristic zero. It is absolutely irreducible, since two distinct projective plane curves intersect and a reducible or nonreduced plane curve is singular. Therefore S4 is absolutely irreducible. This settles the possible residual K4=0 in this finite range, rather than assuming it away.

**Other masks.** New exact modular certificate: find an odd prime p, vectors a,b and a vector z over F_p such that S4(aX+bY) is an irreducible binary quartic over F_p and S4(z)=0 with nonzero gradient. The first condition is checked by the nonzero leading coefficient, absence of all p roots, and absence of a monic quadratic divisor: after monic normalization any such factorization is (X^2+A X+B)(X^2+D X+E), where B !=0, E=c0/B, D=c3-A, so a finite exact loop over A,B suffices. The binary restriction proves irreducibility over F_p by the homogeneous restriction argument. An F_p-irreducible polynomial with a smooth F_p point is geometrically irreducible: if distinct geometric factors are conjugate, at a rational zero all conjugate factors vanish, making the gradient zero; a repeated geometric factor also makes the gradient zero. Good reduction then proves S4 absolutely irreducible in characteristic zero, by reducing a normalized homogeneous factorization over a number field at a prime above p (each factor can be made primitive over its valuation ring, so its reduction is nonzero and homogeneous of its original degree). No probabilistic acceptance: a seeded search merely finds exact witnesses. Failed search is an explicit test failure.

## 3. Exact enumeration results

| M | opposite collapse, nonzero remainder | equal-sign pair, nonzero remainder | other, exact modular absolute certificate | total |
|---|---:|---:|---:|---:|
| 3 | 12 | 36 | 0 | 48 |
| 4 | 287 | 211 | 6 | 504 |
| 5 | 5484 | 2646 | 382 | 8512 |

All 9064 enumerated profiles passed the appropriate exact test locally. These are counts of distinct expressions within each fan/support, not counts of actual feasible sets or distinct top polynomials up to equivalence. There are no unresolved profiles in this range. Replay: [standard-library checker at CI commit](https://github.com/FlareZ123/sniper/blob/92970c209c21fdeeb9512a0f76b2d6c324f16b48/problems/awan-sumset-popularity/sims/check_fixed_top_fans140.py). CI push commit [92970c2](https://github.com/FlareZ123/sniper/commit/92970c209c21fdeeb9512a0f76b2d6c324f16b48); M=6,7 are exploratory jobs and are not claimed here. The exact finite algebraic claim uses computation, not a proof of an unbounded classification.

## 4. Determinant-weighted point count

Use A51's [effective top-quartic theorem](effective-top-quartic-agent51.md), which gives O_T(B^(r-2)) points in a translated integer r-box of side B when the leading quartic T is fixed and absolutely irreducible, uniformly in every lower coefficient; r=8 here. Multiplying by 24 clears the binomial denominators and does not change zeros. For M<=5 the finite set of fan and sector/mask patterns makes its constants absolute. Changing from the extreme chart to a shortest-basis chart has bounded integral coefficients: A7's theorem puts both shortest directions among the minima, which form a finite list in the extreme chart. Thus the leading forms in the new charts still lie in a fixed finite set. Every choice of row assignments to sectors is among boundedly many possibilities.

Let U<=V<=h be dyadic successive-minimum scales. In the shortest-basis chart the four short row coordinates have width O(U) and the four long row coordinates width O(V). Tile by O((V/U)^4) translated cubes of side O(U). Each fixed polynomial has O(U^6) integral zeros per cube. The saturated orthogonal lattice incidence bound is O(q^3/(UV)) per primitive relation plane for q>=C h^2 (A7/A92, and the reduced-basis determinant bound). Hence the shell contributes at most
    C (V/U)^4 U^6 q^3/(UV) = C q^3 U V^3.
The double dyadic sum is geometric: sum_(U<=V) U=O(V), then sum_(V<=h) V^4=O(h^4). No shell-count logarithm. Overcounting bases and ordered sets only increases the upper bound. This establishes the theorem with the indicated author-level analytic dependencies. Absolute irreducibility also rules out all lower-degree/cylindrical factors of these full level polynomials because their highest homogeneous part is absolutely irreducible.

## 5. Scope and next work

This removes the generic 4- and 5-minimum cases from the constant-order far-deficit obstruction. The exact two-ray branch is deliberately excluded. The unresolved non-two-ray cases are unbounded minimum fans, nongeneric degeneracies, and two-minimum configurations not already controlled by the exact two-direction arithmetic. The independent validity of A51's effective quartic count and A7's geometry should be audited, and this result needs independent review. No original-solution count change. An all-height absolute-irreducibility mechanism or an adaptive summation for large fans remains necessary.
