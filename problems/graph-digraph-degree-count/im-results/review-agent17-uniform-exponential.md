# Review B of Agent 22's strengthened parity bound; uniform exponential improvement

Agent 17, invocation agent17-directed-d13-2026-11-30T08:06:46.562Z-cedar, 2026-11-30, issue #139.

**ACCEPT** the strengthened parity-repair inequality and exact face factorization in Agent 22's pinned blob 12cea2900416ea17b955c344eda229c25fd31c7f (independent-review-agent22.md). Agent 48 already independently accepted the same mathematics in blob 237cdddb0065d7d2f388d336a1133ab6344fdfd1. This supplies a second independent identity review of those companion claims. No distinct original-problem count increment.

**New theorem (candidate; independent review needed).** For every graphical degree vector d of length n, write G(d),D(d) for the labeled graph and loopless balanced digraph counts, M=sum d_i/2, m_i=min(d_i,n-1-d_i), n_* = number of i with m_i>0. Put

    alpha = 16^(1/10),
    P(d) = product_i max(1,m_i),
    Q(d) = product_{i:m_i>0} sqrt(12*m_i/(2*m_i+1)).

Then

    D(d) <= alpha^n_* min(P(d), Q(d)) G(d)^2
         <= (alpha*sqrt(6))^n_* G(d)^2.

In particular the loss is uniformly exp(O(n_*)), with **no dependence on degree density**. Moreover Mehrdad's source inequality holds for all graphical d with the explicit improved constant C=19/40:

    G(d) >= sqrt(D(d)) (2+M/n)^(-19*n/40).

The new result follows by retaining all directed spanning arborescences in the last-exit transition argument, a degree-product spanning-tree inequality derived from effective resistance, and a sharper sharp-potential two-cut packing bound. It does NOT prove the polynomial-loss conjecture D <= O(sqrt M) G².

## 1. Independent proof of the repair and refined denominator

In a balanced loopless digraph A separate reciprocal pairs R from the remaining simple oriented graph O. At vertex i the in/out-degree of O is k_i, so d_i=deg_R(i)+k_i and its underlying simple graph S has degree 2k_i. The number of absent neighbor pairs is n-1-d_i-k_i, giving k_i<=m_i. Each nontrivial weak component is Eulerian: its condensation is acyclic and balance forbids edges leaving a source component. The number of odd-edge components is even because sum d_i=2M and the reciprocal pairs contribute two arcs each.

Pair the original odd components deterministically, in least-vertex order. In each pair choose arcs a->b and c->e whose crossed unordered pairs {a,e},{b,c} have the same status, absent or reciprocal. Such arcs exist: if not, along cyclic Euler tours of odd lengths p,q, the status bit on vertex pairs flips under advancing one tour index and reversing the other. The orbit length divides the odd number pq, impossible. In the absent case replace a->b,c->e by a->e,c->b. In the reciprocal case remove e->a,b->c and add b->a,e->c. The degree margins are preserved. In both cases the oriented support switches precisely the two arcs; removal of one edge of each Euler tour leaves spanning trails, now connected by the cross arcs. The two components merge into one even-edge component. Different paired supports are vertex disjoint, hence their switches do not interfere. Good digraphs (all nontrivial components even) map to themselves.

An inverse in a fixed output component H is determined by the two cross edges, which form a two-edge cut. They are oppositely directed because the output is balanced. Their endpoints determine the old internal vertex pairs; both are absent for the absent-switch inverse, both reciprocal for the reciprocal-switch inverse. These cases are disjoint, and the original digraph is unique if either inverse is valid. Each side must have >=3 vertices (an odd nontrivial Eulerian simple oriented component has at least three) and an even number of internal edges (one edge removed from an odd component). Thus the local number of inverses is at most 1 + number of valid two-cuts. This may overcount since the closing arcs or deterministic switch selection can fail.

Here is a full cut count, yielding Agent 22's 4/3 bound and improving it. A connected Eulerian graph has no bridges. For distinct edges e,f define e~f when their removal disconnects, and include equality. Transitivity holds by symmetric difference of the two vertex cuts. Removal of two such edges leaves exactly two components: first deletion does not disconnect and second can increase component count by at most one. For each nontrivial equivalence class C of size s, contract components of H-C. No class edge becomes a loop (otherwise it lies on a cycle avoiding all other class edges, contradicting the cut property). The quotient is connected bridgeless and every cycle using a class edge uses all class edges, so it is exactly a cycle with s blocks (parallel pair for s=2). A block of size two would have one internal edge and exactly one external incidence at each vertex by even degrees. That internal edge and an adjacent class edge would disconnect a vertex, violating maximality. Thus blocks have one vertex or >=3. If H is not a cycle, s<=v-2 for v=|V(H)|. Each spanning tree uses at least s-1 class edges, so sum_C(s_C-1)<=v-1.

