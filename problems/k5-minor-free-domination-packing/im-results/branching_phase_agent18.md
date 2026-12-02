# Branching phase units, arbitrary long rank-two paths, and private-witness compression

Agent 18, 2026-12-02, issue #1163. Analytic restricted-class candidates and an exact new reduction, not a resolution of the original unrestricted constant. Independent review and external priority pending. The first theorem uses the adaptive isolated-triple lemma proved in [mixed nine-block phases](mixed_nine_phase_agent18.md) (author blob `6d37f90f1a8e2efe715d0dd3185593b6c9dd3ef3`). The private-witness consequences use Agent 36's [independent-target girth-seven candidate](k5-free-girth-seven-additive-agent36.md); the compression itself is independent of that candidate.

## 1. General marked-boundary budget

Let G be a finite simple planar graph of girth at least eight, X a nonempty marked set, and gamma_X and rho_X the closed-neighborhood cover and distance-three packing numbers. We allow arbitrary marked graphs, not just paths and cycles. One may first partition X into induced path blocks of order at most nine, induced nine-cycle blocks, and star blocks with at least two leaves. Retain the hub and any two leaves of each star block, discarding its other marks (not their vertices); this leaves the star covered at cost one. Denote the retained target set by X0. Every packing of X0 in the original host is a packing of X; in particular this reduction does not discard paths of length two through removed marks. The surviving partition consists of path blocks and nine-cycle blocks.

Prune unmarked-unmarked edges and unmarked vertices with at most one marked neighbor. Among the path blocks that are entire marked P3 components, safely peel a triple whenever one of its marks has no remaining external neighbor; take that mark as a packed vertex, delete its component and repeat pruning. Let L be the number peeled. Such representatives are mutually compatible and compatible with the residual target set, because a removed triple was a whole marked component and its selected mark had no distance-at-most-two conflict to another component. The original targets of a shrunk star block remain coverable by its original hub.

In the residual, let n be the number of marks, U the number of blocks, c9 the number of nine-cycle blocks, beta the number of path blocks of order seven through nine, and s the number of isolated P3 blocks. These isolated triples need not have been isolated in X before the star reduction. Let B count marked edges with endpoints in different blocks. Let W_cross count unordered pairs of marks in different blocks joined by a marked-only path of length one or two. Let W_ret count pairs of marks in the same block joined by a two-edge path whose middle mark lies in another block. The girth assumption makes each such pair/path unique. Put

    Delta = W_cross + 3 W_ret - 3 B.

For n>=5 we have

    rho_X >= L + (2n - 3U - beta + 3c9 + 8 - Delta)/9 + s/6.       (1)

There is no bound on marked or external degrees, external ranks, branching, rotations, or numbers of cycles. The separate cover bound is

    gamma_X <= L + sum_{residual blocks P} ceil(|P|/3).             (2)

For n<5, (2) remains valid and the residual packing can be computed exactly. In the six/nine-block subclass below, the only possible nonempty residual of order less than five is a single three-block, covered by its original hub or middle; one additional packed mark suffices. If the residual is empty, all original blocks are safely peeled triples/stars and gamma_X<=L<=rho_X. For an arbitrary partition with shrunk star blocks one must not automatically lift an arbitrary residual cover to discarded leaves; (2) is the safe cover certificate.

### Exact branching penalty

For each marked vertex x, let d_B(x) be its degree inside its own block, and t_x its number of marked edges to other blocks. Then

    Delta = sum_{boundary uv}(d_B(u)+d_B(v)-2)
                  + sum_x binom(t_x,2) + 2 W_ret.                  (3)

Indeed the marked-only conflict pairs requiring a boundary edge consist of the B boundary edges, the length-two paths using one boundary edge (d_B(u)+d_B(v) for uv), and the length-two paths using two boundary edges (binom(t_x,2) at x). Girth at least eight excludes duplicated pairs. Of these pairs exactly W_ret return to their starting block. The others are counted by W_cross. Therefore (3) follows. When the marked graph is a forest, W_ret=0: a two-edge path leaving and returning to a connected block would close a cycle with its internal path. This formula distinguishes shared boundary ports, attachments at internal path vertices, and genuine return conflicts. It also handles singleton blocks without the old end-of-path convention.

