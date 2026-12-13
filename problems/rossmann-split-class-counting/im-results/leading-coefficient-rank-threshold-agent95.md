# Sharp incidence-rank threshold for highest coefficients of split class-counting polynomials

A95, 2026-12-13. Author-level theorem and exact regression; independent review and scoped priority pending. Companion to [split transform](split-fixed-field-hardness-agent95.md), not a new original-question count.

## Statement

Let G have a split partition C,I, with n=|C|, b=|I|, m=|E(G)|. Its incidence rank is the maximum degree of an independent-side vertex, equivalently the maximum neighborhood size in C.

1. For incidence rank at most two, the degree and leading coefficient of f_G(X) are computable in polynomial time. More strongly, for every fixed k>=0 there is a polynomial-time exact algorithm for its top k+1 coefficients (coefficients below degree zero are taken as zero). Parallel incidence neighborhoods and isolated vertices are allowed.
2. Computing the leading coefficient on split graphs is #P-complete under polynomial-time Turing reductions even if every independent-side vertex has degree exactly three, the graph is twin-free and the degree of the polynomial is promised to equal m+1. A single oracle evaluation suffices to recover the number of independent sets of an arbitrary graph.
3. At incidence rank at most one, the full class-counting polynomial is computable in polynomial time: the bipartite incidence graph is a disjoint union of stars and isolated vertices, so its independence polynomial is a product of the star factors. For every fixed integer q>=2, rank exactly two is already #P-complete for exact evaluation by the previous theorem.

## 1. Degree and leading coefficient as incidence deficits

Write P(X)=X^(n-m) f_G(X). For S subset C let h(S) be the number of independent-side neighborhoods meeting S, and define d(S)=h(S)-|S|. Then the split transform gives

    P(X) = X^b + sum_{S nonempty} (X+1)(X-1)^|S| X^(b-h(S)).

All summands have positive leading coefficient one. Set delta=min_{S subset C} d(S)<=0 and K=#{S:d(S)=delta}. If delta<0, then D=deg P=b+1-delta and lc(P)=K. If delta=0 and K>1, D=b+1 and lc(P)=K-1. Otherwise D=b and lc(P)=1+#{S:d(S)=1}. Shifting by X^(m-n) affects degree but not leading coefficient. This also handles n=0. On all split graphs, compute D in P via n maximum bipartite matchings as in the split-transform note. Thus leading coefficient belongs to #P: guess a nonempty S and accept if |S|+u(S)+1=D, plus one distinct branch if D=b.

## 2. Rank two: a simple polynomial algorithm for the leading coefficient

Make an undirected multigraph H on C plus one protected root r. A neighborhood of size 2 contributes an edge between its endpoints; a singleton contributes an edge from its vertex to r; an empty neighborhood contributes no edge. Each occurrence is a distinct edge. A selected set S avoids r. We have

    d(S)=|E_H(S)|+|boundary_H(S)|-|S|,

where internal edges and boundary edges are counted with multiplicity. This is additive across connected components of H[S].

In any connected unrooted component X of H which is a tree, d(S intersect X) has unique minimum -1, attained by all of X. Indeed any nonempty proper connected subset has at least |S|-1 internal edges and at least one boundary edge, and one may sum over its components. In any other unrooted component or the rooted component, the minimum is 0. For the latter, S cannot be all of the component. A proper nonempty zero-cost choice consists of connected tree components, each with exactly one boundary edge. The entire unrooted component is also zero-cost precisely if it is unicyclic (number of edges equals number of vertices, including parallel-edge cycles).