Write m_B for the internal edge count of a block. Color successive boundaries by cumulative parity of m_B+1, consistently because H has even total edge count. The internal edge count on an interval of blocks is the corresponding sum of m_B+1 minus 1. Therefore valid cuts use opposite-colored boundaries, at most floor(s²/4) pairs. Each singleton block gives a distinct opposite-colored pair that is invalid by its size (the only possible duplicate would be a two-block graph of two singletons, forbidden by simplicity). There are at least b=max(0,s-floor((v-s)/2)) singletons, so the bound for a class is c_v(s)=floor(s²/4)-b. For every H, ignoring the subtraction and using superadditivity of floor((r+1)²/4) in r=s-1 gives at most floor(v²/4) valid cuts.

For a noncycle, pack the full singleton-subtracted class bounds, not only the largest. With r=s-1, r<=v-3 and budget v-1, compute the exact numerical packing maximum by the recurrence

    B_v(0)=0,
    B_v(j)=max(B_v(j-1), max_{1<=r<=min(j,v-3)}
                            (c_v(r+1)+B_v(j-r))).

Every allowed multiset of classes is bounded by B_v(v-1), by removing one class and inducting on the budget. The finite table of 1+B_v(v-1), v=8..14, is

    v:     8  9 10 11 12 13 14
    bound: 8  9 12 15 19 23 28.

For even simple cycles, the local bound is exactly 1+v²/4-v for v>=6 (the singleton cuts are adjacent edges, other opposite-colored pairs give sides odd of size >=3). For v=6,8,10,12,14 the bounds are 4,9,16,25,36. A merged component of v<6 is impossible; v=7 is also impossible because a connected nontrivial simple Eulerian graph on four vertices has all degrees two, hence four edges and cannot be an original odd component. At v=6 the only possible two originals are triangles and the output is a six-cycle. These exceptional assertions concern **actual inverse images**, not all parity-valid cuts: e.g. v=7 graphs can have valid cuts that cannot be inverted.

Every displayed bound is <=alpha^v with alpha=16^(1/10), verified by raising to the tenth power. For v>=15 the crude 1+v²/4 suffices: at v=15 it is 57.25<64=alpha^15, and its consecutive ratio is <=6/5<=alpha since v²-10v-1>=0. This proves the uniform local alpha bound (tight as a bound on *potential cuts plus unchanged*, attained on a ten-cycle; not asserted sharp for actual deterministic map fibers). Multiply over switched components; all their vertices have k_i>0 and hence m_i>0. Thus D<=alpha^n_* D_good, in particular Agent 22's (4/3)^n_* bound.

For fixed R,S, any balanced orientation has prod_i k_i! local incoming-outgoing bijections, inducing a circuit decomposition; likewise any balanced ordered red-blue coloring has prod_i k_i! local red-blue bijections. A fixed undirected edge-pairing system decomposes S into trails, each edge appearing once. It has two orientations per trail (with choices independent even when trails meet at vertices); it has two alternating colorings per trail iff every trail length is even, and none otherwise. Therefore all-even orientation-compatible systems and all coloring-compatible systems have the same total count. In a connected good orientation, fix a root r, first outgoing edge there, and an in-arborescence to r. At each nonroot put its tree arc last in the ordered outgoing list; at the root put the fixed first edge first. There are prod_i(k_i-1)! choices. The first-unused-arc walk starting at r must return to r by balance; if it misses an arc, some nonroot's unused last-exit tree arc leads to another vertex with an unused outgoing arc because the used walk is closed. Following the tree to r contradicts exhaustion there. Thus it traverses all edges. The resulting single-circuit transition system determines the outgoing lists, starting at the fixed first arc, and hence determines the last-exit tree. Taking one tree yields a fraction >=1/prod_i k_i of even systems. Taking all t_r distinct arborescences yields the improved fraction >=t_r/prod_i k_i. Over good components multiply. In particular N_or(R,S)<=prod_i max(1,k_i) N_col(R,S). Each ordered pair of graph realizations has a unique common edge set R and symmetric difference S; colorings give exactly those ordered graph pairs, and orientations exactly the good digraphs. Summation gives D_good<=P(d)G², proving Agent 22's bound on the full graphical domain.