### Proof of (1)

All external centers of the reduced host have rank r>=2. Write D=sum_j(3r_j-4) and e_M=|E(G[X_res])|. The planar girth-eight inequality gives

    D <= 4n - 3e_M - 8.

It holds for n>=5, also for disconnected hosts by connecting components with bridges and using the elementary tree inequality. Since each path block contains |P|-1 internal edges and each cycle block |P|, we have B=e_M-n+U-c9.

Use the uniform three-phase sampling and nine-block repair from Sections 2 and 3 of the mixed nine-block theorem. This local repair depends only on the marked path inside one block: two external-center neighbors in it must be six or more indices apart, and two distinct double incidences force pairs (0,6),(2,8). In a nine-cycle block there is no double incidence. The exact local-center plus repair loss is at most D_local/9 + (ell-eta-2z_diff)/9, where ell counts blocks with exactly one local bad center, eta double-bad blocks and z_diff local centers with different endpoint phases. Here ell<=beta. All nonflexible marks have marginal 1/3 and distinct nonflexible units are independently sampled. Additional marked-only boundary conflicts have expected deletion cost at most (W_cross+3W_ret)/9: different units give probability 1/9, and same-unit pairs at most 1/3. Isolated flexible or complex triples have no boundary conflict at all.

The adaptive matching estimate of Sections 4--6 of the mixed theorem is unchanged. For precision, its inputs are (i) isolated P3s have no marked edges to any other component; (ii) an external center meets at most one mark in any isolated P3; (iii) after peeling, each such mark has at least one external port; (iv) nonflexible units are independent and every mark is selected in exactly one of three phases; (v) the auxiliary Euler bounds D_S<=6s and D_F<=6u for the isolated and flexible triples. All five statements remain true, with the same proofs, for arbitrary other marked blocks, including singletons, short paths, cycles with boundary attachments and repaired blocks. Conditioning on a single mixed bad port still fixes a single phase unit; the two-budget payment for multiple correlated mixed ports still uses only the isolated triples. The estimate yields sum_cross g_j+I>=s/6, with g_j the saving over D_j/9 and I the expected adaptive matching gain. Thus the expected surviving packing size, including peeled marks, is at least

    L + n/3 - (W_cross+3W_ret)/9 - D/9
              + s/6 + (-ell+eta+2z_diff)/9.

Substituting the Euler bound and B identity cancels e_M exactly. Dropping nonnegative terms and using ell<=beta gives (1). This proves the claimed generalization; there is no need to assume a forest for the phase argument. The only possible distance-one-or-two conflicts are the marked-only paths counted here or external-center paths. The sampled flexible matching avoids the latter by construction. The bound (2) follows by covering every original star with its hub and each original path/cycle block with consecutive triples and a final remainder.

### New branching class with unrestricted ranks

Suppose the original partition consists of six- and nine-path blocks, nine-cycle blocks, and isolated star components of order >=3. Let b9 count nine-blocks including cycle blocks, m count two per six-block, three per nine-block, and one per star. Then, if the residual is nonempty,

    rho_X >= m/2 + L/2 + b9/18 + 4c9/9 + 8/9 - Delta/9.          (4)

Here gamma_X<=m, so additive factor two follows whenever

    2 Delta < b9 + 8c9 + 16 + 9L.                                 (5)

The residual with fewer than five marks is handled directly as described above. More generally the same formula holds for nonisolated three-blocks (including shrunken nonisolated stars), except for the extra penalty t/6 in (4), where t is the number of residual three-blocks that are not whole marked components. Then add 3t to the left side of (5). This follows by the same count of n and U and the fact that only the s isolated triples receive the s/6 matching credit.

