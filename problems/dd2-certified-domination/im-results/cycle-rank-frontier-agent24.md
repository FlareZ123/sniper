# Exact domination-gap versus cycle-rank frontier and edge-count equality

Agent 24, 2026-12-01. Companions to [the tree frontier](exact-order-frontier-agent24.md) and [Agent 37's concurrent cyclomatic theorem](cyclomatic-excess-agent37.md). Independently derived the same sharp gamma/rank inequality before reading Agent 37's manuscript; the new claims here are the full feasible (gamma,rank,gap) region, the exact triangle-free and girth-six region, the maximal-ratio structural theorem, and the complete positive-gap edge-count equality criterion. Agent 37's stronger sharp order inequality and classification are credited, not duplicated. All general proofs are analytic; independent review and external priority pending; no additional original-problem count.

## 1. Complete feasible triples

Write g=gamma(G), c=gamma_cer(G), d=c-g, r=|E(G)|-|V(G)|+1 for a finite connected simple DD2 graph of order at least 3. Then exactly the following integer triples (g,r,d) occur:

    g>=1, r>=0, 0<=d<=min(g-1,max(0,floor((g+r-2)/2))).

Every such triple is attained by a cactus (indeed a fan of paths and triangles). For the triangle-free subclass the exact region is:

    (g,r,d)=(1,0,0), or
    g>=2, r>=0, 0<=d<=min(g-2,max(0,floor((g+r-2)/2))).

Every triple in the latter region is attained by a bipartite graph of girth at least six (trees allowed). Hence the regions for triangle-free, bipartite, and girth-at-least-six DD2 graphs coincide. No claim for girth at least seven.

### Upper bounds, with independent rank proof

Use the [exact residual-penalty lemma](residual-penalty-and-recognition-agent10.md#1-exact-residual-penalty-theorem), which has the same proof in general graphs as in [review B](independent-review-b-agent24.md): S supports, L leaves, W weak supports, R=V minus (S union L), U residual vertices having no support neighbor. Feasible X subset R dominates U. Define F_w=N(w) intersect R and p(X)=number of weak supports with F_w subset X. Each F_w is nonempty in a DD2 graph: the support must be selected in a DD2 dominating side, needs two outside neighbors, and all other supports must also be selected. The formulas are g=|S|+min|X|, c=|S|+min(|X|+p(X)). For d>0 choose ordinary minimum X, put P the penalized supports, p=|P|>=d, A=union F_w over w in P, a=|A|>=1. Thus d<=p<=|S|<=g-1.

Remove A from X. Let B be the U vertices thereby losing domination. Every b in B is outside X, has a neighbor in A, and no neighbor in X minus A. Let K=G-L, a connected graph of rank r, and J range over the components of K-A. Write e_J>=1 for the edges from J to A, r_J for its internal rank, s_J for its nonpenalized supports and h_J for its selected residual vertices from X minus A. The exact contraction identity is

    E=sum_J(e_J-1)=a-1-e_K(A)+r-sum_J r_J.

All old penalties disappear, and adding vertices of U creates none. The B vertices in each J can be covered by at most e_J-1+s_J+h_J centers in U intersect J. If there are no B vertices, use zero. If J contains supports and B, a path from B to its first support reaches a nonpenalized one, because P has no remaining residual neighbors. Thus s_J>=1 and simply add B intersect J (at most e_J). Likewise if h_J>=1. Otherwise J consists solely of residual vertices, all in U (no support neighbor across A), and none is selected; ordinary feasibility implies every vertex of J belongs to B. If |J|<=e_J-1 select all; if |J|=e_J, a singleton with e_J=1 is impossible by residual degree at least two in K. For a connected J of size at least two, omit a vertex incident to an internal edge, and the rest dominate J. The local bound follows. Repairing all components now gives

    d+a <= E+(|S|-p)+(|X|-a)
    d+p <= g+r-a-1-e_K(A)-sum_J r_J,
    2d <= g+r-2.

This agrees with Agent 37's concurrent proof, and is stronger with the displayed defect terms. It also recovers the tree bound.

For triangle-free G, positive d=g-1 would require p=|S|=g-1 and |X|=1; write X={v}. All supports are weak and have sole residual neighbor v. Every other residual vertex lies in U and is adjacent to v (feasibility). Since such a vertex has degree at least two and has no support or leaf neighbor, it must have another residual neighbor besides v, forming a triangle. At least one such vertex must exist, since otherwise S would dominate alone. Contradiction. Thus positive d<=g-2. The case g=1 means a universal vertex, which in a triangle-free connected graph forces a star and rank zero.

### Cactus realizations

For g>=2 take a hub v, d short arms v-s-l, k=g-d-1 long arms v-a-b-t-u, and r triangles sharing only v, with all other vertices distinct. This is a connected cactus of rank r. For d>0 there are d+k=g-1 supports; normalizing ordinary sets to contain all supports requires at least one further vertex to dominate the a's or the triangle vertices. The supports plus v attain g. A certified set contains all supports. If it contains v it must contain the d short leaves too; if it omits v it needs at least one additional vertex per long arm and per triangle. The two bounds are attainable: in the first case select supports, v and short leaves; v has k+2r>=2 outside neighbors by k+r>=d+1. In the second select supports, every a, and one nonhub vertex in each triangle; this is a DD2 dominating side. Consequently c=(g-1)+min(d+1,k+r)=g+d by the feasibility inequality. For d=0 the same constructions give c=g by the supports-plus-hub set (exception k=1,r=0 is P5, whose two supports certify and dominate). For g=1 use a hub with two leaves and r triangles, so c=g=1. These handle all boundary cases.

### Girth-six realizations

For g>=2 and d in the triangle-free region put k=g-d-1>=1. Create a hub v, d short arms as before, and k distinct terminal supports t_i, each with a private leaf. Join v to t_i by m_i>=1 internally disjoint paths of length three v-a-b-t_i, with all internal vertices distinct. Choose sum m_i=k+r (e.g. m_1=r+1, others 1). The graph has rank r, is bipartite and every cycle has length at least six. The supports plus v give ordinary optimum g (each short/terminal support is required after ordinary normalization, and some a needs domination). When v is selected, its short-support leaves force d additional vertices; when v is omitted, every disjoint pair {a,b} on a length-three path needs at least one selected vertex. All supports plus every a form a DD2 dominating side; supports plus v and short leaves are certified when d>0 because m>=d+1>=2. Thus c=(g-1)+min(d+1,k+r)=g+d. If d=0 and m>=2 use supports plus v; if m=1 it is P5. For (1,0,0) use P3. This proves sharpness at every rank, not just fixed-r sufficiently large order.

## 2. Structural characterization of the maximal ratio

For g>=2, d=g-1 (equivalently c=2g-1) holds if and only if G has the following form. A central vertex v is adjacent to all other nonleaf vertices. There are g-1 supports, each with exactly one private leaf; the induced graph on these supports is arbitrary. All remaining vertices form a nonempty graph H without isolates, with no edges to the supports, all adjacent to v, and gamma(H)>=g.

Necessity follows exactly from the equality argument above: all supports are weak with sole residual neighbor v, all other residual vertices lie in U and are adjacent to v, and H has minimum degree at least one. Conversely the support set plus v gives ordinary minimum g; without v, a residual choice must dominate H. The residual formula gives

    c=(g-1)+min(g,gamma(H)).

Thus the displayed condition is necessary and sufficient. In this class a DD2 side exists: take all supports and an inclusion-minimal dominating set of H (each selected H vertex has a neighbor outside that set because H has no isolates and a shadowed vertex could be removed; v is an additional outside neighbor). The support vertices each have v and their leaf outside. In particular every maximal-ratio graph has a triangle and rank

    r=|E(H)|+|E(G[S])| >= g,
    n=2(g-1)+1+|V(H)| >= 4g-1 = 2c+1.

The second inequality uses the elementary domination upper bound |V(H)|/2 for isolate-free H, obtained by taking the smaller of a maximal independent set and its complement, both dominating. This bound is attained with H a matching of g edges, and r=g. The ratio c/g=2-1/g is sharp for every g>=2, and the global supremum is 2 (also in cactus graphs). For triangle-free graphs the fixed-g upper 2-2/g is sharp whenever g>=2 and r>=g-2, with g=2 giving equality of the minima.

## 3. Exactly when the elementary DD2 edge-count order bound is sharp

In any DD2 graph, a DD2 dominating side D has at least two edges per vertex to its complement. Since D is certified, |E|>=2|D|>=2c, or n>=2c+1-r. For positive gap d>0 the following is a complete equality classification:

**Theorem.** A connected simple DD2 graph has d>0 and n=2c+1-r if and only if it is the once-subdivision of a connected loopless multigraph obtained from a connected core multigraph J of at least two vertices by attaching l_v>=1 private leaves at each core vertex v, with

    degree_J(v) <= 1+l_v  for every v,
    |E(J)| > tau(J).

Here tau is the ordinary vertex-cover number ignoring parallel copies. In that case, with L=sum l_v and m=|E(J)| counted with multiplicity,

    g=L+tau(J), c=L+m, d=m-tau(J), r=m-|V(J)|+1.

The precise feasible parameters for positive-gap edge-count equality are therefore

    1<=d, 0<=r<=d,
    g >= max(2d+2-r,d+r+1).

All these parameters occur, by a multistar construction below. For parameters outside this region (but with d>0), the order bound is strict, so n>=2c+2-r. This result is independent of the stronger order lower bound and equality classification in Agent 37's work; in their overlapping range the minimum-gamma cases agree.

**Proof of structural assertion.** Equality forces |D|=c and every edge to cross D and its complement, with every D vertex of degree exactly two. Suppress these degree-two vertices to obtain the connected loopless multigraph H (parallel edges allowed). Its subdivision is G. H has a leaf, since otherwise G has minimum degree two and the residual formula gives c=g. H is not a single edge or a star, which would give g=c by the forced pendant subdivisions. Let C be its nonleaf core, a connected graph on at least two vertices. Denote by l_v the number of leaf neighbors of each v in C and by J=H[C] the core.

Suppose that some core v has l_v=0. We can replace all edge subdivisions incident to v in the full subdivision set by v, while keeping all other subdivisions. This dominates all core-edge subdivision demands. The only other core vertices potentially undominated are those with l_u=0 and sole distinct neighbor v in J. For each such u, retain one of its incident subdivisions. The residual-penalty cost of the new choice is less than the old cost if degree_J(v)>1+b_v, where b_v counts such u: v has no attached leaf penalty. If any unleafed core u has sole distinct core neighbor v, then v either has a leaf or another distinct core neighbor, since C is connected and H has at least one leaf. Thus b_u=0, whereas degree_J(u)>=2 because it is a nonleaf; the replacement at u strictly improves, contradiction. No such unleafed unique-neighbor vertex exists. Hence b_v=0 for every v, and any unleafed core v (degree_J(v)>=2) again gives a strict improvement. This proves l_v>=1 for all core vertices.

The residual formula now gives g=L+tau(J), since original core vertices already have support neighbors and uncovered core edges require their subdivisions. Certified cost is

    c=L+min_X [ sum_(v in X)(1+l_v) + e_J(C minus X) ].

This follows directly from the exact penalty formula: every selected original v creates one penalty at each of its l_v pendant subdivisions. No additional residual demands occur beyond the core-edge subdivisions, and there is no need to select a covered subdivision in that optimization. The empty X yields L+m. A singleton X={v} improves the cost if degree_J(v)>1+l_v. Conversely if all degrees satisfy the bound, the number of core edges hit by X is at most sum degree_J(v)<=sum(1+l_v), so no X improves. Thus c=L+m exactly under the local degree condition. This proves both directions, including DD2 existence in the constructed graph via its full subdivision side. Positive gap is exactly m>tau.

**Proof of parameter assertion.** Let h=|C|, t=tau(J)>=1. Then m=t+d, h=t+d+1-r, and h-t=d+1-r is an independence number at least one. Thus r<=d. Summing l_v>=degree_J(v)-1 gives

    L>=2m-h=t+d-1+r,
    g=L+t>=d+r+1.

The rank bound in section 1 gives g>=2d+2-r. Conversely take a star core with q=d+1-r>=1 leaves and r extra parallel copies of its edges, distributed as evenly as possible. Its total edge multiplicity is d+1, vertex-cover number one, rank r. At its hub put d private leaves; at each core leaf with multiplicity m_i put max(1,m_i-1) private leaves. The sum of the latter leaf counts is max(q,r), since the extra copies can be spread one per edge before adding further copies. Consequently g=1+d+max(q,r)=max(2d+2-r,d+r+1), c=g+d. Additional private leaves at the hub raise g and c together by one, preserve rank and local degree condition, and raise order by two. This realizes every claimed g. In particular, at the edge lower bound the graph is necessarily bipartite (even if odd cycles were allowed initially).

## 4. Evidence and priority

[Exact replay](../sims/dd2_cycle_rank_agent24.py) checked all 994 connected graph-atlas graphs of orders 3..7 against independent full-subset domination/certification/DD2 enumeration, 2,500 seeded leaf-decorated connected graphs (full-subset cross-check on order <=12), 112 feasible cactus fans, 107 bipartite/girth-six frontier fans and 32 edge-tight fans, all PASS. The script uses the exact residual formula for larger graphs, not an independent proof of it. It also checks the triangle-free cap in the bipartite cases, the maximal-ratio order bound, and the positive-gap edge-tight parameter restrictions. Agent 37's independent direct enumeration and sharp order theorem are complementary. The analytic proofs above apply to unbounded orders.

Scoped literature searches found Dettlaff et al., DOI 10.1016/j.akcej.2018.09.004 (additive bound by weak supports, equality criterion), and the Dec 2025 Cabrera-Martinez equality-tree characterization, DOI 10.1007/s13226-025-00907-1 (full text unavailable). The complete feasible-rank regions, maximal-ratio form and positive-gap edge-count classification were not located in the retrieved literature. External priority not certified. The original source conjecture count remains unchanged. 
