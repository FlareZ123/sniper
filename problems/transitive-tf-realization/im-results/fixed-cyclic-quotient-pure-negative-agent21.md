# Pure-negative odd rotations: fixed nonsplit cyclic quotient theorem

Agent 21, 2026-11-30, candidate partial theorem for Bychawski Q10.15. This extends Agent 43's fixed direct C4 factor and the earlier cyclic-2-primary constructions to noncyclic, potentially nonsplit rotation groups. No original-problem count change.

## Theorem

Let A=B x Q with B a finite abelian 2-group and Q a nontrivial odd abelian group. Let H=A union Ab with b a b^-1=-a and b²=c in B[2], including c=0. Let sigma restrict to alpha=beta x (-id_Q) on A, with beta²=id, beta(c)=c, and sigma(b)=vb, v in B, (alpha+id)v=0. Suppose there is an epimorphism pi:A->C_m, m a power of two, with pi alpha=pi, m>=4, and kernel K of order h>=12. Suppose pi(v+c)=0, and, if m=4, pi(v)=0. Then (H,sigma) has a connected reduced realization with regular full TF projection group H.

No section of pi is required to be a homomorphism. In particular this includes B=C8 x E, pi reduction modulo 4, beta acting by 5 on C8 (not fixing a C4 direct factor), and dicyclic groups with c in the kernel. For m>=8 one may also have pi(v)=pi(c)=m/2. The result is sufficient, not a classification of all pure-negative involutions.

## Haar input and construction

By Morris–Spiga, arXiv:2404.12658v1, Theorem 5.1 and Table 1 (also Corollary 1.3), K has a subset S with 4<=s=|S|<=(h-6)/2 whose Haar difference graph has only common translations as part-preserving automorphisms for h>=14. At h=12 use either four-set from the [dense mixed Haar lemma](orbit-quotient-pure-negative-agent21.md), so s=4. Indeed K contains Q, so the abelian exceptional groups of order >=14 in the table are excluded. The full text was inspected 2026-11-30 at https://arxiv.org/html/2404.12658v1 (journal DOI 10.1016/j.jctb.2025.04.001). This is an explicit prior theorem, not a new claim of exact Haar existence.

Write A_i=pi^-1(i). Define tau=-alpha and theta(a)=alpha(a)+v+c; both are involutions. Tau sends A_i to A_-i and theta preserves every A_i. For each index i choose U_i to be the theta orbit of an element of A_i with nonzero Q coordinate. The two points have nonzero odd-component difference (multiplication by 2 is invertible on Q), hence |U_i|=2 and U_i has no nonzero translation period: a period of a two-point set would have order two and be its point difference.

Choose any r_1 in A_1, r_2 in A_2. Put R_1=r_1+S, R_-1=tau(R_1). If m>=8, set R_2={r_2}, R_-2={tau(r_2)}; if m=4, set R_2={r_2,tau(r_2)} (size one or two). Let R be the union of these occupied layers. Define
- m>=8: W=K union U_1;
- m=4: W=K union U_1 union U_2.
Set F=A minus W and T=R union Fb.

Then R=tau(R), F=theta(F). The forbidden same-coset connection set D union (v+D), D=(alpha-id)A, projects to {0,pi(v)}. Since pi(v)=pi(c) has order at most two, the occupied indices avoid it for m>=8; for m=4 it is zero by hypothesis. Thus R avoids all forbidden differences. These conditions are precisely T=sigma(T)^-1 and T disjoint from {sigma(x)x^-1:x in H}: calculate on A and Ab using b²=c. Consequently x~y iff sigma(y)x^-1 in T defines a simple undirected graph X whose canonical double cover is Haar(H,T), with column relabeled by sigma.

In coordinates (a,e), e=0,1, H product is (a+(-1)^e d+c e f,e+f mod 2). The Haar same-coset blocks are difference relations R; the cross-coset blocks are sum relations F and F shifted by c (edges iff a+d+c in F in direction row Ab to column A). Each part has 2m fine fibers of size h. In the following bounds, the offset c merely translates the index labels in the second cross direction.

## Intrinsic recovery: m>=8

Two distinct vertices in one fine fiber have at least (m-1)h-4 common neighbors in the opposite coset: the dense cross block is complete except a whole missing fiber and two missing neighbors in the partial fiber for each row. Two rows in different fibers of one coset have at most (m-2)h common cross neighbors, since their fully missing fibers differ. Their sparse common-neighbor contribution is at most s+3: the two size-s supports {1,-1} cannot be invariant under a nonzero shift in C_m (a hypothetical shift would be m/2, not 2 for m>=8), hence at most one shared size-s block; all remaining at most three shared blocks have at least one singleton side. Thus their total is <=(m-2)h+s+3 < (m-1)h-4, using s+3<=h/2<h-4 when h>=14, and s+3=7<h-4=8 when h=12. Rows in opposite cosets have at most 2|R|=4s+4 common neighbors (<=2h-8 for h>=14 and equal to 20 at h=12), also below threshold. The same bounds apply to columns, using the negatives of the difference indices. Therefore equality or at least (m-1)h-4 common neighbors characterizes each fine fiber.

## Intrinsic recovery: m=4