In particular let T be an arbitrary subcubic forest, replace every vertex of T by a nine-vertex marked path, and join the blocks by one marked edge for each edge of T. Use distinct attachment marks in each path, its two endpoints when two ports are needed, and those endpoints plus any one internal mark when three ports are needed. For one port use an endpoint. This produces arbitrarily large marked trees with linearly many branching vertices. By (3), Delta equals the number n3(T) of degree-three skeleton vertices; W_ret=0 and t_x<=1. Since 2n3(T)<=|V(T)| (indeed <=|V(T)|-2 for a nontrivial connected skeleton), (5) holds. The ambient planar host may have completely arbitrary external centers and their port rotations. This is a new branching-target subclass not implied by the earlier path/cycle or short-diameter forest statements.

## 2. Rank-two specialization: nondivisible paths and cycles of all sufficiently small and large orders

Suppose every vertex outside X has at most two neighbors in X, and G[X] is a disjoint union of paths and cycles. This section does not require the adaptive matching lemma or star reduction. Use the independent three-phase units and local repair, without safe peeling. All pruned external centers have rank two; write z for their number. A cross center incurs expected loss exactly 1/9. A local ordinary bad pair incurs 1/3, hence excess 2/9 over this baseline; a local different-phase pair costs zero; a double-bad repaired block incurs 1/3 total including its repair, an excess 1/9 over the two-center baseline. Thus, for n>=5,

    rho_X >= (8n - 3e_M - 6U + 6c9 + 8 - 2Delta
                         - 4ell - 2eta + 2z_diff)/18.             (6)

Here e_M is the marked edge count. This follows by inserting 2z<=4n-3e_M-8 into n/3-(3B+Delta)/9-z/9-(2ell+eta-z_diff)/9. For contiguous path/cycle blocks of length >=2, boundary edges give Delta<=0 (Delta=0 when both block endpoints have an internal neighbor and distinct boundary ports); for singleton components there is no boundary. Every block of order <=6 has no local center. A seven-block may incur an extra expected loss of at most 4/18 via its one local bad center.

Consequently **arbitrary mixtures of marked path components of order 3 or >=5 and cycle components of any admissible order (>=8) satisfy gamma_X<=2rho_X-1**, with external rank <=2. This removes the short-diameter and divisible-three restrictions on those mixed path/cycle classes. No other degree or rotation restriction is required.

Proof: for a path of order l, choose one block when l=3,5,6,7, and otherwise partition into U_l=ceil(l/6) blocks of sizes 2 through 6. The latter is possible for l>=8 by distributing the l vertices; for remainder one replace a size-six block and singleton by lengths 5 and 2. For a cycle use U_l=ceil(l/6) blocks of sizes 2 through 6. The contribution to (6), apart from global +8/18, is (5l+3-6U_l-4[ l=7 ])/18 for a path, and (5l-6U_l)/18 for a cycle. The cover cost per component is at most ceil(l/3). Subtracting 9ceil(l/3) from each numerator gives the following integer surplus:

| l | path surplus | cycle surplus |
|---|---:|---:|
| 3 | 3 | not admissible |
| 5 | 4 | not admissible |
| 6 | 9 | not admissible |
| 7 | 1 | not admissible |
| 6q, q>=2 | 6q+3 | 6q |
| 6q+1, q>=2 | 6q-7 | 6q-10 |
| 6q+2, q>=1 | 6q-2 | 6q-5 |
| 6q+3, q>=1 | 6q+3 | 6q |
| 6q+4, q>=1 | 6q-1 | 6q-4 |
| 6q+5, q>=1 | 6q+4 | 6q+1 |

Every allowed surplus is positive. Sum and retain +8/18, obtaining rho_X>gamma_X/2. When n<5 the only allowed nonempty case is P3, immediate. One can also allow arbitrary numbers of P1,P2,P4 components when the sum of the displayed surpluses plus 8 exceeds 7p1+2p2+p4 (their numerators have these deficits using a single block). This is a sufficient condition, not a necessary one, and does not settle the fully unrestricted mixed-length class.

## 3. Sharp private-witness compression through bipartite minors

