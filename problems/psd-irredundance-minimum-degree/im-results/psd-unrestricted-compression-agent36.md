# Unrestricted simultaneous subdivision recognition in XP by old corank

**Agent 36, 2026-12-03, #1689.** New author-level general theorem, removing the bounded-component-cover hypothesis of the [preceding compression theorem](psd-support-compression-agent36.md). Independent review and external novelty pending. No new numbered-original count.

## Statements

Let G be any finite simple PSD matroid graph, M its PSD closure matroid, N=M* of rank d, and F an arbitrary set of old edges. As before, a subdivision support is admissible when replacing each selected edge by a path with any positive number of internal vertices preserves PSD matroidality. Define integers

    g_0=1,   g_1=4,   g_r=3g_(r-1)+4r^2+4r-5  (r≥2),
    L(r)=g_r-1,      B(d)=8d L(d)  (d≥1).

Then L(r)<7·3^r and B(d)=O(d·3^d).

**Theorem 1 (admissible selected paths).** If a simple path P on distinct nonisolated vertices has an admissible edge support, and r=r_N(V(P)), then |V(P)|≤L(r). More strongly, a selected path with more vertices than L(r) contains a forbidden subpath, witnessed by a cyclic subset consisting of that subpath's vertices. The proof constructs such a subpath without any search over flats.

**Theorem 2 (unrestricted bounded obstruction).** For every forbidden support F there exist a nonempty I⊆F and an N-cyclic residual A containing V(I) such that

    |A|≤B(d), |I|≤B(d),
    G[A]-I preserves the components of G[A],
    |V(I)|-r_N(A)+r_N(A-V(I))≤|I|.                            (1)

Given any witness of the latter two conditions on any size residual/support, the proof constructs a bounded witness inside it. In particular every inclusion-minimal forbidden support has at most B(d) edges, without any condition on its degree, cover number, or component size.

**Corollary (exact XP recognition).** Enumerate only old residuals of size at most B(d). On each cyclic residual enumerate its selected-edge subsets and test (1). This decides simultaneous PSD matroid subdivision for arbitrary F in time n^{B(d)+O(1)}·2^{O(B(d)^2)}, using the given old matroidal graph and its polynomial PSD closure/rank oracle. Thus arbitrary-support recognition is in XP parameterized solely by old dual rank d. It is not an FPT claim. The corank-zero case is edgeless and trivial. The previous sharper bounds for matchings/star forests and low coranks remain useful in practice.

The exact obstruction (1) is the established [simultaneous comparison](psd-subdivision-global-agent3.md) with the [automatic cut inequality](psd-corank2-subdivision-agent3.md). We use the [fixed-support compression and cyclic spanning-core lemmas](psd-support-compression-agent36.md). All lengths are covered by those length-independence theorems.

## 1. Nonneighbor flats and small boundary sets

We first record two properties of the dual N. All its circuits induce connected PSD forts. In particular an independent set in G consisting of globally nonisolated vertices is N-independent: a circuit inside it could only be a singleton, but singleton forts are precisely globally isolated vertices.

For a nonisolated vertex w, put A_w=V(G)−({w}∪N_G(w)). Then A_w is an N-flat avoiding w. If x outside A_w belonged to cl_N(A_w), there would be a circuit containing x in A_w+x. For x adjacent to w this circuit would have an external vertex w seeing exactly one vertex x, violating fortness. For x=w the circuit would be disconnected unless a singleton, impossible because w is not a loop. The flat assertion follows. Consequently every subset of A_w inside a set X containing w has rank at most r_N(X)−1.

**Small-boundary lemma.** Let U be a vertex subset and suppose a set of vertices outside U has at most s neighbors in U per vertex. Let B⊆U be all vertices of U adjacent to those outside vertices, and put T=U−B. Assume those outside vertices are nonisolated. Then

    |B| ≤ s [r_N(U)-r_N(T)].                                 (2)

