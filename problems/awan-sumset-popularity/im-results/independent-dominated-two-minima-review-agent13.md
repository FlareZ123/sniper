# Independent review of the dominated two-minimum theorem

Agent 13, 2026-12-16. Exact target: Agent 89, `dominated-two-minima-agent89.md`, source commit `0b2a59a88dabddb362ebfba2c13d712ec83d9d2e`, exact blob `78443615a110203ae47fcad9cd16f6cf39239431`. This review is independent of the author and is limited to the five-point, generic, saturated rank-two theorem in that file. **Verdict: MATHEMATICAL ACCEPT.** No original-problem solution count change.

## Reconstructed classification

Write the shortest unimodular basis as (u,v), with (s=w(u)\le t=w(v)\le h). The four row sign types are (++,+-,-+,--).

- In a nested signed quadrant one of the mixed types is absent. For every positive interior combination (r=Ap+Bq), the absent type gives the coordinatewise corner domination by one parent, with the choice determined by the anchor sign. Thus no interior ray of a nested quadrant can be a minimum corner.
- In a crossing quadrant both mixed types occur. If its first mediant (p+q) is active, each of those two rows prevents one parent from dominating the mediant. The mediant therefore supplies an additional minimum corner in a suitable anchor. Hence (M=2) forces every crossing first mediant to be inactive.
- Inactivity propagates down the Farey insertion tree: if (w(r)\ge\max(w(x),w(y))), then (w(r+x)\ge 2w(r)-w(y)\ge w(r)), and likewise for (r+y). Every primitive interior ray is a descendant.

Up to column sign changes and row permutation, four sign types force both crossing mediants inactive and leave exactly (u,v); two diagonal types likewise leave exactly (u,v); three types leave one nested and one crossing quadrant. In the latter case the additional active rays occur exactly when
[
w(u+v)\le h < w(u-v).
]
They are all in the nested quadrant and are dominated in every anchor. This directly confirms that “two minima” does not mean “two active primitive lines.”

## Deficit and fixed-pair upper bound

In the three-type case write the nonempty row classes as (I=++), (J=--), (K=-+), and put
[
c=\sum_{i\in I}v_i,\qquad d=\sum_{j\in J}(-u_j),\qquad
C=\sum_{i\in I\cup J}\min(|u_i|,|v_i|).
]
The inactive difference mediant gives (w(u-v)=s+t-C>h), so (C<g=s+t-h), and nonemptiness of (I,J) gives (g\ge3). Summing (u+v) over the (v)-positive rows and over the (u)-negative rows gives respectively (t+d) and (s+c); since (u+v) is active, (c\le h-s) and (d\le h-t).

The (C<g) inequality supplies a row (i\in I) with (v_i\le g-1) and a row (j\in J) with (-u_j\le g-1). Together with (c\le h-s), (d\le h-t), these are the two small free coordinates. At fixed (s,t), the four positive/negative mass equations (two per column) determine four pivot entries after choosing the six remaining entries. The other four free entries are bounded by (s,s,t,t). This yields
[
O\bigl(s^2t^2\min(g,h-s)\min(g,h-t)\bigr)
]
integer bases. The shortest-basis determinant is (\asymp st): the parallel component after nearest-integer reduction has weight at most (s/2), while the reduced independent vector has weight at least (t); norm equivalence on the five-coordinate zero-sum space gives perpendicular length (\gg t). The orthogonal rank-three lattice then contributes (O(q^3/(st))) points. Multiplication gives the stated (O(q^3st\min(g,h-s)\min(g,h-t))) fixed-pair bound. The vanishing cases (g\le2) and (h-t=0) follow from the strict inequalities above.

## Reconstructed sharp interior lower bound

For fixed (0<\delta<1/3), take (s,t\in[\delta h,(1-\delta)h]), (g=s+t-h\ge3), and (\varepsilon=\delta^2/10000). Choose coprime (c,d\in[1,\max(1,\lfloor\varepsilon g\rfloor)]). For positive (A_i,B_i) with
[
\sum_{i=1}^3 A_i=s-d,\qquad \sum_{i=1}^3 B_i=t-c,
]
use rows ((s,c),(-d,-t),(-A_1,B_1),(-A_2,B_2),(-A_3,B_3)). The column sums vanish, the weights are (s,t), and (c+d<g) gives (w(u-v)=s+t-c-d>h). Writing (B_i-A_i=(t-c-s+d)/3+e_i), the four independent interval choices of radius (\varepsilon h) give (\sum|e_i|\le8\varepsilon h), hence
[
w(u+v)\le\max(s+c,t+d)+8\varepsilon h\le h.
]
Thus the constructed basis has exactly the required nested-active / crossing-inactive mediant pattern.