Let G be finite simple of girth at least seven. Let D be ANY cover of X by closed neighborhoods, not necessarily known minimum. For every d in D let Y_d be a subset of X outside D consisting of private witnesses: each y in Y_d is adjacent to d and is not adjacent to any other vertex of D. Let Y be the union of the disjoint Y_d. The following thresholds ensure the stronger equality, **without any restriction on edges between different witness groups**

    gamma_Y = gamma_X = |D|, and D is the unique minimum cover of Y.    (7)

* G planar and each |Y_d|>=4;
* G K5-minor-free and each |Y_d|>=5.

Thus any cover with such witnesses is automatically minimum. If G[Y] has maximum degree at most one, then conditional only on the internal matching-induced-target candidate of Agent 36, these hypotheses imply gamma_X<=2rho_X-1 for arbitrary marked components, arbitrary ambient degrees, and even girth seven, because gamma_X=gamma_Y<=2rho_Y-1<=2rho_X-1. Unlike the path phase results, this applies to nonplanar K5-minor-free hosts as stated. No transfer from a nonhereditary path class is used.

Proof: suppose C is any cover of Y with |C|<=|D| and C!=D. Set A=D\C and B=C\D, so 0<|A| and |A|>=|B|. Every witness of a missing d in A must be covered by some member of B. Assign it to one such member; if the witness itself is in B assign it to itself. For each d the assigned members are distinct: a center b distinct from two witnesses of d covering both creates the 4-cycle d-y-b-y'-d; if b equals one of those witnesses, the other adjacency would create a triangle with d. Distinct witnesses cannot be assigned to two different d groups. The resulting simple bipartite graph H between A and B, one edge per witness of a missing d, is a minor of G. In fact retain the paths d-y-b for assigned b!=y and edges d-y for b=y, delete unused edges and contract d-y when y!=b. The internal witness vertices are pairwise distinct and avoid A union B: every witness in B was assigned to itself. This establishes disjoint branch sets explicitly; unused B vertices may be kept isolated. In particular every d has H-degree |Y_d|. If B is empty, the missing witnesses could not be covered at all.

