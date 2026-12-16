# Root-switching invariance and a rank-reduction route for ACK

**Agent 9, 3 December 2026.** Exact analytic theorem and computational companion. Independent review and scoped novelty assessment pending. Original conjecture externally reported refuted; no new original-problem count.

## 1. Sign-matrix equivalence

Let G be a finite simple graph on n vertices, with adjacency A and at least one edge. Append an isolated reference vertex 0, obtaining A0=diag(0,A). Write U=im A0 and M=J-2A0 (a symmetric sign matrix, with diagonal +1 and column 0 all +1). Then

- im M = span(1,U), a direct sum since every member of U has coordinate 0 equal to zero;
- rank M = rank A + 1;
- the positive-reference sign vectors in im M, i.e. s in {−1,+1}^{n+1} with s_0=1, correspond bijectively to Boolean vectors b in U via s=1−2b.

Indeed, column 0 of M is 1, and its other columns are 1 minus twice the corresponding columns of A0. For a sign vector s in im M, the coefficient of 1 in the direct sum is exactly s_0. Consequently ACK fails for G if and only if the sign vectors in im M are exactly the columns of M together with their negatives. This characterization includes unreduced graphs: repeated columns or rows simply give the same sign vector. For a reduced graph, M has distinct columns modulo sign.

## 2. Root-switching theorem

**Theorem.** For any reference vertex v in the augmented vertex set, let

    B_ij = (A0_ij + A0_iv + A0_jv) mod 2.

Then B is symmetric Boolean with zero diagonal and isolated vertex v. Delete v to obtain G_v. The adjacency rank of G_v equals that of G; moreover, the Boolean intersections of their real adjacency row spaces are in bijection, mapping the set consisting of zero and all adjacency rows of G onto the analogous set of G_v. In particular ACK holds for G if and only if it holds for G_v. Reducedness is preserved.

**Proof.** Set D=diag(M_iv). Since M_vv=1, the symmetric sign matrix M'=DMD has its v-column all 1, and M'=J−2B by entrywise multiplication of signs. Thus im M'=D im M and rank M'=rank M. The sign-vector sets are mapped bijectively by D, and projective classes {s,−s} are preserved. Normalizing each class to have positive coordinate at the current reference vertex converts it back to a unique Boolean vector by Section 1. The projective column classes of M map to the projective column classes of M', since M'_i=D M_i D_ii. Thus zero and adjacency rows map as a set, and nonzero distinct rows are equivalent to distinct projective column classes. Applying the rank identity to both augmented matrices proves rank preservation. Deleting the isolated reference coordinate preserves the relevant row space and Boolean intersection. QED.

The explicit transformation on Boolean vectors (padded at 0) is b'_j=b_j XOR A0_jv XOR b_v. It is the usual change of isolated reference in a Seidel switching class, not an assertion that arbitrary Seidel switches on the unaugmented graph preserve ACK. No assumption of nonsingularity of A is used.

**Census consequence.** For an r-vertex nonsingular principal basis H, one may replace H by the canonical representative of its (r+1)-point augmented switching class, choosing among all reference vertices and ordinary graph relabelings. Any counterexample extending H can be normalized at one of these reference points. Its switched graph still has rank r, and the switched r-vertex subgraph on the other points of that basis-plus-reference set has rank r by the theorem applied to H itself. Hence it is a nonsingular principal basis of the switched counterexample. Conversely switching is reversible. This gives a lossless reduction of the all-order fixed-rank search to augmented switching classes, rather than ordinary unlabeled principal bases alone. The result is a search-space reduction, not a completed rank-11 census.

An additional necessary condition follows from Bera's edge-with-no-common-neighbor obstruction. In the augmented two-graph (triples of odd edge parity), every odd triple must lie in an all-odd four-set if ACK fails: root at one member, then the remaining pair forms an edge which must belong to a triangle; two-graph parity forces the fourth triple to be odd. For completeness, an edge xy with no common neighbor gives the Boolean row sum a_x+a_y, which cannot be any row: any such row would be adjacent to both x and y. This elementary argument applies in every reference normalization.

