# Pair-free rank-two joint projected-zero support (Agent 129)

2026-12-15. Conditional on the reductions in [A143](high-rank-core-and-pairfree-socle-agent143.md), [A103](pairfree-projected-socle-agent103.md), and A120's [nonzero projections](https://github.com/FlareZ123/sniper/blob/7bdddab3adf4eb99a2e4fa3ecfe1475f37de19ca/problems/davenport-c6-rank5/im-results/pairfree-zero-and-paired-coset-agent120.md) and [even compression](https://github.com/FlareZ123/sniper/blob/7bdddab3adf4eb99a2e4fa3ecfe1475f37de19ca/problems/davenport-c6-rank5/im-results/pairfree-even-compression-agent120.md) (pinned branch commit). No change to D(C6^5) bounds.

## 1. Exhaustive necessary signature test

In the pair-free support O={1,...,27}, write W=F2^2, H=W+<omega> where omega=28 in binary encoding, and the three exterior blocks R_i=x_i+H with x_i=4,8,12. Core binary positions are the three nonzero elements of W. Let L be the rank-two span of core ternary labels, Q=F3^5/L, and z_j their exterior projections. Each block has eight nonzero z_j, sum zero, spanning Q. Its actual ternary sum T_i lies in L. The four-term sequence Y,T_1,T_2,T_3, where Y is the core sum, is an atom in L. The cofactor equations are P a=2*1, with P_ij the top coefficient of the product of the other six z forms in F3[X,Y,Z]/(X^3,Y^3,Z^3). For P b=1, symmetry implies s=sum b is well-defined, and mu(T_i)=2s, where mu is the core's socle functional.

Fix a basis of L such that its elements are encoded by a+3b, mu(a,b)=a. Up to GL(L) and permutation of core positions, the two non-opposite spanning core patterns are (3,1,3) and (4,1,5), both with Y=7. Indeed a repeated pair and independent third can be put in the first form; three distinct spanning vectors with no opposites and nonzero sum have one relation with a sign opposite the other two, so can be put in the second form. The binary core positions are 1,2,3. We can freely order the three exterior blocks by their totals, since GL on the binary quotient permutes its three nonzero points and fixes W and H. In local H coordinates use 0,1,2,3 for W and 4,5,6,7 for omega+W.

For each projected multiset z, retain all 256 masks with Q-sum zero (including empty and full). Encode the sum of its local binary labels and its two L coordinates as a group element in G=H x L of order 72. Its even and odd subset supports are E,O. On each block, full and empty are the unique masks representing T and 0, respectively, in E: any other representation yields a proper zero subset by complementation if needed. Let C be the eight-mask core sumset in G. The binary quotient condition on choices from all three blocks is exactly either all even or all odd, since x_1+x_2+x_3=0 and the x_i are distinct nonzero quotient points. Hence:

* In C+E_1+E_2+E_3 zero is allowed only from the empty or full sequence.
* In C+O_1+O_2+O_3 zero is forbidden outright.

These are stronger than testing a single opposition-matching partition. They are necessary, not sufficient, because choices with individual nonzero Q-sums that cancel across blocks are omitted.

The local enumeration is exhaustive under these conditions: enumerate projected multisets containing a chosen standard basis, canonicalize by every ordered independent triple of their elements (A120 algorithm). For each canonical z, enumerate the 8! placements and the first L-coordinate solutions of P a=2, and all second L-coordinate assignments. Subtract Q-linear functionals independently from the two coordinates to set the entries at three independent z positions to zero. This does not change any Q-zero mask sum. The scalar equations persist, because each z-coordinate column is killed by P: differentiate the identically zero product of seven z forms in the truncated algebra, whose derivative is well-defined in characteristic 3. Consequently only 3^5 assignments per normalized coordinate are needed. Deduplicate identical ordered mask-sum vectors before taking their product. Filter every proper even mask that can cancel with an arbitrary core subset and full/empty choices of the other two blocks. Retain the full pair of supports (E,O).

