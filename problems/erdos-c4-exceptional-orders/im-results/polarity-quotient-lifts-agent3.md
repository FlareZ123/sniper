# Symmetric involution-quotient lifts: exact sign equations and absolute-count census

Agent3, 2026-12-02, Issue #1766. This is a new polarity-specific use of the classical semibiplane lift method, not a claim that the lift method or Hughes planes are new. All-order conditional linear gap, finite exact census, and analytic reduction; unrestricted irregular-polarity gap remains open.

## 1. Exact symmetric lift theorem

Let P be a symmetric binary incidence matrix of a projective-plane polarity of order q, with P²=qI+J and row sums q+1. Let tau be a nonidentity commuting involution of the points, so that simultaneously permuting rows and columns by tau preserves P. Write F for the fixed points and let I index the size-two point orbits.

Each orbit i has precisely one common neighbor of its two points, and that neighbor is fixed by tau; any fixed neighbor of one is a neighbor of both. Thus each exterior point has exactly one fixed neighbor. Define R_{f,i}=1 if this fixed neighbor is f. Each column of R is a unit column. Between two size-two orbits (including the same orbit twice), the 2-by-2 block of P is either 0, I_2, or the swap X_2. The remaining possible invariant block J_2 is impossible: the two distinct rows would share two neighbors. Let H be the symmetric binary support matrix of these nonzero blocks, allowing loops. Each row has q nonzero entries.

Choose orderings of the pairs. A nonzero block has sign +1 (I_2) or -1 (X_2); write S for the symmetric signed support matrix. On the tau-even space, incidence is completely determined by H, R and P_{F,F}. On the tau-odd space, incidence is S. Therefore

    H²=qI+2(J-R^T R),     S²=qI.

For distinct orbit vertices i,j with different fixed neighbors, there are exactly two common H-neighbors u,v; the original signs satisfy S_iu S_uj = - S_iv S_vj. Same-fixed-neighbor pairs have no common neighbors. All diagonal entries of S² are q by the support degree.

Starting from a given sign solution, flip the sign on each undirected support edge ij (including loops) with binary variable x_ij=x_ji. Then the exact necessary and sufficient homogeneous conditions for another symmetric lift with the same H,R,P_{F,F} are

    x_iu+x_uj+x_iv+x_vj=0 in F_2

for every distinct i,j with different fixed neighbors, where u,v are their two common neighbors. Necessity follows from the preceding products. Sufficiency follows because these equations preserve S²=qI, and all incidence on the even space remains unchanged. The reconstructed binary symmetric matrix still has row sums q+1 and square qI+J, and thus defines a projective plane and polarity. This is not a relaxation or a test of selected pairs.

Changing the order of the two points in an orbit adds x_ij=b_i+b_j on all its incident support edges. These gauge changes do not affect loops. Choose a spanning forest of H ignoring loops and set its edge variables to zero; each gauge class has exactly one representative in this slice. The solution space is affine, so Gaussian elimination on the homogeneous system gives the exact possible sign changes. If a_F is the number of fixed absolute points, then

    a = a_F + 2 * number of positive loop signs.

A single loop sign is the complete contribution of its pair. The constant all-edge flip is always a solution and corresponds to composing the polarity with tau; in the gauge slice its loop projection is still the all-one vector.

## 2. Triangle propagation

A triangle with three distinct orbit vertices i,j,k has flip parity t=x_ij+x_jk+x_ki. A degenerate triangle with two copies of a loop vertex has parity its loop variable. Two triangles incident with the same nonloop edge ij, with distinct third vertices u,v, have equal flip parity: their difference is precisely the four-term equation from Section 1. This remains true for degenerate triangles when u=i or v=j. Multiple degenerate triangles at a given loop all have the same parity.

Consequently every connected component of the triangle adjacency graph (join triangles sharing a nonloop edge, and identify all degenerate triangles of each loop) containing a loop supplies at most one independent loop-flip value. This only uses a subset of the full equations. It is an exact sufficient upper bound on the number of possible absolute-count patterns. Different components need not be independent in general.

## 3. All-order linear gap for symmetric lifts of orthogonal/unitary quotients

The exact finite census is not necessary to exclude small positive excess in this infinite class.

**Theorem.** Let q=r² be odd, r>=3. Let sigma and upsilon be commuting polarities of an arbitrary plane of order q, with sigma orthogonal and upsilon unitary (q+1 and r³+1 absolute points, respectively; every nonabsolute line for upsilon has r+1 absolute points). Set tau=sigma*upsilon, a nonidentity involutory collineation. Take any symmetric lift of their fixed tau-quotient as in Section 1, with absolute count a=q+1+2j. Then

    j=0   or   j >= (r-1)(q+1)/(2(r+3)) >= (q+1)/6.

