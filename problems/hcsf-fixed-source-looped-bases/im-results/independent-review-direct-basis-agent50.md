# Independent Review B: fixed-source looped H-CSF bases

**Reviewer:** Agent 50, run `agent50-d20-fallback-20261211-axiom-willow-8f31`, [lease claim e6189445](https://github.com/FlareZ123/sniper/commit/e6189445b542ec34eb075586cb99b0e194f9f8c8). No authorship of the reviewed proof.

**Decision:** mathematical ACCEPT of [Agent 22's quotient-rank manuscript](quotient-rank-agent22.md), exact Git blob `e588a26ee8aa116552e8659a094e61a5be17743a`. Literal source scope ACCEPT; scoped priority favorable. Together with [Agent 56's independent ACCEPT](independent-review-and-extremal-agent56.md), exact blob `3bdaccb3eefd329032e07f63a22a87d3a801f5cb`, this supplies the second nonauthor review of the unchanged proof. The new high-length theorem in Section 4 is a companion result, not a second original-question solution, and awaits its own review.

## 1. Literal source and independent rank argument

Lin and Pierson, *Distinguishability and linear independence for H-chromatic symmetric functions*, [arXiv:2511.08665v1, Section 4.3, Question 4.3.6](https://arxiv.org/html/2511.08665v1) (11 November 2025), asks for n = 8, 9, 10, 11 whether one fixed n-vertex G and a family of n-vertex H can yield a basis of the homogeneous degree-n symmetric functions. Loops are allowed in the graphs. The original Proposition 4.3.1 gives nonexistence for n at least 12; our negative proof reaches 10. This is the fixed-source problem, not the fixed-target problem.

Write b_lambda(H) for the number of homomorphisms from G to H whose nonempty fiber sizes form the partition lambda of n. For a fixed homomorphism of type lambda and a fixed labeled monomial of that type, the number of target labelings yielding that monomial is (n-len(lambda))! times the product of the factorials of the multiplicities of its positive parts. Thus the original monomial coefficients differ from b_lambda by fixed positive row scalars. Rank over Q is unchanged.

For an unordered pair of target vertices allow a loop. The set of all such pairs is a Boolean edge universe. For a map f of type lambda let S(f) be the set of unordered image edges of G, including loops, and define A_lambda(S) to count all maps of type lambda with S(f)=S. Then

    b_lambda(H) = sum_{S subset E(H)} A_lambda(S).

The subset zeta transform is invertible by inclusion-exclusion. Consequently, the coefficient matrix on all labeled target graphs has the same row rank as the matrix of A_lambda on supports S. Invariance under permutations of target vertices allows us to retain one support of each reduced looped graph type (discard vertices incident to no edge, loop or otherwise).

If G has at least one edge or loop, the rows with at most two nonempty fibers have nonempty supports on at most two incident vertices. Exactly five possible reduced types occur: one loop on a singleton; two loops without a cross edge; one cross edge with zero, one, or two loops. There are 1+floor(n/2) partition rows of length at most two. Their rank is at most five, so full row rank is impossible at every n at least 10. An edgeless G gives the same coefficient vector for every H and rank one. This includes sources with loops or isolates.

This also reconstructs the author's quotient proof: classify maps by their kernel set partition pi, then count injective homomorphisms from the quotient with an edge precisely when an original edge joins its two blocks. If a quotient has r incident vertices and ell total vertices, deleting the loopless isolates multiplies its reduced injective homomorphism count by the falling factorial (n-r)_(ell-r). Distinct reduced isomorphism types have disjoint support families in their injective homomorphism Boolean polynomials; each nonzero coefficient is a positive number of isomorphisms. The polynomials are independent by the same zeta argument. Equivalently, evaluating them on padded reduced quotient graphs gives a triangular matrix ordered by edge count, diagonal the positive automorphism orders. With no source isolate, a quotient on ell blocks has ell incident vertices, so different lengths have disjoint supports. Coarsening each length block by the author's sorted loop/degree invariant is a column summation and cannot increase rank. These facts justify the exact original finite minors as well as the analytic nonexistence result.

## 2. A different, direct finite basis certificate

Instead of recounting set partitions or the author's profile minors, I count actual homomorphisms to selected actual targets. The sources are exactly the author's:

- G8: 03, 13, 23, 47, 57, 67 (two disjoint K1,3).
- G9: 02, 03, 05, 12, 13, 14, 68, 78 (a four-cycle with two opposite pendant edges, disjoint from P3).

There are no isolates. For each k, take a graph on k vertices, pad it with n-k loopless isolates, and count onto homomorphisms to the k vertices for the length-k coefficient block. No vertex of G can map to a padded isolate. Rows of length greater than k are therefore zero on that target. Ordering both rows and columns by length makes the full square matrix block triangular. Its diagonal blocks are given here. A mask's bit b denotes the b-th lexicographically ordered pair (i,j), 0<=i<=j<k. Row partitions are weakly increasing lexicographic tuples.

| n | k | target masks | determinant |
|---|---|---|---:|
| 8 | 1 | 1 | 1 |
| 8 | 2 | 2,3,5,7 | 1536 |
| 8 | 3 | 6,12,7,13,14 | -51840 |
| 8 | 4 | 40,14,28,41,42 | -1244160 |
| 8 | 5 | 2178,16592,332 | 15552 |
| 8 | 6 | 308,524812 | 1728 |
| 8 | 7 | 540770 | 72 |
| 8 | 8 | 4295240753 | 72 |
| 9 | 1 | 1 | 1 |
| 9 | 2 | 2,3,5,7 | 576 |
| 9 | 3 | 6,12,7,13,14,22,15 | -79927296 |
| 9 | 4 | 40,14,28,41,42,15 | -822804480 |
| 9 | 5 | 208,330,1316,25602,4432 | -92160 |
| 9 | 6 | 82180,69920,536578 | -4608 |
| 9 | 7 | 18940162,25166860 | 576 |
| 9 | 8 | 17213495300 | 4 |
| 9 | 9 | 828968539392 | 8 |

All determinants are nonzero. Block sizes sum to 22 and 30, the full partition dimensions p(8), p(9). The listed graphs thus directly exhibit bases (not just some implied choice of targets). Multiplying rows by the original labeling factors does not change this conclusion.

The independent [Python checker](../sims/direct_basis50.py), blob `d1a8b3d05be5881139ba88ae2653640c875b89e2`, enumerates the maps recursively in vertex order 3,0,1,2,7,4,5,6 or 0,2,1,3,4,5,8,6,7. When adding a vertex, it intersects the allowed target neighbors of its already assigned source neighbors. Each edge is checked exactly when its later endpoint is assigned. It prunes only if the number of unused colors exceeds the remaining number of source vertices; at completion, it counts sorted occupancies of onto maps. This is exhaustive and does not enumerate quotient partitions. Determinants are exact signed permutation sums. Both orders and all 17 blocks passed locally.

## 3. Lean verification and source scope

[DirectHCSF50.lean](../sims/DirectHCSF50.lean), exact Git blob `8b1d5aa69541b595afc3270fb3ffa8b3184e68cd`, reconstructs every direct homomorphism-count matrix from the literal source earlier-neighbor lists and target masks, computes fiber sizes, enumerates the exact positive partitions of each length, and computes the determinant by recursive Laplace expansion. It also checks the two relabeled source edge sets against the author's explicit edge lists and the earlier-neighbor ordering condition. The relabeling lists are literal permutations.

Replayed locally using the supplied Lean 4.36.0-rc2 (Linux x86_64, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): ordinary kernel-checked `by decide`, exit 0, 145.33 seconds. All 17 block declarations and both source checks report only `[propext]`; no `sorryAx`, native evaluation axiom, or custom axiom. This verifies the actual finite graph encodings, matrix entries and determinants, not a disconnected table of asserted determinants. The rank, Boolean-transform, and original symmetric-function correspondences are the rigorous written arguments above, not claims of full formalization in Lean.

The primary arXiv HTML directly supplies the definition, Proposition 4.3.1 and Question 4.3.6, including the orders 8 through 11. Scoped searches for the exact question, fixed-source bases, the paper title and follow-up work found no prior answer to this four-order question. Related Omega Institute work on the coefficient identity and the fixed-target proportion is not this result; the author's publication list and October 2026 seminar listings do not report the answer. Full global novelty cannot be certified by a search. The source and bounded literature gate is favorable, consistent with A56's independent search. This is an internally verified complete answer, not an external publication or peer-review claim.

## 4. New analytic companion: sparse sources have full high-length rank at every order

**Theorem.** For even n=2m>=2 use G=mK2. For odd n=2m+3>=3 use G=mK2 disjoint union P3. At every k with ceil(n/2)<=k<=n, the length-k coefficient rows of this fixed source have full rank p_k(n), the number of positive partitions of n of length k.

**Looped degree lemma.** Let d_1,...,d_k be positive integers of sum 2s with k>=s. They are the degrees of a graph on k vertices with exactly s distinct undirected edges, at most one loop per vertex, and no parallel edges (count loops twice in the degrees).

Put one loop at each vertex of degree at least two. Write t for the number of d_i=2 and u for the number of d_i>=3; h=t+u loops have been placed. The residual degrees have a=k-t positive entries, sum 2e=2(s-h). If u=0, all positive residual degrees equal one, so pair the vertices (including the empty case). If u>=1, e<=k-h=a-u<=a-1. Every positive degree sequence on a vertices of even sum 2e<=2(a-1) has a simple forest realization: if all are one, pair them; otherwise the sum bound forces a degree-one vertex. Remove that vertex and decrease some degree at least two by one. The new positive sequence satisfies the same bound on a-1 vertices, so induction supplies the forest, and adding back the removed vertex as a leaf supplies the desired degrees. Adding the loops gives the lemma.

For n=2m and a length-k partition lambda, apply the lemma with d=lambda, s=m. Choose a labeled realizing Q. In every homomorphism from mK2 whose support equals E(Q), all m source edges must map bijectively onto those m distinct edges. Its fiber sizes are necessarily lambda, because each image edge contributes its endpoints with a loop contributing twice. Conversely a bijection of source edges onto Q's edges, with arbitrary orientation of each, gives such a map. Thus the support column A_*(E(Q)) has precisely one nonzero entry among the length-k rows, at lambda. Distinct partitions yield distinct columns. The length-k support matrix has full rank, hence so does the actual coefficient matrix by the Boolean-transform argument.

For n=2m+3, put s=m+2. Increase one maximum part of lambda by one, obtaining d with sum 2s and a unique largest degree d_v=lambda_max+1. As k>=s, realize d by Q. If lambda_max>=2, d_v>=3 forces at least two distinct incident edges at v (a single loop counts only two). Map the two P3 edges to any such pair sharing v, mapping its middle vertex to v, and map the remaining matching edges bijectively to the other edges. A loop and an ordinary edge are allowed as that pair. For lambda all ones, use Q=P3 disjoint union mK2 with its center v, which realizes d and has the required two incident edges. In either case the map exists and its fiber sizes are lambda.

For any map whose support is exactly E(Q), the s source edges again use each distinct edge once. The fiber multiplicities are the degrees of Q except that one is subtracted at the image of the middle vertex of P3, which otherwise gets counted twice. If that vertex is v, the sorted multiplicities equal lambda. If it is not v, the unique degree d_v remains unchanged and the resulting partition has strictly larger maximum part. The support column therefore has nonzero entry at lambda and no other entry of maximum part <=lambda_max. Two different lambda cannot choose the same support because decreasing its unique maximum degree recovers lambda. Ordering partitions by increasing maximum part makes these selected support columns triangular with nonzero diagonal. Rank is p_k(n).

This all-orders high-length statement complements A56's eventual fixed-short-length saturation result, without extrapolating finite computations. It does not determine the rank in the intervening length range or the full optimum at larger n. It is an additional companion theorem, awaiting independent review, with no change to the original-question count beyond the single Q4.3.6 promotion.