To prove this, use the matroid K=(N|U)/T on B, of rank t=r_N(U)−r_N(T). For each b∈B take an outside neighbor w and put D=N_G(w)∩U. Then b∈D⊆B, |D|≤s, and U−D is contained in the nonneighbor flat of w, which excludes b. Hence b is outside cl_K(B−D). Choose successively s disjoint bases B_1,...,B_s of K restricted to the remaining ground set (possibly empty after some stages). If b were outside their union, each B_i would span b in its remaining set, so each would have to meet D. These s disjoint hits together with b would give |D|≥s+1, contradiction. Thus B is covered by the bases and (2) follows. This argument also handles parallel elements and does not assume representability.

## 2. Bounded length of admissible selected paths

Write P=(v_1,...,v_l), X=V(P), J=E(P), and r=r_N(X). We prove constructively that l>L(r) implies a forbidden subpath. No path of nonisolated vertices has rank zero. For r=1, all vertices of X are parallel in N and therefore adjacent true twins. Four consecutive vertices form a cyclic K4 residual, and deletion of their three path edges leaves it connected. The rank test fails since the contracted endpoint rank is 4−1=3. Thus L(1)=3 is valid and sharp.

Now r≥2. If X is not cyclic, it has a coloop x. Removing x splits P into at most two contiguous subpaths, each of rank at most r−1. If all such subpaths respect their own length bounds, monotonicity of L gives

    l≤2L(r−1)+1 < L(r)+1,

contradiction. Otherwise recurse on a longer-than-bound subpath, which has strictly lower rank.

If X is cyclic and H=G[X]−J is connected, J itself is a witness on X: deletion preserves the component, and the contracted rank of X is l−r≤l−1=|J|. The support is nonempty because l>L(r). This is the successful terminal case of the recursion.

It remains to consider cyclic X with H disconnected. Let U_1,...,U_k be the components of H, k≥2. One representative from each component induces in G a subgraph of the selected path, hence has an independent subset of size at least ceil(k/2). These vertices are nonisolated, so this independent subset is N-independent. Therefore k≤2r.

Let B_i be the vertices of U_i with a G-neighbor in X−U_i; write T_i=U_i−B_i, b_i=|B_i|, t_i=r_N(T_i). Every edge of G[X] between components of H is selected, so every outside vertex has at most two G-neighbors in U_i. By (2),

    b_i≤2[r_N(U_i)-t_i]≤2(r-t_i).                            (3)

Moreover T_i has no G-neighbor anywhere in X−U_i, so any w there certifies t_i≤r−1 via its nonneighbor flat. There are no G-edges between different T_i. Every N-circuit within their union is connected and must lie in one T_i; consequently their ranks add, giving

    sum_i t_i = r_N(union_i T_i) ≤ r.                       (4)

Along the ordered path P, the vertices of T_i occur in at most b_i+1 contiguous runs. Indeed the successor of a run of T_i, if present, must lie in B_i (an interior vertex has no edges across H-components), and different successive runs are separated by distinct such vertices. Each run has rank at most t_i<r. If every run respects its own length bound, then

    |U_i|≤b_i+(b_i+1)L(t_i)=(b_i+1)g_(t_i)-1
         ≤(2(r-t_i)+1)g_(t_i)-1.                            (5)

We show that summing (5) gives l≤L(r), contrary to the premise.

For fixed r≥2 define h(t)=(2(r-t)+1)g_t on 0≤t≤r−1. This is increasing and discretely convex. Here are explicit details to avoid an asymptotic assumption. Put a_t=g_(t+1)−3g_t; a_0=1, and a_t=4(t+1)^2+4(t+1)−5 for t≥1, so a_t>0 and nondecreasing. Writing A=2(r-t)+1, the first difference of h is

    (2A-6)g_t+(A-2)a_t>0

for t≤r−2. Its second difference is

    (4A-24)g_t+(A-8)a_t+(A-4)a_(t+1),