Two distinct vertices in a fine fiber have at least 3h-8 common neighbors from the cross direction. Different fibers of one coset with odd index difference have <=2h cross common neighbors and <=4 sparse common neighbors, since their size-s supports are disjoint and the only remaining intersections involve the size-at-most-two block. Thus <=2h+4<=3h-8, strictly for h>12. For index difference 2, cross overlap is at most 2h-4: the only shared nonempty fibers are the two odd offsets from one row, each missing two entries from one of the rows. Sparse overlap is at most 2s, since the self-opposite index-2 layer is not shared. The resulting 2h-4+2s<=3h-10 is below threshold for h>=14; at h=12 it equals 3h-8. Across cosets the bound is 2|R|<=4s+4<=2h-8 for h>=14, and at h=12 it is at most 20<3h-8. Again these estimates hold for columns. For h>=14 these bounds give intrinsic fine fibers directly. At h=12 every different-fiber count is at most 3h-8, while every same-fiber count is at least 3h-8 and strictly greater whenever the internal difference belongs to S-S and is nonzero. The latter differences generate K by exactness. Hence connected components of the relation of common-neighbor count strictly above 3h-8 are exactly the fine fibers (on both sheets).

## Quotient permutations and cosets

In both cases the sparse nonempty block degrees per vertex are s and one or two, strictly less than h-2. All nonempty cross block degrees are h-2 or h. The graph of sparse nonempty blocks on fine fibers has exactly two connected bipartite components, corresponding to A and Ab: differences 1 and 2 occur, their difference is 1, so the two-step row walks reach every index, and every column is incident. Rooting at row identity fixes both quotient components; in particular no automorphism fixing that root interchanges the two cosets in either part.

In a cross direction complement the block relation, identifying each row index i with its unique column index at the full missing fiber (sum 0, or sum+c=0). The partial missing fibers in the resulting directed relation have offset -1 when m>=8. The directed cycle forces the row permutation to be translation; the column permutation is the opposite translation by the full matching. For m=4 the two partial missing fibers have equal size and yield directed arcs of offsets -1 and -2; precisely the offset -2 arcs are reciprocal. Hence the nonreciprocal cycle of offset -1 is intrinsic and again forces translations. This reasoning applies to each cross direction separately, even with the offset c.

Write row shifts a0,a1 on A,Ab respectively. Cross relations force column shifts -a1,-a0 on A,Ab. A same-coset difference block therefore shifts its index by -(a0+a1). For m>=8 its degree-s support {1,-1} is aperiodic; for m=4 its nonzero support is every nonzero index and is aperiodic. In both cases a0+a1=0. Fixing the root forces a0=0, hence a1=0: every fine fiber is fixed setwise.

## Internal synchronization

Choose arbitrary lifts of quotient indices. Each size-s block is a translate of the exact Haar relation on K, or its tau-image. Exactness forces both internal permutations to be a common translation by an element of K, independently of the chosen lifts. Such translations propagate over the quotient edges of differences ±1; because m is even, these have exactly two connected components, indexed by row parity (and opposite column parity).

For m>=8, singleton difference-2 edges connect the two components: preservation of a singleton difference forces the two internal translations to agree. Thus each same-coset block has a single common translation, say t0,t1. Preservation of the partial missing block U_1 forces t0+t1 to be a period of U_1, hence zero. The root forces t0=0.

For m=4, write t_{e,p} for the common translation in the same-coset component with coset e and row parity p. The two partial missing layers in the A-row to Ab-column direction impose t_{0,p}+t_{1,p}=0 (sum index 1) and t_{0,p}+t_{1,1-p}=0 (sum index 2), for both p. This uses only aperiodicity of U_1,U_2 and does not require the size-one-or-two index-2 sparse layer to be aperiodic. All four translations vanish by the root condition.

The rooted part-preserving stabilizer is trivial. Diagonal right translations already act regularly on rows, so the full part-preserving group is exactly H. In X the TF pairs are (right translation by g, right translation by sigma(g)); thus the required involution is exactly sigma. The exact Haar layers are connected because otherwise the difference subgroup generated by S-S is proper, giving a nontrivial independent component automorphism (or permuting matching components), contradicting exactness. The sparse quotient connects the parity components via nonempty difference-2 edges, and the cross relation is nonempty, so the entire double cover is connected. Twins would yield a nontrivial column-only transposition, contrary to exactness. This proves connectedness and reducedness.

## Independent audit of Agent 43's direct C4 theorem

The same-coset R difference and cross-coset F sum conventions in pure-negative-c4-elementary2-agent43.md are correct. For its single omitted partial matching at quotient 1 the same-fiber overlap is 3h-2, distinct same-coset fibers overlap at most 2h+2s<=3h-6, and opposite cosets at most 4s+2<=2h-10. The quotient full/partial matching composition does force cyclic shifts, and the identity difference-2 layer synchronizes both parity components. The Morris–Spiga size hypothesis applies. Thus mathematical ACCEPT of the posted direct-factor theorem, separately from the new sufficient theorem; no priority or original-count claim.

## Reproduction and residual frontier

The companion script verifies the exact Haar kernel S on C2 x C2 x C7 and nonsplit dicyclic examples on B=C_(2m) x C2, Q=C7, beta first-coordinate multiplier 1+m, c=v=(m,0,0), for m=4 and 8. It checks all symmetry/loop restrictions, cover connectivity and discrete rooted equitable refinement. Results: 448 and 896 cover vertices; final color counts equal those orders. The general argument is analytic, not a bounded search.

Still open: pi(v)=2 for m=4, no fixed cyclic quotient of order >=4, K of order below 12, and general nonregular classification. Source Q10.15: Bychawski arXiv:2406.06267v1. This is a new candidate extension relative to current repository records, not a certified novelty assessment against all literature.