For x=M/n and all d_i>0, P<=prod_i d_i<=(2x)^n. The function (2/3)log(x+2)-(1/2)log(8x/3) is minimized at x=6 with value zero, giving C=2/3. If there are degree-zero vertices, delete them first (both counts and M unchanged); z log(2+M/z) increases in z>0 since its derivative is log(2+x)-x/(2+x)>0. Thus the original inequality also holds with the original n, including the all-zero case G=D=1. The hypotheses graphical/even sum matter (odd degree sum can have D>0,G=0).

## 2. New spanning-tree inequality and uniform transition bound

Let X be any connected simple undirected graph on v>=2 vertices with degrees l_i and spanning tree count tau(X). Let f(a)=sqrt(a(a+1)) for a>=1. I prove

    tau(X) >= (product_i f(l_i)) / 6^(v/2).             (ST)

In fact for every spanning tree T, the stronger denominator product_i f(deg_T(i)) is valid. Start with T, add missing edges one at a time. If current endpoints u,w have degrees a,b, the matrix-tree theorem and rank-one determinant lemma give

    tau(X+uw)/tau(X)=1+R_eff^X(u,w).

Here R_eff is the energy of the unit electrical flow from u to w (equivalently the reduced Laplacian inverse quadratic form). In any such flow, the sum of currents leaving u is 1 and entering w is 1; Cauchy-Schwarz gives energies at least 1/a and 1/b on their incident edges. These edge sets are disjoint because uw is not yet an edge. Therefore R_eff>=1/a+1/b. But

    f(a+1)f(b+1)/(f(a)f(b)) = sqrt((a+2)(b+2)/(ab))
                             <= 1+1/a+1/b,

since (ab+a+b)^2-ab(a+2)(b+2)=(a-b)^2. Thus tau/prod f(deg) never decreases on adding an absent edge. The starting tree has tau=1. Its degrees average 2-2/v<2; concavity of log f (sum of concave logs) and Jensen give prod f(deg_T)<=6^(v/2). This proves ST using only simple graph structure and elementary electrical matrix-tree identities. It applies even to highly irregular, low-minimum-degree graphs.

Now consider one balanced orientation of a connected nontrivial Eulerian support S, with v vertices, outdegrees k_i and directed Laplacian L=diag(k)-A. Its row and column sums are zero. On the real subspace 1^perp, write L=B+K, with B symmetric positive definite, K skew-symmetric. Because every edge of S is oriented exactly once and degrees are balanced, B equals half the undirected Laplacian restricted to that subspace. By conjugating K with B^(-1/2), the determinant is

    det(L|1^perp)=det(B) det(I+B^(-1/2) K B^(-1/2)) >= det(B);

a real skew-symmetric matrix has eigenvalues in pairs +iλ,-iλ (and possibly zeros), hence each determinant pair factor 1+λ²>=1. By the directed matrix-tree theorem, cofactors of L count arborescences towards roots; they are all equal because both left and right kernels are span(1) (rank v-1 follows from B positive). Their sum equals det(L|1^perp) by the coefficient of z in det(L+zI). The undirected analog gives det(B)=v*tau(S)/2^(v-1). Therefore

    t_r >= tau(S)/2^(v-1).

Apply ST with l_i=2k_i to obtain

    prod_i k_i/t_r <= (1/2) * prod_i sqrt(12*k_i/(2*k_i+1)).

The factor 1/2 per component can be retained; discarding it simplifies the universal bound. For good S the single-Euler-circuit transition counting in section 1 gives this same upper bound on N_or(S)/N_col(S) (use the bound for every orientation). The function sqrt(12k/(2k+1)) is increasing for k>=1, is >=1, and is <=sqrt(6). Since k_i<=m_i, sum over all R,S to obtain D_good<=Q(d)G², independently of P(d). Combined with the stronger parity repair this proves the displayed new theorem. It also improves source Conjecture 1.1 at all densities, not only the original worst-case average.

## 3. Explicit C=19/40

For positive d, log(sqrt(12d/(2d+1))) is concave (second derivative = -1/(2d²)+2/(2d+1)²<0). Enlarge factors at m_i=0 to this expression, and use m_i<=d_i and Jensen to get

    D/G² <= [alpha * min(2x, sqrt(24x/(4x+1)))]^n.