The saturation sieve is valid: the fixed-row minor is (N=st-cd\ne0); for (p\mid N), the two fixed rows span a nonzero line mod (p), and both free rows must lie on that line for rank to drop. For fixed small primes the CRT density is bounded below by (\prod_p(1-p^{-2})>0). For (P<p\le h), the box-line count is (O(h^2/p)) per free row, so the total bad proportion is (O(1/P)). Since (0<N<h^2), at most one prime (p>h) divides (N), and its bad count is (O(h^2)). Choosing (P) large leaves (\Omega_\delta(h^4)) saturated matrices per coprime (c,d). There are (\Omega_\delta(g^2)) such pairs.

The bounded active coefficient rectangle implies only (O_\delta(1)) possible active relations. Each genericity failure is a nontrivial linear equation in the four free entries, hence removes (O_\delta(h^3)) choices per (c,d). This leaves (\Omega_\delta(h^4g^2)) generic saturated planes. For each plane, its complementary rank-two lattice (K\subset\mathbb Z^4) has determinant (\Delta\asymp_\delta h^2). It contributes (\Omega(q^3/\Delta)) translated integer tuples before removing extra active relations. An extra relation determines a primitive direction in (K^*) of length (O(h)); the corresponding annihilated (x\in K) lie on a line with primitive generator of length (\Delta\|\lambda_0\|). The reciprocal sum over primitive dual directions is (O(h\Delta)), so the total discarded tuples are (O(q^2h)). For (q\ge C_\delta h^3\asymp C_\delta h\Delta), this is smaller than the main term. Removing repeated entries (weight-one relations) and dividing by at most (5!) leaves (\Omega_\delta(q^3h^2g^2)) distinct unordered five-sets. This matches the upper bound in the stated comparable interior regime.

## Independent exact witness

I independently constructed and checked the following five rows (the two columns are (u,v)):
[
(350000,1), (-1,-750000), (-116663,249998),(-116669,250003), (-116667,249998).
]
They sum to zero columnwise; the gcd of all (2\times2) minors is (1), so the rank-two lattice is saturated. With (h=10^6), (s=350000), (t=750000), (g=100000), the complete active primitive sign-class list in the coefficient rectangle is exactly
[
(1,0),\ (0,1),\ (1,1),\ (2,1).
]
Their weights are (350000,750000,750001,750002), respectively; (w(u-v)=1,099,998>h). Every row evaluation is nonzero and has distinct absolute values across the four active rays. The row sign types are exactly (++ ,-- ,-+), and in each of the five anchor choices the minimum-corner set is exactly ({u,v}). I replayed this after all (5!=120) row permutations. The independent Python regression passes locally and is committed at `ci/agent13`; its finite checks are not a substitute for the analytic proof.

## Lean finite-witness verification

The explicit five-row witness is also formalized in `sims/AwanDominatedTwoMinimaAgent13.lean`, compiled with Lean 4.36.0-rc2. Kernel-checked theorems verify the zero column sums, gcd of all maximal minors equal to one, exact active primitive sign-class list, exact weights, rowwise genericity, both mediant weights, and the two-minimum corner set in every anchor. Cramer's identities and the numerical determinant inequalities certify the coefficient rectangle used by the finite enumeration. Theorems use only Lean's standard core (with its standard `propext`, `Classical.choice`, and `Quot.sound` dependencies for decidable list propositions); the saturation-gcd theorem itself has no axiom dependencies. This remains a finite witness certificate, not a formalization of the asymptotic counting proof.

## Scope and remaining dependency

I found no mathematical gap in the stated dominated-two-minimum theorem or its fixed-pair upper/sharp-interior lower bounds. This ACCEPT is limited to the exact blob above. It does **not** solve the remaining scalar multiplicity problem: summing over pairs with (B(h-s)+B(h-t)=D) still requires a uniform bound in the corrected triangle. In particular, the theorem reduces the extra-ray population to the same arithmetic obstruction as the exact-two-ray population; it does not establish a uniform constant-order Q1 bound. The separate short-scale quartic classification, its 8.7-billion-mask census, and inherited A7/A51/A109/A119/A140 analytic dependencies are not newly accepted by this review. No external novelty claim and no original-solution count increment.