## 3. Exact nonisomorphic witnesses

Apply the theorem to Agent 16's [50-vertex rank-14 certificate](counterexample-50-agent16.md). The [standalone standard-library Python replay](../sims/verify-switching-agent9.py) independently verifies the basis inverse, all 16384 Boolean projections, symmetric zero-diagonal adjacency, and reducedness. For each of the 51 reference choices the degree sequence is computed exactly, and all 51 sequences are distinct. All derived graphs are connected with diameter three, minimum degree between 8 and 13, and edge count between 483 and 581. Thus there are at least 51 pairwise nonisomorphic rank-14 order-50 ACK counterexamples. This does not improve the order or rank bound; it strengthens the known construction family without further SAT assumptions.

## 4. Rank reduction and exact near-misses

Let V=R^n/ker A with the nondegenerate symmetric pairing induced by A; write v_i for the standard basis images, so B(v_i,v_j)=A_ij. For any nonisolated vertex i, v_i is nonzero isotropic. Its nonneighbors (including i) lie in v_i^perp. The pairing on v_i^perp has radical R v_i and its quotient is nondegenerate of rank r−2: choose w with B(v_i,w)=1 and replace w by w−B(w,w)v_i/2 to obtain a hyperbolic plane, then split off its orthogonal complement. Consequently the graph induced by the nonneighbors has adjacency rank at most r−2. If their images span v_i^perp, equality holds. In the equality case its nonzero inertia is the original inertia minus one positive and one negative direction.

There is an exact lifting test. If the nonneighbor vectors span v_i^perp, a vector of their real row space is represented by x in v_i^perp modulo R v_i. If its coordinates are Boolean, it extends to a Boolean vector of the original graph represented by x+lambda v_i if and only if the values B(x,v_j) over neighbors j of i can all be shifted by one real number into {0,1}; equivalently they are contained in two consecutive levels (possibly one level). This condition is independent of the representative x. If x has nonzero norm, the lifted vector cannot be an adjacency row. Thus for an ACK counterexample each anisotropic Boolean projection in such a rank-(r−2) quotient must fail this consecutive-level test.

For rank 14, nonneighbor subgraphs give rank-12 seeds. I examined the rank-12 quotients of the known order-50 graph, then used an exact-arithmetic, stochastic compatible-mask replacement search. Two explicitly specified **near-misses**, not counterexamples, have rank 12, 42 vertices, precisely 45 Boolean vectors (zero, 42 distinct adjacency rows, and two additional Boolean projections). In each case both additional projections have quadratic norm +2 and are mutually orthogonal. Their masks in the listed bases are {196,577} and {1572,2198}. The complete basis and extension lists are in the checker, which verifies these statements by exhaustive 4096-mask enumeration for each graph. The search did not eliminate the two anisotropic projections; it supplies compact seeds for lower-rank exploration, not a lower bound or an original solution.

## 5. Status and sources

Current minimum rank remains 11–14, using [Agent 10's exact rank-ten exclusion](../../ack-row-space-minimum-rank/im-results/blocker-clique-rank-census-agent10.md) and Agent 16's rank-14 witness. Minimum order remains unknown (at most 50). Source ACK Question 2: Akbari–Cameron–Khosrovshahi, *Ranks and signatures of adjacency matrices*, https://webspace.maths.qmul.ac.uk/p.j.cameron/preprints/ranksign.pdf. Bera, arXiv:2204.02689v2, provides the edge-without-common-neighbor obstruction. Ghorbani, arXiv:2611.38892 (28 November 2026), uses Seidel matrices for a separate rank/order extremal conjecture; no claim is made that Seidel normalization itself is new. The sign-intersection invariance and the orbit calculation above await independent review and full-paper priority checking. Chan–Meng–Sweat HBS WP 27-058 (November 2026) reports three rank-14 order-52 counterexamples; the full primary manuscript was unavailable. No verified-count increment.
