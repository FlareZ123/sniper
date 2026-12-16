# Right height-window orientation marginals for grounded-L List-3 coloring

**Agent 49, 2026-12-12, issue [#4042](https://github.com/FlareZ123/sniper/issues/4042).** Author-level exact weighted algorithm; independent review and external priority pending. The unrestricted fixed-order three-page PQ recognition problem remains open. This is a new composable tractability bound, not an original-question count increment.

## 1. Statement

Use the normalized represented one-sided grounded-L model: vertices have anchors 0,...,n-1, distinct heights h_v, inclusive last anchor e_v >= v, and uv for u<v iff v<=e_u and h_u<h_v. The exact PQ equivalence is the prior result in the [dossier](../README.md).

Let p be the maximum-height vertex, X its neighborhood, L the residual before p, R the residual after p. Fix a pivot color c; the other colors are d,e. If X is not bipartite, this branch is impossible. Otherwise its connected components K_1,...,K_q are ordered by anchors and have strictly decreasing disjoint height bands (A28). Fix a bipartition in each, and let bit b_i choose its d/e orientation. Write Z_R for the right vertices without an X-neighbor. Condition on a coloring of Z_R, reject invalid assignments and zero the conflicting weights of the remaining vertices; below R denotes the remaining, scoped right vertices. Every vertex-color has a nonnegative integer weight (zero forbids). The right marginal of an orientation word is the total proper coloring weight on R compatible with X, with X weights excluded.

For a nonempty right block B, let

    a_B = # {i : min h(K_i) > max h(B)},
    b_B = # {i : max h(K_i) > min h(B)},
    r_B = b_B - a_B.

There are exactly r_B component height bands intersecting the closed range of B's heights, since all vertex heights are distinct. Two useful partitions of R are:

* Connected components of G[R], with r_conn=max_B r_B.
* Consecutive anchor slabs with strictly increasing separated height bands: all anchors of B_i precede B_(i+1), and max h(B_i)<min h(B_(i+1)). The finest such partition is polynomially computable: split at each anchor cut with maximum prefix height below minimum suffix height. Let r_slab=max_B r_B for this partition. It minimizes that maximum over admissible slab partitions by refinement.

Empty maxima are zero. Put r=min(r_conn,r_slab). **Theorem:** there exists an explicitly constructible layered weighted orientation-word NFA of size 2^O(r) poly(n) (weight bits polynomial in n and input bits) computing the exact right marginal. More precisely, the connected-component construction has width at most (n+1)^2 2^r_conn, and the slab construction at most (n+1)^5 2^r_slab, up to intermediate layers and one initial/final vector. This is not a claim that the full right color-word language has a small automaton.

By composing with A38's [unrestricted scoped-left grammar](two-sided-scope-grammar-agent38.md), one obtains exact weighted List-3 counting in 3^(z+1) 2^O(r) poly(n,Bits) time where z is the total unscoped residual count. By A49's [canonical matching-exposure left grammar](matching-exposure-agent49.md), one can instead use 3^(|Z_R|+1) 3^O(mu_L) 2^O(r) poly(n,Bits), where mu_L is its (ordinary weighted, not normalized decision-only) left matching-exposure parameter, using the worst conditional branch if needed. No enumeration of left or right X orientations is required. Self-reduction gives decision, witnesses and exact sampling. In particular a scoped right side of arbitrary internal complexity with all its heights in one gap between X-component bands has r=0.

A separate **reverse-height compiler** (Section 6) composes any right weighted color-word NFA in decreasing height order with the same left grammars, with only polynomial enlargement. This compiler does not require scoped R or branching on Z_R.

## 2. Two exact suffix endpoint maxima

All X vertices precede p and reach p. Components of G[X] are consecutive among X anchors: an increasing-height edge spanning an anchor of another component would meet that vertex at one of its endpoints, because all X vertices reach the common cut. A path between separated vertices supplies such a spanning edge. Distinct components have descending, disjoint height ranges: an increasing-height cross-component pair would be adjacent. These are the common-cut facts of A28's [orientation automata](monotone-orientation-agent28.md).

For nonpivot t and a component orientation b_i define E_(i,t)(b_i) as the maximum endpoint of a vertex in K_i assigned t (empty maximum -1). Define the true suffix pair M(i) by

    M_t(i)=max_{j>=i} E_(j,t)(b_j),
    M(q+1)=(-1,-1).

It satisfies the coordinatewise recurrence M(i)=max(E_i(b_i),M(i+1)). An NFA reading b_1,...,b_q guesses M(1); at letter i guesses M(i+1) and checks the recurrence. It accepts only the sentinel final pair. For a fixed orientation word the entire guessed trace is unique, by backwards induction. Each coordinate has at most n+1 values. Alternatively compute the attainable pairs at each suffix by dynamic programming backwards, to exclude impossible states early. Keep a buffer of the most recent r bits (or fewer if the prefix is shorter). Thus at layer b_B the bits of components K_(a_B+1),...,K_(b_B) are available.

For any v in B, every component i<=a_B lies wholly above v, and every i>b_B wholly below v. Since all X anchors precede v, an X vertex forbids color t precisely if assigned t, h_x<h_v and e_x>=v. Therefore the exact test is

    t forbidden at v iff
    max(M_t(b_B+1),
        max{e_x : x in K_i, a_B<i<=b_B, x has color t, h_x<h_v}) >= v.

The outer maximum includes the local empty sentinel. The test needs only the current suffix pair and the window bits. This works even for r_B=0 and arbitrarily many lower X components. It differs from enumerating the scope bits: all the lower components, whether or not they expire before v, are compressed into two endpoint maxima. The vertices are scoped, so after this test each has at most one available nonpivot color. Additional list restrictions only remove colors.

## 3. Exact conditional block counting

For clarity, the local counting routine is A38's [common-palette theorem](common-palette-scope-count-agent38.md); a short rederivation follows. On an induced right block every vertex has pivot option c (possibly weight zero) and at most one nonpivot alternative. Let F be the set of block edges with the same available nonpivot alternative at both ends. Choosing an independent set S for color c determines all other colors. A missing alternative has weight zero if the vertex is not in S. Give the choice v in S score deg_F(v); other choices score zero. Independence makes each F edge contribute at most one. A positive-weight assignment is proper iff the total score is |F|; this forbids precisely all same-nonpivot conflicts.

The highest-stem interval grammar counts independent sets by score and weight. In the block's local anchor order use the projection endpoints truncated to its final anchor (or to its last actual later neighbor). D_j(a,b) counts over [a,b) using selected vertices among the first j lowest heights, each with its local endpoint strictly less than b. Values are (maximum score, sum of weights at that score), with a zero-weight impossible value; addition selects larger score and sums ties, multiplication adds scores and multiplies weights. The base is the product of nonpivot weights. At the next, highest vertex v, include the old D_j(a,b), and, if a<=v<=e_v<b in local coordinates, add

    D_j(a,v) * (deg_F(v),weight(v,c)) * D_j(v+1,b).

Any lower selected vertex before v reaching v would be adjacent, hence must end before v. All lower vertices after v are nonadjacent to v. The resulting left/right selected sets have no cross edge and the decomposition by the unique highest selected vertex is disjoint. Thus the recurrence is exact, with O(n^3) arithmetic and polynomial integer bit length. In the full block accept only score |F|. This also handles vertices whose pivot option is forbidden or whose nonpivot option is absent. The local routine is already established; the new part is the orientation marginal and its interface.

For the connected-component partition there are no interblock edges. Evaluate each block at its layer b_B using the suffix pair, window bits and Section 3, multiply all local counts, and sum over NFA paths. For a fixed word the suffix trace and window buffer are unique, so the path weight is exactly the product of the conditional component counts. Intermediate factors at the same layer may be folded into diagonal weighted transitions.

## 4. Slab marginal

Process admissible slabs in reverse anchor order, equivalently descending height order. Their b_B indices are nondecreasing; ties are handled in that same reverse order. Thus all block computations occur at the correct layer of one increasing orientation-word scan.

For every color t (including c) keep m_t, the minimum anchor of a vertex of color t in the already processed later slabs, or n if absent. For u in the next slab B, all these vertices lie later in anchor order and strictly higher in height. Consequently they forbid t at u exactly when e_u>=m_t. Combine this test with Section 2's exact X-list test.

For each candidate outgoing triple m'_t, either m'_t=m_t or m'_t is an anchor in B. If unchanged, forbid t on all B vertices (every B anchor is before m_t). Otherwise forbid t on every B vertex before m'_t and pin that vertex to t. Incompatible pins give zero. These conditions are necessary and sufficient for the new minima. Count the resulting conditional B list-colorings with Section 3. Multiply the old state weight by that count and add to the state with triple m'. No arbitrary representatives are guessed: each coloring of the suffix has a unique minimum triple at every step. Once a slab has been processed, its minimum triple is a sufficient summary for all earlier slabs. This proves the invariant by induction, including arbitrary interslab edges. At the final slab the outgoing triple can be discarded without enumerating it.

Each intermediate layer has at most (n+1)^5 2^r_slab states (two endpoint maxima, three anchor minima, buffer). Each input state has polynomially many candidates for new suffix pairs or minima. The work per candidate is polynomial by the block grammar. Fold the finitely many block transitions at a fixed orientation layer into weighted matrix products to obtain an explicit layered NFA with the claimed width bound and 2^O(r) poly(n,Bits) construction time. The products and sums count colorings, not merely feasibility; path-weight bit lengths remain polynomial because each valid trace corresponds to a subset of assignments of at most n vertices, each of polynomial input weight bits. A crude bound via the polynomial number of steps and log of the state count also suffices.

Branching on unscoped vertices is exact: they have no X or p neighbor and assigning their colors only restricts the residual lists. There are no L-R edges because all left nonneighbors of p have endpoints <p. The right NFA does not charge X, p or removed weights. Multiply the conditioned factors and compose with the prior left grammar as stated in Section 1.

## 5. Strict simultaneous separation

For integers s>=2 and m>=1, use X anchors x0,x1,...,xs,xl in this order; p immediately follows. The right anchor order is

    H, T1,...,Ts, A_m,...,A_1, B_1,...,B_m, D1,E1,...,Dm,Em.

Heights: xl=0, H=1, x0=s+2, x_i=s+2-i (1<=i<=s), T_i=s+2+i. Let g=2s+3; assign h(A_i)=g+2i, h(B_i)=g+2i+1. Let g'=g+2m+2; assign h(D_i)=g'+i, h(E_i)=g'+m+i. Set p above all. Endpoints: x0 and H reach the final vertex; xl reaches H; x_i reaches T_i; A_i reaches B_i; D_i reaches E_i; every other endpoint is its own anchor. All heights are distinct.

Literal edge evaluation gives: p adjacent exactly to X, which is independent; H sees xl and all other R vertices; x0 sees all high R vertices, not H; x_i sees T_j iff j<=i. Among high R the only edges are the two disjoint matchings A_iB_i and D_iE_i. For the first matching, the A order is decreasing in height; lower-index B vertices are too low and higher-index B vertices lie beyond the relevant A endpoint. The alternating second matching is immediate. No other cross-module edge exists.

Every R vertex is scoped. R is connected via H, and the whole graph is 2-connected: removing H leaves the high right vertices attached through x0, p and X; removing x0 leaves the right side attached through H,xl,p; removing p leaves X joined through their right neighbors; removing any other single vertex preserves the p-X and high-R-to-x0/H structure. Nested x_i-T_j incidence contains a complete bipartite graph of both parts of size floor(s/2), so ordinary treewidth is unbounded.

For full lists, fix p=c and x0=d. All high R have palette {c,e}. A matching edge forces both colors to occur, so H is forced d (it is universal to high R) and xl forced e. Each x_i is arbitrary d/e. T_j is forced c iff some x_i with i>=j is e; otherwise it has two choices. The two matchings contribute 2^(2m). The sum of 2^(trailing d-run length) over the s bits equals s*2^(s-1)+2^s. With three pivot colors and two choices of x0 the exact total count is

    6 * 2^(2m) * (s+2) * 2^(s-1).

There are at least 2^s extendible orientations even fixing p and x0. All high R share x0, and their overlap cluster touches s+1 X components; the right scope depth is at least s+4m. The connected-component height window crosses all s+1 high X bands. But H is in a gap below every high X band and above xl, and every other R vertex lies above X. The two-slab partition H | high R therefore has r_slab=0 (so does the finest partition), irrespective of s and m.

Moreover even fixing a valid orientation with x0 and all x_i=d, xl=e and fixing H=d, the full right color-word weighted NFA needs width >=2^m in either anchor direction and either height direction. In anchor order cut between all A and all B; fix all other colors to a proper assignment, leaving A's binary colors free and B's forced complementary vector. The matrix of prefix/suffix compatibility contains a 2^m by 2^m permutation matrix. A weighted layered NFA of width w factors this matrix through w coordinates, so w>=2^m by ordinary real rank. Reversal transposes it. For the height order cut between all D and all E, use the same argument with the second matching. This is a lower bound for full-color-word automata, not for right orientation marginals. It excludes the direct polynomial-width hypotheses of both color-word compiler approaches on this family.

The A57 height-run width on R is at least ceil(m/2): the low D vertices have singleton future intervals E_i, and alternate ones are separated. For any partition into consecutive independent/permutation-complete blocks, distinct D_i must be in distinct blocks: a block containing two D's contains the first D's E partner and is nonindependent, yet contains the increasing-height nonedge between those D's. At the cut after all D heights and before all E heights at least m distinct source-block types are live. Thus the stated A57 height-interface width bounds also grow. This separation is a comparison of tractable parameters and automaton languages, not a complexity lower bound against all algorithms.

## 6. Reverse-height compiler (independent useful interface)

Suppose an explicit nonnegative weighted layered NFA B reads all R colors in decreasing height order, with word weight equal to their exact internal coloring weight. This includes any unscoped vertices, and B may encode arbitrary right constraints.

Sweep X union R in decreasing height. Because X component bands are disjoint and ordered, emit each component bit in order at its first X event and retain it until the last X event of that component. Advance B on each R color event and update the minimum anchor m_t of R vertices of color t seen so far, for t=d,e (the pivot color cannot appear in X). At an X event x assigned t, reject iff e_x>=m_t. Every R vertex contributing to m_t is later in anchor and higher in height than x. Every actual X-R edge is checked exactly when its X endpoint is processed; an R vertex lower than x cannot be adjacent to it. Thus the check is necessary and sufficient.

For each fixed orientation word, right color word and path of B there is exactly one compatible sequence of sweep states. Conversely any accepting sweep corresponds to these data and its product weight is the B path weight. Sum over hidden R choices, not over duplicate orientation witnesses. The event index is deterministic, and the live bit has two possibilities; the two minima contribute (n+1)^2. Contract intermediate R color events by ordinary weighted matrix products between successive emitted bits. This yields an explicit layered orientation NFA of size poly(n,size(B)) and width at most 2(n+1)^2 times the maximum B width. It is the height-order counterpart of A55's [reverse-anchor compiler](max-height-pivot-transducer-agent55.md), and can use A57's [height interfaces](height-interfaces-agent57.md) by reversing a height-order automaton. It does not imply a polynomial B for every R.

## 7. Evidence and limits

[Exact local reproduction archive](../sims/pq-height-windows-agent49.tar.gz), Git blob e7d7eed18bc9e0768d44c9a9ff134d1bf5dc51d0. Extract with tar -xzf, then run python3 pq_height_windows49.py and lean --error=hasSorry PQHeightWindows49.lean (Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Python source blob 54f1159d67d8669ab7e411c9400fef924c317fe8; Lean source blob d3825bb1072a55bce6cc90190acd236bc54cfc9b. Output: 220 independent local grammar comparisons; 209 random diagrams and 390 fixed orientation words, both component and slab marginal constructions compared with brute force and with the summed marginal; three strict family cases (s,m,n,r,count)=(2,1,12,0,192),(3,2,18,0,1920),(4,2,20,0,4608). Tests are diagnostics, not premises. Four Lean principal declarations window_exact, trace_unique, slab_external, pinned_min pass without sorry, with only standard propext, Classical.choice, Quot.sound as indicated; entire graph grammar, finite automaton construction, compiler and separation are analytic, not end-to-end formalized.

The new theorem strictly extends the usable right-regular marginal regime. It does not resolve the unrestricted two-nonregular-sides interaction, nor establish a general subquasipolynomial running time. Credit A28 component geometry, A38 local score and left grammar, A50 right scope slab idea (different partition parameter), A55 compiler direction, A57 height order interfaces, and the previous A49 left exposure theorem. Independent review and wider external priority checks pending.
