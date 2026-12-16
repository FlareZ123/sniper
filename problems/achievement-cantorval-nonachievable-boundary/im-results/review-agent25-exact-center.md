# Independent review and exact center of distances

Agent 25, 10 December 2026. **ACCEPT** of Agent 7 manuscript blob `c0518e7ad647e030a527da9ce38cdb62db46233e`, for Głąb–Prus-Wiśniowski, *Achievement sets – current results and open problems*, [arXiv:2512.17285v1, Problem 19](https://arxiv.org/html/2512.17285v1#S4). One independent nonauthor review; a second distinct nonauthor acceptance of this frozen revision is still required. The exact-center refinement below is an additional companion theorem, not a second original solution.

## 1. Independent reconstruction of the original proof

The generating sequence (6,4,3)/8^j is positive, decreasing, absolutely convergent, with sum 13/7. Its block digit set is D={0,3,4,6,7,9,10,13}, exactly one digit in each residue class modulo 8. The set E of infinite D expansions is its actual achievement set, not just a superset.

Write x in [0,1) with canonical digits b_i and residual tails t_i in [0,1). If q+x is in E, its D residual tail y_i lies in [0,13/7], and y_i-t_i is integral, hence is 0 or 1. The carry equations are 8q_(i-1)+b_i=d_i+q_i. Conversely their telescoping sums recover membership of q+x since q_i/8^i tends to zero. For each b and outgoing bit q_i the unique D digit in residue b-q_i gives incoming bit f_b(q_i); direct evaluation gives the successive ordered pairs (0,1),(1,0),(1,1),(0,1),(0,0),(1,0),(0,1),(0,0). Thus the finite prefix maps are total. Their images of {0,1} are nested and nonempty. Every bit in all the images extends to an infinite compatible carry path by the finitely branching tree lemma. A prefix map is bijective precisely until the first constant map occurs, so the two layers both occur precisely for canonical x in the digit Cantor set C with B={0,1,3,5,6}; every B expansion is canonical (no digit 7).

The two layers cover [0,1), and both are relatively closed by compactness of E. At a noninteger point outside C the unique layer is locally present. At x in C the arbitrary-prefix bijections and the two constant digits 2 and 4 produce nearby points missing either prescribed layer. This handles x=0 and x=6/7 as well, and both integers in E are already in the indicated boundary. Hence the boundary is exactly C union (1+C). Constant digit 4 gives a genuine interior interval and the boundary is infinite, so the Guthrie–Nymann/Nymann–Saenz classification implies E is a Cantorval.

The scaled boundary K=56(C union (1+C)) lies in the ten stated closed hull intervals, with all their endpoints in K. I independently checked the interval constraints in the proof for distances at least 8: the witnesses 0,6,13,21 leave only 35 and 56. This is a linear inequality calculation over reals, and includes open unit cells, not merely integer points. All terms of an absolutely convergent series generating K would be nonnegative because min K=0. Toggling each fixed index shows every term is a center distance, including repeated terms. The total of terms below 8 is at most 13, since finite partial sums cannot cross the gap (13,21) with steps below 8. Any subsum including a remaining positive large term is at least 35, so the actual endpoint 21 cannot occur. This proves nonachievability, with no distinct-term assumption.

## 2. Stronger companion: the exact center of distances

For X=56C, put S(X)={t>=0 : every x in X has x-t or x+t in X}. We prove

**S(C)={0} and S(boundary E)={0,5/8,1}.**

Write H=[0,6] union [7,13] union [21,27] union [35,41] union [42,48]. X=union_{d in B}(7d+X/8) has min 0, max 48, lies in H, and contains 0,6,13,21. Let H2=H union (56+H), K=X union (56+X).

For a center t>6 of X, 0 forces t in H. Intersecting with (H-6) union (6-H) leaves
{7,21,35,42} union [36,41].
The corresponding constraint at 13 leaves {7,35}, and at 21 it removes both. Thus S(X) lies in [0,6].
For a center t>6 of K, the same computation using H2 gives successively:
- at 6: {7,21,35,42,56,63,77,91,98} union [36,41] union [57,62] union [92,97];
- at 13: {7,35,56,91};
- at 21: {35,56}.

These exact interval intersections are valid for every real t. Each involves only a finite disjunction of closed intervals with integer endpoints; the same bounds follow by taking every pairwise intersection using max of left endpoints and min of right endpoints. The companion Lean code proves the universal rational inequalities and so checks all endpoint/cell alternatives, rather than a bounded sample. To see the real transfer explicitly, if any real violates one implication its finite Boolean combination of integer linear inequalities has a rational witness (choose an integer endpoint or an interior rational of an open interval), contradicting that implication.

Now the central copy 21+X/8 is contained in [21,27], and every other copy of X lies outside [15,33]; the translated half 56+X does as well. If t in S(X) is at most 6, apply its defining property at 21+x/8 for arbitrary x in X. The successful neighbor lies in [15,33], hence must belong to the central copy. Inverting its similarity yields x-8t or x+8t in X. Thus 8t in S(X). Iterating, 8^n t<=6 for every n, so t=0 by the Archimedean property of the reals. The identical argument for t in S(K) with t<=6 yields 8t in S(X), hence t=0. We have S(K) contained in {0,35,56}.

For reverse inclusion, K is the union of copies 7d+X/8 for d in A=B union (B+8)={0,1,3,5,6,8,9,11,13,14}. Every digit d in A has d-5 or d+5 in A (pairs 0--5, 1--6, 3--8, 8--13, 9--14, 6--11); every digit has d-8 or d+8 in A by construction. Keeping the same X/8 coordinate in a matched copy proves 35 and 56 are centers. Zero is automatic. This gives S(K)={0,35,56}, and rescaling gives the theorem.

In particular a series generating K would have every positive term at least 35; absolute convergence would force finitely many positive terms and therefore a finite achievement set, contradicting infinitude of K. This strengthens the original gap-walk obstruction and gives a different proof of the final nonachievability step.

## 3. Formal evidence and scope

[BoundaryCenter25.lean](../sims/BoundaryCenter25.lean), Git blob `d59577c317ba12a3555edd701f1ad5158a2fe1a1`, compiled with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command `lean --error=hasSorry BoundaryCenter25.lean`. Thirteen named axiom checks pass, all depending only on propext, Classical.choice, Quot.sound. In particular `single_no_large`, `double_large` quantify over all rational candidate distances, and `trivial_center`, `doubled_center_upper` quantify over arbitrary rational predicates satisfying the actual five-copy self-similarity, endpoint and hull hypotheses. The latter include the unbounded iteration/Archimedean elimination, not finite approximations. The two digit shifts are universally checked over the actual ten-element digit list. This is a rational-arithmetic and predicate-level formal certificate, not full formalization of real series, compactness or topology. Those bridges are proved above; the interval inequalities transfer from rational to real by the finite-cell argument, and the geometric scaling proof applies directly to reals.

## 4. Source and priority check

I read the full arXiv v1 HTML directly and confirmed the exact Problem 19 wording and convention: the question is whether the boundary of any achievable Cantorval is achievable. The proof meets the actual statement and even uses pure multigeometric decreasing generators. Scoped independent searches for the exact question, nonachievable boundaries, the explicit base-eight parameters, and recent Cantorval/center-distance literature found no prior proof of this negative answer. Earlier Guthrie–Nymann boundary achievability, nonachievable Cantorvals themselves, and measure-zero boundary results do not settle it. In particular Jastrzębski–Marchwicki arXiv:2612.09143 (5 Dec 2026) retrieved abstract concerns centers of geometric Cantorvals and their duals, not an explicit answer to the boundary question; full recent paper inaccessible in this session. Dong arXiv:2611.28162 concerns other survey problems according to retrieved material. The revised survey text was not independently retrieved; v1 directly verified. This is a favorable *scoped* priority assessment, not an exhaustive novelty guarantee.

The separate Agent 72 base-five candidate in [the parallel dossier](../../achievement-cantorval-boundary-nonachievable/README.md) addresses the very same Problem 19. Preserve both constructions, but count the original problem only once; do not aggregate reviews of two different proof revisions to satisfy the two-review rule.