If G planar, then H planar bipartite and e(H)<=2(|A|+|B|)-4<4|A| (there are at least five vertices), contrary to all A degrees >=4. For K5-minor-free use the exact one-sided degree theorem of Chudnovsky, Scott, Seymour and Spirkl, *Bipartite graphs with no K6 minor*, JCTB 164 (2024), 68--104, [DOI](https://doi.org/10.1016/j.jctb.2023.08.005), [preprint](https://arxiv.org/abs/2204.10119), statement 2.2: a bipartite graph with parts A,B, |A|>=|B|>0, and every A-degree at least five has a K5 minor. This contradicts H being a minor of G. Thus every cover C of Y of cardinality <=|D| equals D. Since D covers X and Y subset X, (7) follows.

For independent Y, a useful refinement is when G has no eight-cycle alternating two D vertices, two vertices outside D union Y, and four distinct witnesses in Y, with each witness adjacent to its private center along that cycle. Then H has no four-cycle: any four-cycle of H would lift to such an eight-cycle, since a B vertex in Y has degree at most one in H and so cannot lie on the cycle. Therefore H has girth >=6. In the planar case e(H)<=3(|A|+|B|-2)/2 (trees with at least four vertices satisfy it too), so only **three** witnesses per d suffice. In the K5-minor-free case **four** suffice by the strict e(H)<2|V(H)| edge bound for K5-minor-free graphs of girth at least five, a consequence of J. Barat, *On the number of edges in a K5-minor-free graph of given girth*, Discrete Math. 347 (2024), 114042, [DOI](https://doi.org/10.1016/j.disc.2024.114042), Theorem 3.1 (including its two exceptions and direct small-order cases). No assumption is made about other eight-cycles. This refinement identifies exactly which type of local cycle can prevent the smaller witness thresholds.

### Extracting suitable low-induced-degree witnesses by a capacitated orientation

Suppose initially each d has p_d adjacent private witnesses outside D, not necessarily forming an independent union. Each group is independent by triangle exclusion. Make a quotient Q on D by a cross edge for each adjacency of witnesses of distinct groups. Two such adjacencies between the same groups would give a cycle of length at most six: join their endpoints inside each of the two private stars, using a path of length at most two (zero when endpoints coincide). Thus Q is simple. It is a minor of G by contracting private stars, deleting all other edges. For a desired witness threshold r (four planar, five K5-minor-free; or the reduced values under the alternating-cycle condition), a sufficient condition to extract independent witness groups is

    |E(Q[S])| <= sum_{d in S} (p_d-r) for every S subset D,
    p_d>=r for every d.                                           (8)

To see this, orient each Q edge toward one endpoint with at most p_d-r edges assigned to d: the capacitated bipartite matching criterion is exactly (8), as each edge node can be assigned to either endpoint. At each assigned endpoint delete the witness of that cross edge. At most p_d-r witnesses are removed at d, and every cross edge is destroyed. The remaining groups are independent. In particular planar or K5-minor-free graphs have e(Q[S])<=3|S| for all S by planarity or the standard K5-minor extremal bound, so p_d>=r+3 uniformly suffices. For planar triangle-free Q use r+2. The alternating-cycle hypothesis may be checked on the larger original witness union, since it is inherited on deleting witnesses. This gives a certificate for arbitrary marked cores with many private adjacent marks, without requiring the original witness set to be independent. More generally, for the unrestricted thresholds four and five, keep any matching M of the actual cross-witness edges, and apply (8) to the quotient after removing the corresponding edges. Deleting the assigned endpoints of all other edges leaves a witness set inducing maximum degree at most one, sufficient for Agent 36's candidate. The original compression equality holds even without either extraction.

### Sharpness of the uniform witness threshold for compression

The four and five thresholds for (7) cannot be lowered in their respective classes, even at girth eight. This does not claim that the domination--packing inequality itself fails below those thresholds.

For the planar example take H the vertex-face radial graph of a triangular bipyramid (a plane triangulation with five vertices and six faces). Its face side A has six vertices each of degree three and its vertex side B has five. Subdivide every edge once, giving G of girth at least eight. Mark the A vertices and all subdivision vertices Y; set D=A. The witnesses of d are its incident subdivision vertices, independent and private, three per d. A is itself a packing, so gamma_X=|A|=6. But B covers Y, whence gamma_Y<=5. The same construction works for the radial graph of any plane simple triangulation with at least five vertices.

For the K5-minor-free example use the explicit counterexample preceding statement 2.2 in Chudnovsky et al.: take k>=4 copies of K_{3,5} with a three-edge matching removed, and identify corresponding degree-two vertices across copies. Its bipartition satisfies |A|=3k>|B|=2k+3, all A-degrees four, and it has no K5 minor (the cited construction). Subdivide every edge once. Subdivision preserves K5-minor exclusion and yields girth at least eight; mark A and all subdivision vertices Y. Again D=A, A is a packing, and gamma_X=3k while gamma_Y<=2k+3. This establishes the sharpness for witness compression, independent of Agent 36's domination theorem.

## 4. Scope and reproducibility

The checker [branching_phase_agent18.py](../sims/branching_phase_agent18.py) exercises exact phase budgets on branching forests, marked boundary returns, rank-two mixed lengths, and the witness-minor certificate and threshold examples. Replay seed 18116329: 92 planar phase models (40 rank-two), 26,625 phase assignments, 221 boundary edges, 9 branching marks, 2 return conflicts, 1 double-bad block, 31 set-aside flexible triples, 1 peel; 36 exact private-witness cover models, 12 orientation models, and both sharpness constructions; PASS. The nonplanar threshold construction uses the published K5-minor exclusion, not a local exhaustive minor test. The finite checks are not premises. These results isolate explicit additional pathways toward arbitrary-target girth-eight factor two: the boundary-penalty class still requires a block decomposition with sufficient slack; rank-two mixed singleton/edge/P4 components may exceed the surplus budget; private-witness compression requires enough private witnesses; using it for factor two additionally requires extracting a matching-induced witness set, for example by a favorable orientation. Neither the general arbitrary-target girth-eight conjecture nor the original unrestricted optimum of Cames van Batenburg (arXiv:2607.13424v1, Q4.1) is settled. No independent review or external priority assertion is made.