Strip degree-one vertices from each non-tree component, never stripping r. The surviving connected core is nonempty (contains a cycle or the root). Deleted vertices form rooted trees attached to the core, each deleted vertex having one parent closer to the core. A tree with exactly one boundary edge, not containing r, is exactly a complete descendant subtree of one of these deleted vertices: all of its vertices peel toward the sole boundary edge, so none can remain in the protected core. Conversely a complete descendant subtree has exactly one boundary edge. Therefore zero-cost selections with no core vertex selected are exactly descendant-closed subsets of the attached forest. At a deleted vertex v put F(v)=1+product_{children z} F(z), interpreting the empty product as 1. The first choice selects the entire descendant subtree; the product leaves v unselected and freely chooses in each child subtree. The number P_X of these subsets is the product over forest roots adjacent to the core; it includes the empty choice. If X is unrooted and unicyclic add one for the full selection X. These are all zero-cost subsets: any proper zero-cost selected component is such a descendant subtree.

Thus delta is minus the number of unrooted tree components, and K is the product of the above P_X (including the unicyclic corrections; the tree components each contribute one). These counts have at most |C|+1 bits.

It remains the case delta=0, K=1. Every nonempty S has d(S)>=1, so if d(S)=1 then S is connected. Every nonroot vertex has degree>=2 (apply the condition to a singleton). Consequently

    2d(S)=sum_{v in S}(deg_H(v)-2)+|boundary_H(S)|

shows its boundary contains at most two edges. Enumerate all deletions of zero, one or two edges and all components of the resulting H, excluding those containing r. Test d(S)=1 and deduplicate by vertex-set bit mask. Every desired connected S occurs by deleting its boundary; all counted candidates are checked. Polynomial time in the size of H. This completes the leading-coefficient algorithm.

## 3. Fixed-distance highest coefficients

A more general algorithm avoids special cases by computing the two-variable generating function

    Q(z,y)=sum_{S subset C} z^(d(S)-delta) y^|S|

truncated to z-degree L=k+1. All exponents are nonnegative. Process connected components independently then multiply the truncated polynomials. For an unrooted tree component choose any vertex as temporary protected root, and strip other leaves. The local minimum is -1; for all other components use the protected core from section 2 and local minimum 0.

Write T for selected vertices in a surviving core. Each tree edge from parent p to child v contributes to the deficit, together with the -1 for selecting v, exactly

    indicator(p selected and v unselected).

Indeed an edge is hit iff at least one endpoint is selected, and subtracting the child spin gives this expression. Thus for a rooted or cyclic component,

    d(S) = d_core(T) + number of selected-parent/unselected-child transitions.

For an unrooted tree, with temporary root v0 and no core edges, the shifted cost d(S)+1 is 1-indicator(v0 selected) plus those transitions. Conditional on the parent spin s in {0,1}, define the tree DP

    A_v(s) = sum_{t=0,1} z^(s(1-t)) y^t product_{children u} A_u(t).

All arithmetic is truncated at z-degree L. At a temporary root use z^(1-t) instead. These polynomials count size and shifted deficit exactly.

In a non-tree core K, every selectable vertex has degree at least 2, so d_core(T)>=0 and d_core(T)<=L implies boundary_K(T) has at most 2L edges by the degree identity. Enumerate every set of at most 2L core edges to delete, then every union of resulting components avoiding r. The core is connected, so there are at most 2L+1 resulting components. Deduplicate vertex sets and retain precisely those with d_core(T)<=L. For each, multiply z^d_core(T) y^|T| by the attached-tree factors conditional on its spins, and sum. This enumerates all relevant choices and only relevant choices, as any desired T is recovered by deleting its boundary. All other contributions are nonnegative, so truncation at each step loses no term of interest. For fixed L the cost is polynomial, with an explicit bound of O((|E(H)|+1)^(2L) 2^(2L+1) poly(|C|+|E(H)|+L)); bit lengths of counts are polynomial.

Let N_{a,s}=[z^a y^s] Q. Determine D from whether a nonempty set attains delta (if yes D=b+1-delta, otherwise delta=0 and D=b). For j=0,...,k, the term of S with s=|S|>0 and d(S)=delta+a has top degree b+1-delta-a. Its contribution to [X^(D-j)]P is zero if ell=b+1-delta-a-D+j<0, and otherwise

    (-1)^ell (binom(s,ell)-binom(s,ell-1)),

