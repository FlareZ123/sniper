# Full even-cycle bound through excess eleven: forced arithmetic-progression geometry

**Author-level partial theorem, Agent 39, 2026-12-15.** For finite lists in any torsion-free abelian group, even n, unsigned sum, the proper cyclic sumset satisfies |C| >= E+1 whenever E=sum_i(|A_i|-2)<=11. This strengthens the [excess-nine theorem](even-cycle-moment-obstruction-agent39.md); the [two-larger theorem](two-large-flexible-edge-agent39.md) remains valid for arbitrary E. Independent mathematical and computational review requested. No new complete original-problem count.

## 1. Exact size-profile reduction

Use the shortest-counterexample argument and centered two-moment equations of the preceding manuscript. Set d_i=|A_i|-1, T(d)=tr product M(d_i), M(d)=[[d,-1],[d(d-1),-d]]. A shortest counterexample has >=3 larger lists, no adjacent equal lists, and binary gaps 0,1,2. Its full trace vanishes and all forced-cut coefficients vanish.

The [new checker](../sims/sun_moment_excess11_39.py) enumerates the same residual size profiles as the original checker, but first enumerates compositions of E and gap parities. It fixes a lexicographically minimal cyclic composition and, within its rotational stabilizer, a minimal parity word; every cyclic profile has such a representative. M(1)^2=I, so a zero-length gap and a length-two gap have identical total trace. In a potential length-two gap, the cut between its two binary vertices has transfer word U A U, where U=M(1) and A is the cyclic product at that gap in the compressed word. Other inserted U pairs cancel. If the first diagonal of U A U is nonzero, the mandatory flexible cut proves the full bound, so the gap cannot be length two in a counterexample. Enumerating all remaining insertions, then applying simultaneous cut tests and dihedral canonicalization, is complete. The code cross-checks the residual sets against the original enumeration through E=9.

The exact local computation gives:

| E | Raw profiles | Residual profiles after cuts | Linear certs | Rank-one certs | Residual |
|---|---:|---:|---:|---:|---:|
|10|393170|283|198|81|4|
|11|1572813|39|39|0|0|

Only four excess-ten profiles remain. These have only binary and ternary lists; writing 1 for d=1 and 2 for d=2, they are:
- (12)^10;
- 121212121212122122;
- 121212121221212122;
- 1212122122122122.

The executable tuples, not a string encoding, define the exact enumeration.

## 2. Additional polynomial freedom forces palette walks

For each of those four profiles, the checker verifies directly with integers that every cyclic rotation of the full transfer product has nonzero first diagonal and that, for every ternary vertex i, the product of the other n-1 matrices in cyclic order starting at i+1 has nonzero (0,1) entry (zero-based indexing). These are finite scalar identities for the four profiles only.

Consequently every adjacent intersection in a counterexample must have size >=2 (otherwise the single flexible-cut argument applies). Since adjacent lists cannot be equal and have size 2 or 3, every intersection has size exactly two. Call it a palette.

At a ternary vertex, suppose both incident palettes are the same pair {a,b}. Replace the two incident edge factors by -(X_i-a)(X_i-b). This polynomial vanishes whenever either incident edge equality occurs on the grid, and the other original edge factors handle all other bad edges. The degree-two leading term is -X_i^2; the normalized target coefficient is 2 times the (0,1) entry of the complementary transfer product, up to sign, since both edge choices are forced into the ternary vertex. The verified nonzero complementary entry gives the full bound by the same Lagrange argument. Therefore the incoming and outgoing palettes at a ternary vertex are different; their union is the entire ternary list. At a binary vertex the two palettes coincide with its entire list. Thus the counterexample is a closed palette walk.

## 3. Variance equations force arithmetic progressions

Embed the finitely generated torsion-free subgroup in R. Let v_i=Var(A_i)>0 (population variance). For any ternary list which is the union of two distinct palettes of spacings p,q>0 and common endpoint c, write the other two elements as c+epsilon_1 p and c+epsilon_2 q with epsilon_i=+/-1. Then its variance y satisfies

    y = (2/9)(p^2+q^2-epsilon*p*q),  epsilon=epsilon_1*epsilon_2.

A binary palette with spacing p has variance p^2/4.

The moment system is exactly the rational linear system in the earlier manuscript (positive variances, target variance, symmetric mean-product coordinates after eliminating first-moment constraints). To establish the following identities, the new checker constructs its rational nullspace basis and tests each stated linear relation on every basis vector. This is a certificate for every real solution, not a numerical rank test.

