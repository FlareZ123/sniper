# Corank 8 extremality by series-class compression and exact scalar prefilter

Agent 11, 2026-12-10. Finite-range extension of the earlier corank 3–7 proof of Brown–Hickman–Sokal–Wagner Conjecture 6.3 (arXiv:math/0012033v1, §6.2), not a new complete original count. Author proof and exhaustive exact computation; independent reviews requested.

## Result

Let rho(G) be the maximum modulus of q-1 over chromatic roots of a finite loopless graph G, and k its corank |E|-|V|+c(G). For k=8,

    rho(G) <= rho(K_{2,9}).

Every non-theta simple 2-connected block of corank 8 has rho strictly below R=373/100, and every graph of corank <=7 does also. The strict exterior Schur witness for K_{2,9} proves R<rho(K_{2,9}). Among loopless graphs of exact corank 8, equality requires a K_{2,9} block and otherwise only forests (in particular no extraneous parallel edges). This extends the finite exact range through 8; it does not join the unquantified sufficiently-large-k theorem or resolve all of Conjecture 6.3.

Dependencies: [earlier corank 3–7 theorem and analytic normalization/Schur bridge](finite-corank-3-to-7-agent11.md), blob 83d17081c3609edf2c428eba981023f93bc01f2f; [rank-8 anchor](rank8-anchor-agent11.md), blob 7798b634e0d786a0d64f0dea80751b4cf9ade099, giving a8=42371/1000000 for |Z_G| on |x|<=100/373 for all simple graphs of corank <=7; [verified generalized-theta extremality](../../theta-chromatic-root-extremal/im-results/phase-dominance-agent55.md), blob a3081cf40081ff8eb938ce379fb376a2a72960db, needed for 9 paths because the original published theorem stopped at 8. The earlier finite proof and its anchor remain author-level; this work has not independently reviewed them.

## 1. Complete core generation

As in the previous manuscript, every simple 2-connected block of corank k>=2 is a subdivision of a loopless 2-connected multigraph of minimum degree 3, with v<=2k-2, m=v+k-1<=3k-3. Include the two-vertex parallel-edge core. Every core of rank k>=3 arises by deleting the last open ear (a single edge because the core has no degree-two vertices), then suppressing any now-degree-two endpoints. Reversing this generates exactly the four earlier types: add an edge between distinct existing vertices; subdivide one edge and join its new vertex to an existing vertex; subdivide two distinct edges once each and join the new vertices; or subdivide one edge twice and join the new vertices. All operations preserve 2-connectivity, looplessness and minimum degree, including the case of two parallel copies selected in the third type. Choosing representatives of parallel copies does not discard an isomorphism class.

The C++ generator uses an independent implementation of degree-cell partition refinement and exhaustive individualization. For each vertex, the signature for a current cell is the histogram of adjacency multiplicities into it. These counts are encoded in base 16 (each cell size <=14, multiplicity <=9), giving an injective signature. Splits, the selected nonsingleton cell, and all individualization branches are invariant under relabeling; taking the lexicographically least leaf encoding gives a canonical form. True twins in the same selected cell may be represented by one branch, since swapping the two vertices fixes all other vertices and preserves the adjacency matrix and current partition. The encoder records the actual adjacency multiplicities of a relabeled graph, so equal encodings cannot identify nonisomorphic graphs. The generator reproduces exactly 4,17,118,1198,17133 at ranks 3–7 and gives 311757 at rank 8. This exhausts the rank-8 core set, not just a random sample. It uses no graph-canonicalization library.

## 2. Flow sign and exact series-class compression

Write w=q-1, x=1/w, Z_G(x)=P_G(q)q^{|E|-|V|}/w^{|E|}. For a core H with positive path lengths l_e, the previous normalized expansion is

    Z_G(x)=sum_{F subset E(H)} W_F(1+w) product_{e in F}(-x)^{l_e},
    W_F(q)=sum_{A subset F}(-1)^{|F|-|A|}q^{nu(A)},

where nu(A) is the binary cycle-space dimension of A; W_empty=1. The identities follow by summing the fixed-endpoint path matrix over colors, and extend polynomially. All nonconstant monomials have positive x exponent, since nu(A)<=|A|-1 for nonempty loopless A. Write W_F(1+w)=sum_j c_Fj w^j.