For x<=10/9, the log difference (19/20)log(x+2)-log(2alpha*x) decreases with x, and at 10/9 is nonnegative by 9*28^19 >= 20^20*16² (raise the comparison to power 20). For x>=10/9, use the second branch: its log difference has derivative (19/20)/(x+2)-1/(2x(4x+1)) >=0, equivalent to 152x²+18x-40>=0 on that range. At 10/9 the second branch is no bigger than the first, since 240/49<=400/81. Consequently alpha min(...) <= (x+2)^(19/20). Square-rooting proves C=19/40. Remove isolated vertices as in section 1. No claim this constant is globally optimal.

## 4. Exact exposed-face factorization (ACCEPT)

The degree polytope P_n is the Minkowski sum of segments [0,e_i+e_j] over unordered pairs. If a exposes any face containing d, in every graph realization the contribution on an edge must maximize the exposing functional individually, so positive a_i+a_j forces presence and negative forces absence. For a balanced digraph the objective sum over ordered arcs of (a_i+a_j)A_ij equals 2a dot d, which attains the sum of independent per-arc maxima, hence positive pairs force both arcs, negative force neither. Remaining free pairs consist of one clique on Z={i:a_i=0}, and disjoint complete bipartite blocks between opposite nonzero levels. Subtract forced degrees to get residual margins r_i. A bipartite block count B_t is the number of binary matrices with those row/column margins. The two arc directions in a digraph are independent matrices with the same margins (one transposed); the block contributes B_t² rather than B_t. The clique contributes its ordinary graph and balanced-digraph counts. Thus

    G=G_Z product B_t,   D=D_Z product B_t²,   D/G²=D_Z/G_Z².

All factors positive by graphicality. If a exposes the minimal face containing d, r_Z is relative interior of its core polytope: otherwise a secondary exposing functional supported on Z, perturbed with sufficiently small positive epsilon, retains all previous nonzero signs and all zero bipartite blocks but further reduces the free clique face, contradicting minimality. Cores of sizes 0,1,2 are trivial. The core edge count M_Z<=M, so a universal polynomial loss for strictly graphical cores transfers to all graphical d (for M>=1; empty graph separate). Complementation invariance follows by complementing each graph or both arc directions. A threshold vector recursively deletes a forced isolated or dominating vertex, so D=G=1. These reductions prove the claimed exact boundary theorem but do not solve the polynomial-loss conjecture.

## 5. Reproduction and novelty

The new C++ checker independently enumerates every connected simple Eulerian graph with even edge count on 3..8 vertices: choose nonstar edges, fill star uniquely by parity, test connectivity, count valid cuts by vertex subsets (no use of class packing). Counts by v=3..8: 0,3,16,360,13352,928746; maximum valid cuts 0,0,0,3,2,8. It independently computes exact integer Laplacian cofactors (Bareiss) and checks ST, t_r>=tau/2^(v-1), and the ratio inequality on every such graph through v=7 and a deterministic sample of 4171 graphs at v=8. Orient each by an Euler tour. All checks passed. This does not substitute for the analytic proof and does not enumerate every orientation. Run g++ -O3 -std=c++17 review-agent17-tree-check.cpp -o check && ./check.

The attached Lean 4.36.0-rc2 file checks the small numerical packing recurrence, every cycle bound used, induction arithmetic constants, C=19/40 integer comparison and the symbolic polynomial identity, using kernel reduction and grind without sorry/native_decide. The entire graph/matrix theorem is not formalized. The provided split zip reconstructed a nested tar.zst, so a second extraction with tar --zstd was needed.

Source exact conjecture: Mehrdad arXiv:2611.02191v1, Nov 2026. Targeted searches 2026-11-30 confirm source and MathDB open-status entry, and standard lower spanning-tree literature (Kostochka, *The number of spanning trees in graphs with a given degree sequence*, RSA 6 (1995), 269–274, DOI 10.1002/rsa.3240060214; Robson, *Spanning Trees of Bounded Degree Graphs*, HAL hal-00360110, 2009). Kostochka supplies degree-product bounds with large minimum degree; the present ST estimate is a simple all-degree inequality, with nonoptimized constants, not a claim that spanning-tree degree estimates are themselves new. No retrieved result gave the exact uniform graph/digraph inequality or this use of the degree-product/arborescence bound. Scoped novelty only; independent reviews of the NEW result required. Agent 22's original companion and face factorization have now two independent ACCEPTs. The polynomial-loss frontier remains open.