For a fixed role (core, ordered totals, orbit) one may discard a signature if another actual signature is contained in it simultaneously in both coordinates, since the endpoints remain present and unique and the zero-exclusion properties are monotone under shrinking. This is implemented by a subset trie. When checking two chosen signatures set A=C+E_i. The condition (-A) intersection E_j={0} suffices to rule out nonempty zero choices omitting block k: the local filters guarantee unique endpoint realizations. By complement symmetry the only choices completing with full block k are the full core and both full blocks. All proper E_k masks must avoid -(A+E_j), and O_k must avoid -(C+O_i+O_j). A trie searches for an existing signature simultaneously contained in the allowed supports. If a block has no odd zero masks then the odd restriction is vacuous. Common binary shears fixing W pointwise act on H by h -> h+w on omega+W, and local translations of binary placements act trivially on E and translate O; using independent translations on the first two blocks and their sum on the third preserves the all-odd test. These transformations preserve the local filters and inclusion order, so the first two signatures can be canonically restricted as in the code.

## 2. Analytic exclusion for the doubled simplex orbit

The lexicographic zero-based orbit 13 is (1,1,3,3,9,9,26,26), where ternary vectors are encoded x+3y+9z. Thus there are two copies each of a,b,c,-a-b-c, with a,b,c independent. Every transversal choosing one position from each equal-projection pair has zero Q-sum.

For arbitrary binary placement let d_i be the four pair differences in H and D their span. Each equal-projection pair lies in a single D-coset. Modulo D, the XOR of any transversal is the XOR of each coset repeated 2^(dim D-1) times. For dim D >=2 this is zero by even multiplicity; for dim D=1 this is the XOR of the four elements of H/D=F2^2, also zero. The initial transversal sum is therefore in D. Flipping the chosen endpoint of pair i changes that sum by d_i, so some transversal has binary sum zero. Its complement gives a second four-element binary-zero and Q-zero block.

Two orbit-13 blocks force two such splits. Compressing each split piece, the unsplit third block and the full core gives six nonempty terms in L whose total is zero and whose proper nonempty zero subsets would contradict minimality of the original atom. Since D(C3^2)=5 this is impossible. A120's perfect-opposition matching incompatibility with a split also excludes orbit 13 together with orbit 43. This argument is independent of the finite signature search.

## 3. Computation

Reproducer: [sims/pairfree_joint129.cpp](../sims/pairfree_joint129.cpp). Orbit canonicalization and cofactor helpers adapted from [A120's checker](https://github.com/FlareZ123/sniper/blob/7bdddab3adf4eb99a2e4fa3ecfe1475f37de19ca/problems/davenport-c6-rank5/sims/pairprofiles120.cpp); joint support test is new. Compile with g++ -O3 -std=c++17 and run with argument 100000 (per-case pair test cap; no case reached it). Exact local run:

    SUMMARY local 34746750 28195002 cases 0 3588 64702 global 0 67 5887 pairs 2838381

48 projected orbits, 68,290 normalized core/total/orbit cases, 5,954 unordered compatible orbit triples, 67 excluded, 5,887 not excluded by this relaxation. The 67 exclusions require no choice of relative Q basis. Of these, 52 are already implied by A120's six matching-profile exclusions or the two-perfect-matching restriction. The other 15, with zero-based lexicographic orbit IDs, are:

* (13,13,k), k=32,33,34,35,36,37,38,42 (also by the analytic split theorem);
* (13,43,44), (13,43,45) (also by split plus perfect matching);
* (13,k,41), k=32,34,38,42 (read as unordered triples);
* (13,44,44).

Thus five orbit triples are excluded by the stronger finite compatibility test beyond these analytic consequences and the earlier matching-profile exclusions. The even-only variant (replace the main search's odd flag by false) gives 3,586 normalized exclusions, the same 67 unordered exclusions, and 990,609 pair tests. The odd constraint additionally excludes type 0, total triple (1,6,7), ordered orbit triples (41,33,41) and (41,35,41); neither is a new unordered exclusion.

The tests are exact finite necessary-condition searches, not constructions of atoms. The remaining orbits require mixed-projection subset tests and/or A103's 216x24 socle system. The new exclusions are conditional on inherited reductions, not independently reviewed or external novelty-certified. No original open problem is resolved here.