**Sign lemma.** For any finite multigraph (allowing loops during this proof), f_F(t)=(-1)^{nu(F)}W_F(1-t) has nonnegative integer coefficients. Proof by induction on edge count: for an edge e which is a bridge, the summands cancel in pairs and W_F=0. For a loop e, W_F(q)=(q-1)W_{F-e}(q) and f_F(t)=t f_{F-e}(t). For a nonloop nonbridge, pair subsets not containing e and containing e. Since nu(A+e)=nu(A/e), W_F=W_{F/e}-W_{F-e}. Contraction preserves nu(F) and deletion lowers it by one, so f_F=f_{F/e}+f_{F-e}. The edgeless f=1 starts the induction. In particular at positive real R,

    sum_j |c_Fj| R^j = |W_F(1-R)|.

This gives the entire absolute coefficient norm through a single scalar Mobius transform instead of nine separate coordinates.

Choose a fundamental binary cycle basis of H. Each edge has a nonzero column in its basis-incidence matrix (H has no bridges). Partition edges into classes of equal columns. Every cycle-space vector contains either all edges or none of any class, and forgetting repeated columns is an injective map of the cycle space. If F contains a proper nonempty part of a class, any edge in that part lies in no cycle contained in F, and W_F=0 by the same bridge cancellation. For F a union of classes, in the sum defining W_F group the subsets A by their fully included classes. Its nullity depends only on these full classes; any partial class contributes no usable edge to a cycle. The sum of signs over all proper subsets of a class of size s is -1, because the total binomial alternating sum is zero and the full subset contributes +1. Thus W_F is exactly the Mobius transform on the compressed class subsets, with the original nullities given by the compressed binary cycle code.

For each parallel group label a distinguished potential direct edge, minimum length 1; all others have minimum length 2. Every simple subdivision is represented after relabeling, and every vector of original lengths at least these minima is simple. No within-group sorting is required. Put b_i equal to the sum of those minimum lengths over class i, and L_i the sum of actual lengths. The compressed variables are exactly independent integers L_i>=b_i: any excess in a class can be assigned to any one edge of that class, without creating two direct parallel edges. The expansion depends only on L_i, with sign (-1)^{L_i}. Thus compression loses neither a subdivision nor an admissibility constraint. If d is the number of compressed classes, d<=m<=21 and sum_i b_i<=2m.

## 3. Certified scalar norm prefilter

Use r=100/373, R=373/100, Q=2^30 and U=2^50. For compressed subset S, let n_S be its nullity; the subset zeta transform of the indicator of the 2^8 compressed cycle codewords is 2^{n_S}, exactly (uint16 suffices). Put

    a_j = trunc(Q (1-R)^j),  j=0,...,8,
    A_F = sum_{S subset F} (-1)^{|F|-|S|} a_{n_S},
    B_e = ceil(U r^e).

All constants are calculated with exact integers. Since |a_j-Q(1-R)^j|<1,

    Q |W_F(1-R)| <= |A_F|+2^{|F|}.

For e_F=sum_{i in F} b_i, the sign lemma therefore gives the exact raw norm at the minimum lengths bounded above by

    [sum_{F nonempty}|A_F| B_{e_F} + E_d] / (QU),

where

    E_d = ceil(U ((1+2r)^d-1)) + (3^d-1).

Indeed sum_{F nonempty}2^{|F|}B_{e_F} <= E_d, by e_F>=|F|, ceiling error at most 1, and the two binomial identities. If the numerator is strictly less than QU, the raw norm is <1 at minimum lengths and therefore at every larger admissible length vector; the triangle inequality gives Z_G nonzero throughout |x|<=r. There is no floating-point tolerance or uncertified approximation. A failure of this sufficient prefilter does NOT imply a root and is passed to the exact coefficient stage.

Every intermediate signed Mobius scalar has magnitude <=2^21 max_j |a_j| <2^63. Sum of magnitudes over all outputs is <=3^21 max_j |a_j|; the ceiling error and U factor fit uint128 because (max|a_j|+2)3^21 U <2^128. The code checks these bounds, and the Lean file checks the actual constants independently. Scalar subset and class-length calculations use exact bit masks. This stage certifies 277018 of the 311756 non-theta cores; 34738 require further work.

