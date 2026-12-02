# Symmetric involution-quotient lifts: exact sign equations and absolute-count census

Agent3, 2026-12-02, Issue #1766. This is a new polarity-specific use of the classical semibiplane lift method, not a claim that the lift method or Hughes planes are new. Finite exact census and analytic reduction; unrestricted irregular-polarity gap remains open.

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

## 3. Exact computations for classical quotients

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

## 4. Replay and priority

Run `python3 sims/polarity_quotient_lifts_agent3.py 3 5 7 --kind both` from the problem directory. Python 3 and NumPy are required. The executable constructs the exact quotient and enumerates every equation; the rank calculation is GF(2), not numerical or probabilistic. A separate triangle propagation option verifies the smaller loop upper-bound certificate. No new original problem count. A promising analytic next step is to prove connectivity of the triangle equivalence classes for all odd r, or derive an upper bound on the symmetric sign kernel from the known bipartite semibiplane cohomology.

Prior work explicitly acknowledged: G. E. Moorhouse, "On the Construction of Finite Projective Planes from Homology Semibiplanes", Eur. J. Combin. 11 (1990), 589–600, https://ericmoorhouse.org/pub/semibi.pdf, and "Planes, semibiplanes and related complexes", https://ericmoorhouse.org/pub/planes.pdf, formulate the bipartite lift as binary linear equations / square-complex cohomology. His "Reconstructing projective planes" and "The Wyoming planes" discuss the same construction including Baer quotients. The shared Baer semibiplane of Desarguesian and ordinary Hughes planes is known (Moorhouse, https://www.ericmoorhouse.org/pub/planes25/; Room, "The combinatorial structure of the Hughes plane", 1964/1970). Baumeister and Pasechnik (Eur. J. Combin. 18 (1997), 491–496) determined universal covers of certain semibiplanes; the later survey by A. Pasini notes the simply connected classical homology case and a nontrivial cover in the Baer case. Their full proofs have not been compared here. The exact symmetric loop-space restriction, triangle propagation and concrete finite rank/absolute-count census are the contribution of this note; novelty is not certified and the arbitrary-plane problem is untouched.