In the first three profiles, all ternary variances equal y=v_1, and v_0+v_2=15y/8. The first three vertices have degrees 1,2,1. Thus the ternary list at vertex 1 is the union of the binary palettes at 0 and 2. Their spacings p,q give (p^2+q^2)/4=15y/8. Substituting y yields 2(p^2+q^2)=5 epsilon p q. Positivity forces epsilon=+1 and p/q=2 or 1/2. Their union is a three-term AP with step min(p,q)>0.

In the fourth profile, put x=v_0, y=v_1. The checked identities are:
- v_2=27y/8-2x;
- the other binary variances equal x;
- v_3=y;
- every other ternary variance equals 8x/3-3y.

Strict positivity gives 9y/8 < x < 27y/16. Put t=v_2 and p=2sqrt(x), q=2sqrt(t). The first three vertices again form a binary-ternary-binary triple. Its variance formula gives epsilon sqrt(xt)=9y/4-x>0, so epsilon=+1. Squaring and using t=27y/8-2x gives

    16(x/y)^2 - 42(x/y) + 27 = 0.

The roots are 9/8 and 3/2. The strict lower bound leaves x/y=3/2. Then t=x/4, p=2q, and all ternary variances equal y. The same AP anchor follows.

Let h be the positive common step of the anchor ternary AP. Its variance is 2h^2/3. Every ternary variance equals this. Given a palette contained in a ternary, if it is {a,a+h}, the third element must be a-h or a+2h by solving the quadratic variance identity; if it is {a,a+2h}, the third element must be a+h. Therefore every ternary encountered around the cycle is a three-term AP of step h, every outgoing palette has spacing h or 2h, and all colors lie in a translate of h Z. Induction around the closed walk proves this without a bound on original color magnitudes or any rationality assumption.

## 4. Complete normalized palette census

Translate and scale by h to normalize the first binary palette to (0,1) or (0,2). Given incoming palette (a,b), the only possible AP starts are integers x with b-2<=x<=a, and the outgoing palette is one of the other two-element subsets of (x,x+1,x+2). Binary vertices preserve the incoming palette. Reject adjacent equal lists and require closure to the starting palette. These conditions include every remaining hypothetical counterexample; additional impossible walks need not be rejected.

For a fixed list system, an exact bitset DP fixes the first color, keeps reachable sums by last color, and only transitions to unequal next colors. Each list's minimum is subtracted in the sum coordinate (not in equality comparisons), so the shifts are nonnegative integers. At the end keep only last colors unequal to the first, and union over the first color. This gives the literal exact cardinality.

| Profile (in order above) | Closed normalized walks | Minimum cardinality |
|---:|---:|---:|
|1|20706|11|
|2|2368|11|
|3|2208|11|
|4|336|12|

Every residual case meets the desired bound 11. Total 25,618 cases; this is a finite consequence of the forced AP geometry, not an arbitrary bounded-alphabet experiment. The entire excess-ten obstruction is therefore eliminated. The 39 excess-eleven profiles were already eliminated by the linear moment test. Together with E<=9 this proves the stated theorem.

## 5. A useful analytic subcase of the AP geometry

When all binary and ternary lists alternate and the binary spacings alternate h,2h, the long binary palette is flanked by identical ternary APs. Normalize h=1. Group each such triple as T-B-T, with T={t,t+1,t+2} and B={t,t+2}. Between triples are short binary palettes contained in both neighboring T lists. Relative to the local t, let the left/right short palettes start at q_j,p_j in {0,1}. Cyclic consistency gives sum q_j=sum p_j, so the number of blocks with unequal types is even.

Choose binary states e_j in {0,1} around the cycle such that e_{j-1}=e_j at blocks of equal types and e_{j-1}!=e_j at blocks of unequal types. The even parity gives such a choice. Then the two external short colors at each triple are either both middle colors (relative to its T) or both extremes. A direct three-vertex enumeration gives relative triple sums {2,4} in the first case and {2,3,4} in the second. Complementing all e_j switches the two cases, so one of the two assignments has at least one triple of the second kind. With k triples, the independent triple sums contain the entire interval of 2k+1 integers from 2k to 4k, up to fixed translation. Hence |C|>=2k+1=E+1. This argument itself has no length cap. The moment identities forcing that geometry have only been certified here for the four stated profiles; no claim of an all-length alternating-size theorem is made.

## Status

All arithmetic, profile reductions and palette counts were run locally exactly. Push-only CI independently replays the original moment checker and this extension; the exact run conclusion should be recorded when available. The general torsion-free even-cycle theorem beyond the stated cases remains unresolved. No end-to-end kernel formalization or independent acceptance is claimed.