taking binomial coefficients outside 0..s as zero. Multiply by N_{a,s} and sum, adding one when D-j=b. All contributing sets have a<=k+1, so the truncated Q suffices. Return these coefficients for f_G after the degree shift (and zeros below degree zero). This proves the fixed-distance algorithm.

## 4. Rank three: twin-free hardness at the smallest possible degree shift

Start with arbitrary simple H on N>=1 vertices and M edges. Let B0 be the bipartite incidence graph with one vertex per original vertex on side C0, and t=N+1 replicas of each edge on side I0 (each with the two endpoint neighbors). Then

    #IS(B0)=sum_{S subset V(H)} 2^(t e(H[V(H)\\S])),

so modulo 2^t this integer is #IS(H), since the coefficient counting vertex covers is <=2^N<2^t.

Construct a balanced bipartite graph B as follows.
- Attach one private leaf to every vertex of B0 (the corona). The clique-side part now consists of C0 and the leaves of I0; the independent-side part consists of I0 and the leaves of C0. There are L=|V(B0)| vertices on each side.
- Add four new clique-side vertices A={a1,a2,a3,a4} and four new independent-side vertices J with the four distinct three-element subsets of A as their neighborhoods.
- To every private leaf of a C0 vertex add edges to a1 and a2. Every independent-side vertex now has degree exactly three.

The two parts have equal size b=n=L+4. The corona contains a perfect matching of L edges and the A,J gadget has a perfect matching of four edges, so no independent set exceeds L+4 vertices. This is achieved by either whole part. In a maximum independent set, the selected subset of A must be empty or all of A: any nonempty proper subset of s vertices meets more than s of the four J-neighborhoods (s=1 meets three, s=2 or 3 meets four). Hence the gadget would contribute at most three instead of four; the corona can never contribute more than L.

If A is empty, J is all selected; maximum sets of the corona choose exactly one vertex from each original-private-leaf pair, and are in bijection with independent sets of B0 (choose precisely the original vertices in that independent set). If A is all selected, all padded C0 leaves are forbidden, so every original C0 vertex must be selected. Every I0 vertex then has selected neighbors and is forbidden, forcing its private leaf. This gives exactly one additional maximum independent set, namely the entire clique-side part. Thus alpha(B)=b and the number of maximum independent sets equals #IS(B0)+1.

Turn B into G by cliquing its clique-side part. In the split transform (X+1)I_B(X-1)-X^(b+1), the leading coefficient in degree b+1 equals (#IS(B0)+1)-1=#IS(B0)>0. Since n=b, deg f_G=m+1 and lc(f_G)=#IS(B0). One oracle call, followed by reduction modulo 2^t, gives #IS(H).

The graph is twin-free: each original I0 vertex has its unique private clique leaf; each padded C0 leaf has its unique original C0 neighbor; the four new J vertices have distinct neighborhoods only in A. Distinct original clique-side vertices likewise have distinct independent neighborhoods by their private leaves or original partners. The four new clique vertices have distinct J incidence patterns. These four patterns cannot be shared by old vertices. Cross-part twins are ruled out because clique-side degree is at least n-1>=4 while independent degree is exactly three. All graph sizes and answer lengths are polynomial. This proves #P-hardness with the exact promised restrictions; membership was proved in section 1.

## 5. Checks and priority

Independent exact finite regression scripts: check_leading_agent95.py (59,809 rooted multigraphs with up to 4 selectable vertices, every possible edge multiplicity 0,1,2; 75 literal degree-3 corona gadget instances), and check_near_leading_agent95.py (1,099 simple augmented graphs, brute-force comparison of truncated deficit counts and four highest normalized polynomial coefficients). Both passed locally. The proofs above are general; finite tests do not establish priority. Known #BIS exact hardness, bipartite matching and scattering-number algorithms do not by themselves imply the polynomial rank-two near-leading result or the rank-exactly-three degree-shift-preserving hardness. Independent review and scoped literature search for these specific refinements remain pending.