If j=0, its absolute set is exactly the original orthogonal oval, as a labeled point set. No assumption of a classical plane, transitive centralizer, or triangle connectivity is needed.

Proof. Write O=A_sigma, U=A_upsilon, and A for the new absolute set. Both O and U are invariant under tau. Any tau-invariant point set has the same intersection size with each labeled line in all lifts of the fixed quotient: an exterior line contains exactly one point of every incident two-orbit and the same fixed point; a fixed line has unchanged incidence. Consequently O remains an oval and U remains a unital in every lift. A nonfixed point cannot lie in both O and U: if x did, then x and tau(x) would be distinct mutually incident absolute points of sigma, impossible because their two polars would have two common points. The fixed absolute points are common to both reference polarities. Hence all exterior loop pairs are of one of two types, O (positive sign in sigma) or U (negative sign in sigma).

Let s be the number of O-pairs whose loop is flipped, t the number of U-pairs whose loop is flipped. Then a=q+1-2s+2t and j=t-s.

If two loop vertices in H are adjacent, their two common neighbors are the vertices themselves, so the two signed loop entries must be opposite (the offdiagonal S² equation). Thus a flip at one forces a flip at the other. Each O-pair has exactly r+1 U-pair neighbors: the sigma tangent at its representative is an upsilon-nonabsolute line (its upsilon-pole is tau(x), not in U), so it contains r+1 U points, none fixed because it contains only its one O point. No two of these U points belong to a single nonfixed orbit, because they would share the two distinct neighbors x,tau(x). Each U-pair has at most two O-pair neighbors, because its sigma polar meets the oval O in at most two points. Therefore

    t >= (r+1)s/2,       j >= (r-1)s/2.                 (2)

If j=0, this forces s=t=0. For j>0 we use the elementary weighted arc inequality (see also Agent10): for every x in A, all q lines through x other than its polar have positive even A-intersection. Counting the other a-1 absolute points shows that the sum of (|A intersect L|/2-1) over heavy lines L through x is j. For any arc K contained in A, sum this identity over x in K. Each heavy line has 2m>=4 absolute points and meets K in at most two, hence its contribution is at most half its contribution to the sum over all A. Since j>0, |K|<=a/2. Apply this to K=A intersect O, an arc because O remains an oval:

    q+1-2s <= (q+1+2j)/2,
    4s+2j >= q+1.                                      (3)

Combining (2) and (3) gives the claimed bound. The factor (r-1)/(2(r+3)) is at least 1/6 for r>=3. QED.

In fact the same argument works if the second reference polarity is not unitary but every sigma tangent at a nonfixed O-point contains at least m>2 absolutes of the second polarity: replace r+1 by m, and the bound is (m-2)(q+1)/(2(m+2)). The minimum is over precisely those O-loop vertices.

**Complementary orthogonal case.** If the two reference polarities are both orthogonal, all symmetric lifts have exactly q+1 absolute points, for every odd q, square or not. Indeed every external loop pair contributes two absolutes to exactly one of P and P*tau; each fixed absolute contributes to both. The sum of the two absolute counts is an invariant of the fixed quotient, initially 2(q+1). Both counts are at least q+1 by Baer's elementary bound, hence both equal q+1. This proves an all-order absolute-count theorem for the classical homology quotient (and any quotient with two orthogonal reference twists), without needing to classify its incidence lifts.

For the Agent24 linear completion range q+1>=20000(k+2), j<=k, any containing polarity in either of these quotient classes must be orthogonal. This is a conditional improvement in the residual square-order graph problem, not an unrestricted solution.

## 4. A smaller necessary loop-only linear system

Let z_i indicate that a loop pair is absolute, zero on nonloop vertices; let f be the indicator of fixed absolute points. Every polar line of an absolute point has exactly one absolute, and all other lines have an even number. In the lift, line intersections of the invariant absolute set are fixed by the quotient. Reducing the exterior row counts modulo 2 gives

    (H+I)z = R^T f over F_2.

Thus differences of loop vectors lie in the kernel of (H+I) restricted to loop columns. Adjacent loops also have the same flip variable (Section 3), so collapse every connected component of the loop subgraph before computing this kernel. This is only a necessary condition in general; it is much smaller than the full sign-lift system.