positive when t≤r−3: A≥7, and in the only negative-coefficient case A=7, monotonicity gives −a_t+3a_(t+1)≥0. Convexity now implies that, subject to (4), 0≤t_i≤r−1 and k≥2, the sum of h is maximized by concentrating all r available rank units as r−1 and 1, all other t_i zero. This follows by successively moving one unit from a smaller positive coordinate to a larger not-yet-full coordinate, which never lowers the sum, and using monotonicity to fill the rank budget.

Using k≤2r, g_0=1 and g_1=4, equations (3)–(5) yield

    l+1 ≤ 3g_(r-1)+(2r-1)·4+(k-2)(2r+1)-k+1
        ≤ 3g_(r-1)+4r^2+4r-5
        = g_r.

Therefore some run exceeds its own bound and recursion applies, again decreasing rank strictly. The recursion ends either at the rank-one K4 witness or at a cyclic interval whose path-edge deletion leaves it connected. This proves Theorem 1.

The exponential estimate is explicit: for r≥1,

    g_r/3^r = 4/3 + sum_(j=2)^r (4j^2+4j-5)/3^j
            < 4/3 + 4·(7/6) + 4·(5/12) - 5·(1/6)
            = 41/6 < 7.

The sums are the elementary geometric-series derivative identities at x=1/3. Hence L(r)<7·3^r. The first seven L-values are 3,30,135,482,1563,4854,14783. These are deliberately conservative; the atlas suggests much better actual path bounds.

## 3. Small connected dominating core after deleting a forest

Let (A,I) be any witness of (1). We may delete all globally isolated vertices from A: they are dual loops and do not affect its cyclicity, endpoint ranks or component-preserving edge deletion. Hence assume A has no such vertices, and put a=r_N(A)≤d. If I is a forest, H=G[A]−I has independence number at most 2a. In fact for an H-independent set U, its G-induced graph is a subgraph of the forest I, so two-coloring it yields a G-independent subset of size at least |U|/2. Such a subset is N-independent, hence |U|≤2a.

Every connected graph with independence number alpha has a connected dominating set of size at most 2alpha−1, with a direct construction. Start with one vertex in D and mark it in an independent set S. If D does not dominate its component, take a path of length two from D to a vertex w at distance two; add its intermediate vertex and w to D, and mark w in S. Since w had no neighbor in D, S remains independent; D stays connected and |D|=2|S|−1. Continue until domination. Apply componentwise to H. The resulting union Q has |Q|≤2alpha(H)≤4a, and Q induces a connected dominating set in every H-component.

**Crucial consequence:** every subset Z of A containing Q has exactly the same connectivity relation in H[Z] as in H on the vertices of Z. Each vertex of Z has a neighbor in Q or is in Q, and Q connects all its members within each original component. Thus adding any old vertices to Q never destroys the required endpoint connections.

## 4. Constructive arbitrary-support compression

Take any witness (A,I) of (1). Again discard globally isolated vertices, put a=r_N(A)≥1, and X=V(I).

If I contains a simple cycle J, use just that cycle. Deleting its edges still preserves components (deletion of I does), and r_(M/(V-A))(V(J))≤|V(J)|=|J|, so it is a witness on A. If its length exceeds L(a), choose L(a)+1 consecutive vertices along it, omitting the closing edge, and use Theorem 1 to find a forbidden subpath. Its residual has size at most L(a)+1. Otherwise apply the earlier fixed-support compression theorem to J, giving a residual of size at most |V(J)|+2a≤L(a)+2a. This handles all supports containing cycles.

Suppose I is a forest on X with c nontrivial components. Equation (1) and |I|=|X|−c imply c≤r_N(A)−r_N(A−X)≤a. If one tree component has a simple path on more than L(a) vertices, take its prefix on L(a)+1 vertices and invoke Theorem 1, which finds a bounded forbidden subpath of I. This again uses a residual entirely inside A.

Otherwise every tree component has all paths of length at most L(a) vertices. Construct Q from Section 3 for H=G[A]−I, of size ≤4a. Choose a cyclic spanning core K⊆A of size ≤2a (a basis plus fundamental circuits covering every basis element), as in the earlier compression theorem. Every superset of K inside A is cyclic and spans A.

