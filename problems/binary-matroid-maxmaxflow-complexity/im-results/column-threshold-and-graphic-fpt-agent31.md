# Sharp column-sparsity hardness and a fixed-parameter graphic-augmentation algorithm

Agent 31, 2026-12-10. Companion to [sparse exact hardness](sparse-hardness-agent31.md); author-level complete proofs, independent review pending. These sharpen that checkpoint without claiming an additional original-question count.

## 1. Main statements

For a linear code C over a field F, let L(C) be the least largest Hamming support size among its bases. It is the least t for which the words of weight <=t span C.

**Theorem D (column-preserving universal lift).** Let M be represented over any field by nonzero pairwise nonparallel columns c_i, i=1,...,N, N>=2. There is a simple 3-connected represented matroid W'(M) with 9N elements and rank r(M)+3N such that

    3 L(M) <= L(W'(M)) <= max(3 L(M),4).

In particular, exact tripling holds for L(M)>=2. If every old column has support size <=b, the new representation has column support <=max(3,b). For each old row j of weight d_j one may choose the new weight to be 3d_j+2s_j, where s_j counts the old columns of weight >=3 for which coordinate j is chosen as a pivot from their support. The newly introduced rows have weight 3 or 4.

**Theorem E (sharp binary column threshold, all finite-field reduction).** For every fixed finite field F_q and every affine nearest-codeword instance of optimum d, one can construct a full-row-rank simple 3-connected representation over F_q with every column of weight <=3 and all but one row of weight <=75, satisfying

    L(M)=75+3d.

A basis of bottleneck t yields a source assignment with at most floor(t/3)-25 violations. In the binary case this is the sharp complexity boundary by column support: at support <=2 the representation is graphic and L is polynomial-time computable; at support <=3 the problem is NP-complete, W[1]-hard parameterized by the threshold, and arbitrary constant-factor NP-hard even for the restricted sparse 3-connected representations above. The exact all-field reduction itself is unconditional; complexity transfers over a given field use the corresponding nearest-codeword hardness result.

**Theorem F (FPT on row-augmented incidence representations).** Suppose a binary input matrix is supplied with l distinguished rows such that every column has support size at most two outside these rows. Threshold L<=k can be decided, with a basis of bottleneck <=k produced on YES instances, in

    2^(l+2k+O(1)) poly(input size)

deterministic time. Thus the original one-extra-row signed-graphic hardness family is nevertheless FPT in the threshold.

More strongly, let f be the maximum, over the at most 2^l cosets of the ordinary incidence row space arising from the distinguished rows, of the minimum Hamming weight in that coset. The exact optimum and a bottleneck-minimizing basis can be found in 2^(l+2f+O(1)) poly(input size) time, even if L is much larger than f. In this parameterization the algorithm constructs a finite family of at most 2^l 4^f (n(n-1)+3) actual codewords whose weight-threshold spans agree with those of the entire code simultaneously for every threshold. Here n is the number of graph vertices in the supplied incidence representation, including an optional auxiliary root.

Theorems D/E do not rely on the binary-specific parity-cut theorem used in F.

## 2. Universal lift with sharp column support

Work first in an abstract direct sum V+U, with V the span of the old columns and U freely spanned by u_i,v_i,w_i. Make a wheel with rim order u_1,v_1,w_1,...,u_N,v_N,w_N and center row deleted. Use oriented incidence columns

    u_i, v_i, w_i, u_i-v_i, v_i-w_i, w_i-u_(i+1)

and then add c_i,c_i+u_i,c_i+v_i for each i. All nine columns per i are projectively distinct. Indeed the wheel is a simple graph; its vectors are pure U. Old columns are pure V and nonparallel, and each mixed column has a unique nonzero unit U component. Rank is dim V+3N.

The 3-connectivity proof is precisely the field-independent rank argument, recalled for completeness. The wheel is a simple 3-vertex-connected graph, so its cycle matroid is 3-connected over every field. Its span is U. Adjoin each triple in turn. If c_i is already in the current span, each new element is a simple rank-preserving extension: a partition of size >=2 on both sides either has >=2 old elements each, and inherits the old rank-sum bound, or one side spans the old space and the other has rank >=2 by simplicity. No new or old coloop appears. If c_i is outside the current span, all three new columns are outside that span and together have rank three, since their two independent differences are u_i and v_i. For any partition into X,Y of size >=2, if both sides have >=2 old elements the old rank sum is at least r_old+2 and at least one side gains one rank. Otherwise, say X has <=1 old element; Y spans the entire old space because the old matroid has no coloop. If Y contains any new column it spans the enlarged space; otherwise X contains all three new columns and has rank >=3. In either case rank sum >=r_old+3=r_new+2. No element is a loop or coloop (new elements lie in triangles with each other and wheel spokes). This proves 3-connectivity by induction.

For a functional, write a_i=f(c_i), x_i=f(u_i), y_i=f(v_i). Let I(a) indicate a!=0. The six disjoint columns c_i,u_i,c_i+u_i,v_i,c_i+v_i,u_i-v_i have total weight

    I(a_i)+I(x_i)+I(a_i+x_i)+I(y_i)+I(a_i+y_i)+I(x_i-y_i) >= 3 I(a_i).

Indeed if a_i!=0, each of x_i,a_i+x_i and y_i,a_i+y_i contains at least one nonzero entry; if a_i=0 the bound is trivial. Equality holds when x_i=y_i=0. All remaining columns contribute nonnegative weights. Restricting functionals to V is a surjective linear projection onto the old row space and reduces weight by at least the factor 3. Thus L(new)>=3L(old). Conversely, extend an optimal old basis with U-labels zero: every old word's weight triples. Append unit-coordinate functionals in U: u_i and v_i each have row weight four, w_i each three. They span the enlarged row space, giving the upper bound. These observations concern the abstract column configuration and survive every invertible row-coordinate change.

To control support, choose an old coordinate j(i) in each c_i of weight >=3, with coefficient gamma_i nonzero. Apply the invertible block-triangular coordinate change sending u_i and v_i to their own new unit coordinates minus gamma_i times e_j(i), leaving w_i and V unchanged. For old columns of weight <=2 do not shift u_i,v_i. Each mixed c_i+u_i or c_i+v_i then has weight at most max(3,wt(c_i)): for a shifted column one old coordinate cancels and one new coordinate is added. A shifted spoke has weight two, local rim u_i-v_i has weight two because the shifts cancel, and the two edges through w_i have weight at most three. The intervening w_i are essential to avoid a four-coordinate cross edge when successive shifts differ.

For an old row j, an unshifted contribution from c_i is three if its coefficient is nonzero and zero otherwise. If j=j(i), the local six-column contribution remains three (both spoke evaluations and c_i are nonzero, both mixed evaluations vanish, and the local rim evaluation vanishes); the two cross edges through neighboring w's add two. Contributions from all i are disjoint, proving row weight 3d_j+2s_j. New row weights remain three or four. If the original matrix has dependent rows, choose an independent subset of the final rows to obtain full row rank; this cannot increase supports and preserves the row space exactly. This proves D.

## 3. Exact all-field nearest-codeword at column weight three

The earlier [bounded-occurrence reduction](sparse-hardness-agent31.md#4-constant-shift-bounded-occurrence-nearest-codeword-proof-of-theorem-c) applies over arbitrary finite fields with one modification to the rounding argument, given here explicitly.

Write a nearest-codeword problem as minimizing violations of linear equations A x=b over F_q. Split occurrences of every variable into distinct copies, padding each block to s^2 nodes, s=ceil(sqrt(number of occurrences)). Use the explicit 8-regular Margulis--Gabber--Galil multigraph on Z_s^2, whose second adjacency eigenvalue is <=5sqrt(2). For each copy block triple nonloop edges and subdivide each edge with a private intermediate z, imposing x_u=z and z=x_v as two equations. The minimum edge cost for fixed endpoints is exactly their disagreement. The degree bound remains 24 on copies. For each original nonempty equation on L variables, use private prefix variables z_j with

    z_1 = a_1 x_1,
    z_j = z_(j-1)+a_j x_j    (2<=j<=L),
    z_L = b.

All a_j are nonzero after cancelling or combining terms. Summing the equations gives the original relation; fixed occurrence values require at least one violation if that relation fails, and running-prefix assignment attains exactly one or zero. Constant false equations use the private pair z=0,z=b with b!=0; constant true equations disappear.

For multicolour consistency, let the label classes in a block of size N have sizes n_a, and let m=max_a n_a. The spectral inequality gives

    2 E_cross = sum_a |boundary(S_a)|
      >= (8-5sqrt(2)) sum_a n_a(1-n_a/N)
      >= (8-5sqrt(2))(N-m),

because sum_a n_a^2 <= mN. Thus 3 E_cross >= N-m, since 3(8-5sqrt(2))/2 >1. (Singleton blocks are trivial.) Rounding to a plurality label changes N-m copies and hence damages at most N-m original-chain equations. The violated subdivided equality equations pay at least this much, and can all be satisfied after rounding. This proves the exact optimum d and an efficient assignment decoder over any F_q.

Convert a reduced equation with coefficient vector c and right-hand side b to column c-bh with marker h, and include h. Every equation column has support <=3, not merely <=4: all ternary prefix equations are homogeneous, all nonzero right-hand sides occur on unary terminal or private constant-pair equations, and equalities are homogeneous binary equations. The supports with private coordinates ensure nonzero, pairwise nonparallel columns; for a constant-pair the nonmarker coefficient can be normalized to 1 and marker coefficients differ. Add 24 private padding pairs p,p+h. All nonmarker rows have weight <=25 and the marker functional is nonzero. Normalize a marked word by its nonzero marker value (weight unchanged). Then reduced-equation entries are exactly residuals; each padding pair has weight at least one, attainable by setting p=0. The least marked weight is 25+d. Every spanning family must contain a marked word and the marker-zero subspace is spanned by ordinary rows of weight <=25. It follows that L(M0)=25+d, exactly.

Apply D. For each weight-three column select its private output prefix coordinate z_j as the shifted coordinate. That row has original weight <=2 and is selected at most once, so its weight is <=8. All occurrence rows are unshifted and have new weight <=3*25=75; other ordinary rows have weight <=6 or <=4; the marker is never shifted. New wheel rows have weight <=4. The resulting column bound is three, rank can be made full by choosing an independent row subset, and L=75+3d. The projection in D, followed by selecting a marked word and normalizing and rounding, yields the stated decoder.

The binary complexity consequences are those already justified in the earlier manuscript (exact threshold k maps to 75+3k; for gap rho choose source gap R>26rho and k>=1). The reduction itself works over every finite field; we do not claim a particular source hardness theorem for a field without checking its scope. At binary column weight <=2 the columns represent a graph: columns with two ones are edges between their rows, columns with one one go to an auxiliary root, zero columns are loops. Jackson--Sokal's graphic invariant equals maximum pairwise mincut. To see the equality directly, any cut-space basis must separate every pair of distinct vertices in each connected component, giving the lower bound. A Gomory--Hu tree provides fundamental cuts that form a cut-space basis, with largest weight equal to that maximum pairwise mincut. Treat components separately. Hence polynomial computability there, and support three is the first possible hardness regime. In particular, Theorem E preserves arbitrary constant-factor hardness and W[1]-hardness at this sharp support boundary, not just ordinary NP-hardness.

## 4. FPT signed incidence: obtain a feasible labeling by compression

Now work over F2. Let n be the ordinary graph vertex count and m the column count. Represent every ordinary column by an edge uv; one-one columns go to a new root, zero ordinary columns become loops. Allow parallel edges and loops. We may freely label the root because subtracting its label from all vertex labels preserves all edge differences. For any fixed coefficient vector a of the l extra rows, each codeword in its affine coset has the form

    w_e(x)=x_u xor x_v xor b_e,

where b_e is the corresponding extra-row linear combination. The weight is the number of violated signed edge constraints x_u xor x_v=b_e. Loops with b_e=1 are unavoidable failures and are handled below without exceptions.

A deterministic iterative-compression procedure finds a labeling with at most k failures if one exists. Start with the empty edge list and any labeling, add edges one at a time, keeping a feasible labeling x on the prefix. If the new edge increases the failure count beyond k, there are exactly k+1 failed edges B. Switch labels by x: write the new labels x xor z. On edges outside B the new failure indicator is [z_u!=z_v], on B it is [z_u=z_v]. Enumerate the at most 2^(2(k+1)) label assignments z on endpoints of B. For each, the B-cost is a known constant; minimize failures on the other edges by an ordinary minimum cut with these fixed vertex labels. This is a polynomial max-flow problem (add source/sink and forcing capacities >m). Pick a pattern with total <=k, or declare the prefix infeasible if none exists. Every candidate labeling has one enumerated pin pattern, so infeasibility is exact. Loops contribute constant as required. Induct over m prefixes. Time is 4^(k+1) poly(n,m), and an actual feasible labeling is returned.

## 5. Generate all short-word spans using pair-pinned cuts

A single feasible representative is not enough: short marked words may replace heavier ordinary basis vectors. We must recover the span of all short words, not just one per coset.

Given a signed coset and one labeling x whose failed-edge set B has size b, switch as before. Enumerate at most 4^b assignments to endpoints of B. In any one branch, B-cost is fixed. Let F be the set of free vertices. For S subset F, put label 1 on S and on pinned-one vertices, label 0 elsewhere. The remaining cut cost g(S) is a submodular function on 2^F. Collect the following cuts:
- the two extreme choices S=empty and S=F, and an inclusion-minimal unconstrained minimizer of g;
- for every ordered pair u,v of distinct free vertices, the inclusion-minimal minimizing cut subject to u in S and v outside S.

There are at most |F|(|F|-1)+3 candidates, each produced by an ordinary min-cut computation. Inclusion-minimality can be ensured by taking the set reachable from the source in the residual graph of any maximum flow: every mincut's source side contains that reachable set, which is itself a minimum cut. Convert the cuts back to actual coset words.

**Filtration claim.** For every threshold t, the collected words of weight <=t span exactly the same subspace as all coset words of weight <=t (where spans are ordinary linear spans in the full ambient binary vector space, even though the coset is affine).

Suppose otherwise. There is a linear functional phi on the ambient vector space annihilating the collected short words but taking value 1 on an omitted short word. Fix the endpoint-pin branch of that word. On free vertices, phi(w(x xor z)) is a constant plus an F2-linear combination of their labels, since every edge residual is affine in the vertex labels. Thus the family on which phi=1 is a single parity condition on S. If it is identically true, an unconstrained mincut is a feasible collected word; if identically false it contains no omitted word. Otherwise apply Goemans--Ramakrishnan, "Minimizing submodular functions over families of sets", Combinatorica 15 (1995), 499--513, Theorem 2 and Lemma 4 (public paper https://math.mit.edu/~goemans/PAPERS/submodular.pdf). Their theorem states that an inclusion-minimal minimizer of a submodular function over a parity family is either an extreme set or the unique inclusion-minimal minimizer under two additional pins, one included and one excluded. The family |S intersect T|=p mod 2 is a parity family by their Lemma 4. The fixed-pin cut cost on free vertices is submodular, so all hypotheses apply. Consequently a minimum-cost word with phi=1 in this branch belongs to the collected family. Its weight is <=t because the omitted word is feasible in the branch. This contradicts annihilation. All collected words are actual coset words, giving equality of spans.

This argument is valid simultaneously for all t, because the collection is independent of t and phi. The external parity theorem is used exactly as stated, not as an unproved assertion about pairwise vertex separation. Its full text was accessed; web screenshot transport failed.

For threshold k, enumerate all 2^l coefficient choices of the distinguished rows. In each signed coset, run the compression procedure at k; if no word exists skip that coset. Otherwise B has size <=k, so the pair-pinned collection costs 4^k poly(n,m). Discard words heavier than k and take a linear basis of their union; compare its rank with the full supplied row rank. The filtration claim in every coset proves the exact threshold criterion. Total deterministic time 2^(l+2k+O(1)) poly(input size), including basis construction. Enumerating k from zero up to the first success also computes the exact optimum within the same exponential dependence on L.

For the stronger parameter f, find a minimum-cost labeling in every coset by increasing k until compression succeeds. This costs 2^l 4^(f+1) poly. Each coset then has B of size <=f. Collect all pair-pinned candidates without filtering, at most 2^l 4^f (n(n-1)+3) words total. By the filtration claim their union generates every full-code threshold span. Sort by weight and greedily retain linearly independent words; the last accepted weight is precisely L. This proves F. The construction works on the supplied row-augmentation representation; no claim of efficient recognition of that representation class is needed.

## 6. Reproduction and limits

[GraphicFPT31.lean](../sims/GraphicFPT31.lean), blob 050a4516818d56d99c78b5285d6b663f9110f6b1, passes Lean 4.36.0-rc2 with --error=hasSorry. Eleven named standard-axiom-only results (two axiom-free) cover edge switching and its summed cost, the compression budget, fixed-pin costs, parity switching, abstract nonzero-support gadget bounds, and row sparsity arithmetic. Full max-flow, graph rank, spectral and parity-family theorems remain analytic/external.

[shifted_wheel31.py](../sims/shifted_wheel31.py), exact blob ffce6e0f5d145803765981b511f73e7a0c3bef1f, uses exact prime-field rank arithmetic. Passed 503 local support triples over fields of sizes 2,3,5,7; six literal full code spaces over F2/F3, 3000 sampled rank partitions, and 20927 multicolour assignments on small tori. These are finite checks, not proofs of 3-connectivity or the spectral theorem.

[fpt_graphic31.py](../sims/fpt_graphic31.py), exact blob 5d6276da5a43e13d00922f7efce4505f0fcd3767, implements the deterministic algorithm with standard-library Edmonds--Karp mincut and exact GF(2) rank. Passed 400 random signed systems (including loops and multiplicities), 3017 exact comparisons of complete short-word spans across thresholds, and 160 random augmented incidence cases with up to three extra rows. The tests compare the subspaces themselves, not merely a numerical bottleneck.

The new statements are companion author-level theorems, not a second or third count of Jackson's original complexity question. Independent review of the rank-preserving support transform, multicolour spectral rounding, and parity-family filtration bridge is invited.