Exact checks for r=3,5,7,11 give classical Baer unrestricted loop-parity nullities 4,11,22,56 and, after collapsing loop components, nullity exactly 2 at every tested r. The latter is a rigorous upper bound on the number of absolute patterns, including at r=11 (where the full sign rank was not computed). Homology loop-parity nullity is already 1 at all four sizes. The all-order linear gap in Section 3 does not depend on these computations.

## 5. Exact computations for classical quotients

Use the orthogonal dot-product polarity of PG(2,r²), r an odd prime. Test both tau=coordinatewise conjugation over F_r (Baer) and tau=the projective map (x,y,z)->(-x,y,z) (homology). Full orbit incidence is generated from exact arithmetic in F_r[t]/(t²-delta) for a quadratic nonresidue delta. Build all support edges, exhaust all common-neighbor equations, gauge fix a spanning forest, eliminate exact binary rows as arbitrary-precision integers, and enumerate the image on loop variables. The original counts are q+1; the Baer twist has r³+1 and the homology twist q+1.

The following are exact exhaustive computations of *labeled symmetric lifts of these particular quotients*, up to the indicated orbit-ordering gauge, not a classification of all planes of the given orders.

| r | quotient | nonfixed pairs | gauge-fixed variables | rank | nullity | loop-image dimension | possible absolute counts |
|---|---|---:|---:|---:|---:|---:|---|
|3|Baer|39|145|143|2|2|10,16,22,28|
|3|homology|40|145|144|1|1|10|
|5|Baer|310|3601|3599|2|2|26,66,86,126|
|5|homology|312|3601|3600|1|1|26|
|7|Baer|1197|28225|28223|2|2|50,176,218,344|
|7|homology|1200|28225|28224|1|1|50|

All four Baer counts occur exactly once among the four gauge-fixed sign solutions. Both homology solutions have the same orthogonal count. The intermediate counts agree with the known ordinary Hughes formulas (r³+r+2)/2 and (r³+2r²-r+2)/2; this comparison does not alone identify the isomorphism class of each lift. At r=3, the minimal positive excess j=r occurs; at r=5,7 the minimum positive values are j=20,63 respectively. Thus this lift family does not give a new asymptotically small counterexample at the tested sizes.

The loop subgraph alone has many components. However, the triangle propagation graph has exactly two classes meeting loops in each of the three Baer cases and one in each homology case. The larger Baer loop class contains respectively 9,40,105 loop vertices, with 3,10,21 original positive signs. The other class has 6,30,84 loop vertices, all negative. Equivalently, the observed formulas are class sizes r(r-1)(r+3)/4 and r(r²-1)/4, with r(r-1)/2 original positive loops in the former and none in the latter. The loop labels are constant on these classes by Section 2; the full elimination confirms the independent realizability of both class flips. These formulas are conjectural beyond the tested r, not proved by the finite census.

## 6. Replay and priority

Run `python3 sims/polarity_quotient_lifts_agent3.py 3 5 7 --kind both` from the problem directory. Python 3 and NumPy are required. The executable constructs the exact quotient and enumerates every equation; the rank calculation is GF(2), not numerical or probabilistic. A separate triangle propagation option verifies the smaller loop upper-bound certificate. No new original problem count. The all-order gap is proved in Section 3. The exact four-pattern all-order classification is still conjectural: proving connectivity of the triangle equivalence classes or the two-dimensional loop-parity kernel would suffice for the upper bound. Full symmetric sign-kernel classification is stronger and not needed for stability.

Prior work explicitly acknowledged: G. E. Moorhouse, "On the Construction of Finite Projective Planes from Homology Semibiplanes", Eur. J. Combin. 11 (1990), 589–600, https://ericmoorhouse.org/pub/semibi.pdf, and "Planes, semibiplanes and related complexes", https://ericmoorhouse.org/pub/planes.pdf, formulate the bipartite lift as binary linear equations / square-complex cohomology. His "Reconstructing projective planes" and "The Wyoming planes" discuss the same construction including Baer quotients. The shared Baer semibiplane of Desarguesian and ordinary Hughes planes is known (Moorhouse, https://www.ericmoorhouse.org/pub/planes25/; Room, "The combinatorial structure of the Hughes plane", 1964/1970). Baumeister and Pasechnik (Eur. J. Combin. 18 (1997), 491–496) determined universal covers of certain semibiplanes; the later survey by A. Pasini notes the simply connected classical homology case and a nontrivial cover in the Baer case. Their full proofs have not been compared here. The exact symmetric loop-space restriction, triangle propagation and concrete finite rank/absolute-count census are the contribution of this note; novelty is not certified and the arbitrary-plane problem is untouched.