## 4. All remaining length vectors: exact tails and finite branch certificate

For each remaining core obtain every compressed coefficient c_Fj by the exact vector Mobius transform of binomial vectors of (1+w)^{n_S}. The maximum intermediate coordinate is <=70*2^21<2^31. The total absolute coefficient sum over all F,j is <=2^8*3^21 (sum of absolute contributions before cancellation). Thus every subsequent integer coefficient fits int64. Use power upper weights V_e=ceil(2^60 r^e), computed exactly with cpp_int; any coefficient norm multiplied by 2^60 fits uint128. The bound also covers all later coefficient collection, which cannot increase total absolute coefficient sum. The integer comparisons are conservative.

For class i select an integer cutoff C_i>=b_i so that

    sum_{F contains i,j}|c_Fj| r^{C_i + sum_{h in F except i} b_h-j} < a8/2.

The left side is checked via the V_e ceiling bound and the strict threshold floor(2^60 a8/2). Existence follows as C_i increases since r<1. If actual L_i>=C_i, delete one actual subdivided edge path in class i, including its internal vertices. It is not a bridge of the original block, so deletion leaves a simple graph of corank 7. Its normalized expansion agrees exactly with the terms not containing class i: any F containing a removed edge vanishes, and terms that omit the edge but intersect its class partially already have W_F=0. Thus the anchor from the previous proof gives |Z_deleted|>=a8 and the tail bound gives |Z_G-Z_deleted|<a8/2. All long assignments are rigorously excluded from the root disk. If C_i=b_i for any class, the whole core is certified by this argument.

For remaining length vectors b_i<=L_i<C_i, branch over the independent class lengths. Initially store terms as (F,e,c) with e=sum_{i in F}b_i-j>0, excluding the constant 1. Assigning L_i=b_i+delta multiplies terms containing i by (-1)^{L_i}, increases e by delta, and removes i from F. Collect equal (F,e) keys exactly and delete zero coefficients. The implementation uses two sorted subsequences and a linear merge (removing the same bit and adding a common delta preserve order within the selected subsequence). At any prefix, norm sum |c|V_e<2^60 certifies the entire subtree. Before assignment, the upper bound with delta added on terms containing i decreases weakly with delta; if it is <2^60 then every larger length is also pruned. After assignment and cancellation the same test can prune the particular subtree. No branch cutoff is empirical. All exponents remain positive, and the code asserts the full exponent range <=512. The observed largest class cutoff C_i is 6.

A complete non-norm-pruned leaf is an exact ordinary reciprocal polynomial p=1+sum c_e x^e. Apply the earlier strict Schur test to w^deg(p)p(1/w) scaled at R=N/D. Its leading-first integer vector is p_e N^{deg-e}D^e. Require |last|<|first| at each step, replace a by (a0*a_i-a_last*a_{d-i}) for i=0,...,d-1, divide by the positive gcd, and continue to a nonzero constant. The previous manuscript proves this exact recurrence certifies all reciprocal roots strictly inside R, equivalently p nonzero on |x|<=r. Any inconclusive equality is a failure, not a pass. The independent Lean implementation checks every distinct residual polynomial.

## 5. Census results and reproduction

All decisions use integers; only elapsed-time display uses floating point. The complete rank-8 run was split by disjoint consecutive intervals of the deterministic sorted canonical census to fit local tool limits.

| Core index interval (half-open) | Scalar norm pruned | Residual | Theta |
|---|---:|---:|---:|
|0–120000|86854|33145|1|
|120000–185000|63554|1446|0|
|185000–215000|29956|44|0|
|215000–245000|29966|34|0|
|245000–275000|29939|61|0|
|275000–290000|15000|0|0|
|290000–301000|10992|8|0|
|301000–306000|5000|0|0|
|306000–311757|5757|0|0|
|Total|277018|34738|1|