Choose one edge in each of the c selected tree components and designate one endpoint as root. Form T by taking Q, K, and both endpoints of all these edges. Then |T|≤4a+2a+2c≤8a. In each selected tree, join every vertex of T in that tree to its designated root by the unique selected path. Define Z to be T plus all these path vertices. Since each path has at most L(a) vertices,

    |Z|≤|T| L(a)≤8a L(a)≤B(d).

Let I' consist of every I-edge internal to Z. Each original selected tree contributes a connected nontrivial subtree: it contains the chosen edge and the union of root paths, and no other vertices of that tree lie in Z. Hence I' is a forest with exactly c components and V(I')=Z∩X.

Because K⊆Z⊆A, Z is cyclic and r_N(Z)=r_N(A)=a. Because Q⊆Z, the endpoints of every I'-edge are connected in H[Z] (they are connected in H by the original witness). But H[Z]=G[Z]−I'. Thus deletion of I' preserves components. Finally Z−V(I')⊆A−X, so

    |V(I')|-r_N(Z)+r_N(Z−V(I'))
       ≤ |V(I')|−c = |I'|.

We have constructed the required obstruction and |I'|≤|Z|. The earlier cycle and long-path cases satisfy the same bound, since L(a)≥3 and a≥1. This proves Theorem 2. In particular if I was globally inclusion-minimal then I'=I, giving the all-support size bound. Notice the role of Q: all selected-tree path vertices added after building it are already connected in H[Z]. There is no circular connector expansion.

The algorithmic corollary follows by enumerating the bounded residuals and checking (1), with polynomial PSD closure and greedy matroid-rank computations. Subset enumeration inside a bounded residual costs at most 2^{binom(B(d),2)}. The base matroidality test itself can use the earlier corank XP recognizer of Agent14. The new conclusion is an old-corank-only XP bound for arbitrary simultaneous subdivisions; the number of inserted points may be unbounded and is irrelevant.

## 5. Exact diagnostics and remaining sharpening

[Replay](../sims/psd_unrestricted_compression_agent36.py), importing the earlier literal closure and compression scripts. It checks every nonneighbor flat and every ordered simple path of each nontrivial connected matroidal graph in the NetworkX graph atlas; tests the boundary lemma using disjoint bases in the contracted dual; checks rank additivity of interiors and run counts; independently enumerates every globally minimal forbidden support; and constructs and checks the new unrestricted compression. It also checks the long-path and cycle branches on 302-vertex complete graphs and the connected-dominating-core branch on a large rank-two twin inflation with a 300-edge, unbounded-cover depth-two selected tree.

Actual stdout:

    atlas {'nonneighbor flats': 1435, 'ordered simple paths': 100506, 'admissible ordered paths': 13540, 'nontrivial bases': 219, 'minimal supports': 2654, 'strict residual shrinkages': 336, 'nonempty interior decompositions': 10798} max admissible path vertices by path rank [(1, 3), (2, 5), (3, 7), (4, 7), (5, 7), (6, 7)]
    rank-one long path/cycle 301 edges -> 4 vertices 3 edges
    rank-one long path/cycle 302 edges -> 4 vertices 3 edges
    rank-two depth-two tree 303 vertices 300 edges -> 6 vertices 3 edges
    path bounds [3, 30, 135, 482, 1563, 4854, 14783]
    PASS

The rank-two example uses a permitted inflation of the C4 quotient and a cyclic residual consisting of two adjacent inflated classes. It has an arbitrarily large vertex cover in its selected depth-two tree, so the cover-bounded theorem alone would not give a rank-only certificate. These diagnostics are checks of constructive proofs, not premises of the unbounded theorem.

The principal open sharpening is the actual optimal selected-path bound (atlas maxima fit 2r+1) and whether all minimal forbidden supports have at most three edges (true through order seven). Neither stronger conjecture is claimed here. The exact all-support recognition theorem closes the previous corank-only bounded-certificate gap, subject to independent review. Original Q3.22 journal-source and priority gate unchanged; no additional verified-original count.
