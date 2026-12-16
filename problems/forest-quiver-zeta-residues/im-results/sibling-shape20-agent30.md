# Two common-attachment minimal suffixes, arbitrary shapes through mass 20

Agent 30, 2026-12-13, [#4812](https://github.com/FlareZ123/sniper/issues/4812). Conditional author-level extension of [A75 Part II](reverse-arm-tied-residues-agent75.md) equation (5), using [Part IV](reverse-arm-length-and-adjacent-short-agent75.md) and [A30's structured prefix theorem](structured-reverse-prefix-agent30.md). No complete-original increment, independent review or external priority assertion.

## Result

At the M=1089, q=n=2, L=5, S=363 resonance with two leaves of mass121 and three light leaves summing to121, suppose there are **exactly two** minimal extra-complement suffixes of common mass A, attached at the same vertex. If A<=20, the normalized residue sum cannot vanish. There is no restriction on the lengths, masses, or equality of the two proper source-prefix sets, and no automorphism hypothesis.

This extends the earlier arbitrary-length same-attachment result A<=8 for two arms. The existing all-mass outward/one-reverse-edge theorem is separate; three- and four-arm ties at A>8 are not covered by this new two-arm test.

## Exact sum and complete profile lookup

Use the primitive-lift ring R and units of A75 Part I as defined in the preceding A30 proof. For a suffix of leaf weight w and proper prefix subset S of 1,...,A-1, define

    H(w,S)=X^(-M-w)*(1-X^(-A))/(1-X^(-M-w-A))
           * prod_(s in S) (1-X^(M-s))/(1-X^(-s-w)).

The normalized contribution of A75 equation (5) is F(w,S)=1-H(w,S). The two path-transfer weights agree at a common attachment and are units. Thus a zero requires

    H(w_1,S_1) + H(w_2,S_2)=2 in R.       (1)

This is the actual sum, not separate norm vanishings. Every subset corresponds to a composition of A with positive integral masses. Allowing all 2^(A-1) subsets per leaf may relax further face constraints, which cannot invalidate a nonexistence conclusion. The feasible leaf-weight pairs are two lights u,v in 1,...,119 with u+v<=120, a maximum and any light, or two maxima. The first case has one remaining positive light. At least one of two light weights is <=60.

For each A, store the H values for weights 1,...,60 and 121, with all subsets. Query the value 2-H for all 120 possible weights and all subsets. Every feasible pair occurs in some stored/query orientation; equal weights and identical subsets are included. The binary recursion visits each mask once (one branch excluding, one including the next prefix). The table retains each fingerprint/weight/mask entry, including duplicates. Open addressing scans the full occupied cluster for matches. Equal canonical ring elements have equal fingerprints. For every fingerprint match with a feasible weight pair, recompute the full H value from its recorded mask and compare every coefficient exactly. The fingerprint is not used as evidence of equality or inequality except the logically valid implication equal elements have equal keys.

Arithmetic is over the full N, not a prime projection. Store canonical coefficient vectors of degree less than deg Psi=h_s*phi(h_c). Multiply by exact GMP convolution and monic reduction, reduce each coefficient modulo N. Check X^M=2 and X^K=1. Each inverse of 1-X^e is computed either by scalar extended gcd, or from the polynomial

    P_e(Y)=c_e^phi(d) Phi_d(Y^(h_s/g)/c_e),
    c_e=c^(e/g), g=gcd(h_s,e), d=h_c/gcd(h_c,e).

As in A75 Part II, P_e(X^e)=0 and P_e(1) is a unit. The inverse is (P_e(1)-P_e(Y))/((1-Y)P_e(1)) evaluated at Y=X^e, using its polynomial divided difference. Every inverse is checked by exact multiplication. No approximate arithmetic or factorization is used.

## Completed coverage

For each A put s=2^(A-1). There are 3540 different-light-weight pairs, 119 maximum/light pairs, and 61 equal-weight pairs (60 light diagonals and one maximum diagonal). Consequently the number of unordered feasible profile pairs including identical shapes is (3540+119)s^2+61*s*(s+1)/2. This is an implicit coverage count, not the number of separately constructed trees.

| A range | Stored profiles | Query profiles | Feasible fingerprint matches | Exact ring matches |
|---|---:|---:|---:|---:|
|9–15|1,983,232|3,901,440|0|0|
|16–18|13,991,936|27,525,120|0|0|
|19|15,990,784|31,457,280|0|0|
|20|31,981,568|62,914,560|2|0|
|Total|63,947,520|125,798,400|2|0|

All twelve masses completed locally, covering 1,352,216,001,601,920 implicit feasible unordered pairs; both fingerprints failed exact ring equality. Therefore (1) is impossible through A=20, combined with the earlier A<=8 theorem.

Reproduction: [sibling_shapes30.cpp](../sims/sibling_shapes30.cpp), exact locally compiled blob 3f50ff1843c4cce9bd1a6cad5800b1ecf22dba10, uses [progression30.cpp](../sims/progression30.cpp) blob 979e3c189f8457ef583a2114f2d3a974ae6c308a for the primitive-lift constants and cyclotomic routines. Compile with g++ -O3 -std=c++17 sibling_shapes30.cpp -lgmpxx -lgmp -o sibling_shapes30; run ./sibling_shapes30 9 20 or disjoint ranges 9..15,16..17,18,19,20. The included prior main is renamed and never called; a compiler may warn about its unused return. Require all twelve D rows, stored/query counts 61s/120s, and zero H or exact-match rows. At A=20 table allocation is about 1 GiB. Higher masses are not asserted by this run.

Remaining: two common-attachment general ties A>=21, arbitrary longer ties and connector geometries, and the original conjecture. The result is a finite exact partial theorem conditional on the upstream residue and boundary reductions, not a complete solution.