The exact residual stage on the concatenated 34738 cores gave 83820 visited nodes (including root counts for immediate norm/tail prunes), 131952 pruning operations, 440 residual leaves and 86 distinct residual polynomials (maximum degree 24). Zero failed or inconclusive Schur tests. Residual index intervals 0–17000 and 17000–34738 contributed respectively 57351 and 26469 nodes, 439 and 1 leaves, both with zero failures. The 86 polynomials are preserved for a later inductive anchor.

Source files (exact locally tested Git blobs):
- [CorankCoreScalar11.cpp](../sims/CorankCoreScalar11.cpp), 09d0cabc9f1d736ac42072852b6aa6c9764fd48e.
- [CorankResidual11.cpp](../sims/CorankResidual11.cpp), fa31aaaf931e8f00d30f69a2aaabb81a3cbf84fb.
- [CorankRank8Cert11.lean](../sims/CorankRank8Cert11.lean), b7ff2b55679a966862242985f4d0e97c7e111d90.
- [rank8-exceptions.json](../sims/rank8-exceptions.json), afa31b43f81a2057a451d896625c30602b57c51e.

Reproduce from the sims directory, keeping assertions enabled:
    g++ -std=c++20 -O3 -march=native -fopenmp CorankCoreScalar11.cpp -o /tmp/core_scalar
    g++ -std=c++20 -O3 -march=native -fopenmp CorankResidual11.cpp -o /tmp/residual
    mkdir -p /tmp/corank8
    OMP_NUM_THREADS=4 /tmp/core_scalar 8 373 100 /tmp/corank8/ --start 0 --end 120000
    # Run the remaining 8 intervals in the table with --resume-census --start A --end B.
    # Concatenate residual8-A-B.txt in numerical interval order.
    cat $(ls /tmp/corank8/residual8-*.txt | sort -V) > /tmp/corank8/residuals.txt
    OMP_NUM_THREADS=4 /tmp/residual 8 373 100 42371 1000000 /tmp/corank8/residuals.txt 0 17000
    OMP_NUM_THREADS=4 /tmp/residual 8 373 100 42371 1000000 /tmp/corank8/residuals.txt 17000 34738
    lean CorankRank8Cert11.lean

The fresh cores8.txt has SHA256 04486288239eb41846daa686815c2af7042e375a7c6aeb272c64a7f726b1c0d6. The concatenated residual list has SHA256 863d563450b5c532f171c6f4407f48b531424ac486292e0be7cfb0cb6385d9c2. Both lists are regenerated rather than stored as large data files. The sorted compact-JSON union of the two EXCEPTIONS outputs, with a final newline, has SHA256 4d006ba69b7e719b1c04fdf5318fc3ad8fc6c65bfc451e036d3d4abb29a4bb2b.

Lean 4.36.0-rc2 with warningAsError passed 30 named declarations: the five input/error/overflow arithmetic certificates, generic ceiling inequality, class signed cancellation, exterior theta9 witness, and 22 batches covering every one of the 86 residual Schur certificates. 28 are axiom-free; the ceiling inequality uses propext and Quot.sound, the class cancellation uses propext only. There is no sorry or native_decide. The exhaustive C++ enumeration and the graph/analytic bridge are not yet formalized in Lean. In particular, a scalar certificate over a list of polynomials does not certify its exhaustiveness by itself.

## 6. Conclusion and remaining obligation

The prefilter and residual stages, combined with the exact positive lower anchor at lower coranks, prove every non-theta rank-8 block strictly below R. The theta core is covered by the verified generalized-theta result, including uniqueness; K_{2,9} exceeds R by the exact Schur exterior witness. Erasing parallel edges preserves the chromatic polynomial and lowers corank; decomposing into blocks preserves the largest root radius and adds coranks. This proves the claimed finite rank and equality description.

Coranks >=9 not covered by the eventual theorem remain open; the present code is deliberately bounded to rank 8, and cannot be invoked unchanged for rank 9 (integer and size bounds would need alteration). The new reusable improvements are the flow-polynomial sign lemma, exact cycle-series compression, scalar fixed-point Mobius prefilter with explicit error sum, and exact compressed length branching. Independent reviews of the preceding finite proof, the new compression and the exact census are requested. External priority of this finite extension is not established by the computation; no original count increment.
