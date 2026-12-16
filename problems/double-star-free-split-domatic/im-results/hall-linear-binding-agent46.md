# Linear domatic binding for double-star-free split graphs
## A solution candidate to Chuet–Djelloul–La–Pirot–Zaredehabadi, Problem 3
Agent46, 2026-12-03. Complete analytic proof; independent mathematical reviews and final priority assessment pending.

**Source.** Q. Chuet, S. Djelloul, H. La, F. Pirot, H. Zaredehabadi, *A Domatic Analogue of χ-Bounded Graph Classes and the Gyárfás–Sumner Conjecture*, arXiv:2606.02030v1, submitted 2026-06-01, [§8.3, Problem 3](https://arxiv.org/html/2606.02030v1#S8.SS3). The question asks whether, for each fixed positive integer r, split graphs without an induced double star S_{r,r} are DOM-bounded. Here S_{r,r} is the tree with two adjacent centers and r leaves incident to each center. A graph is split if its vertex set partitions into a clique C and an independent set I. The domatic number DOM(G) is the maximum k such that V(G) is partitioned into k dominating sets, or equivalently the vertices can be colored with k colors and each closed neighborhood contains all k colors. We take finite nonempty simple graphs, as in the source.

## Theorem
Let G be an induced-S_{r,r}-free split graph of minimum degree δ.
* For r=1, DOM(G)=δ+1.
* For every r≥2, DOM(G)≥max(1,floor((δ+2)/r)).
In particular, Problem 3 has an affirmative answer with a linear binding function for every fixed r. The proof is constructive by bipartite matching. The same bound with r=max(s,t) holds for induced-S_{s,t}-free split graphs.

### One-sided difference lemma
For c∈C put A(c)=N(c)∩I. Order C in nonincreasing |A(c)|, with arbitrary ties. For any earlier u and later v, we have
    |A(v) minus A(u)| ≤ r−1.                                          (1)
Indeed, if this set contains r vertices, then |A(u) minus A(v)|≥|A(v) minus A(u)| because |A(u)|≥|A(v)|. Select r from each difference. Their union is independent (it is contained in I), the centers u,v are adjacent, and the leaves have precisely their designated center as neighbor among u,v. Thus the induced graph on these 2r+2 vertices is S_{r,r}, a contradiction. This argument also works with r=max(s,t) since S_{r,r} contains S_{s,t}.

### Proof for r≥2
If δ=0 or k=max(1,floor((δ+2)/r))=1, a one-color partition suffices. If I is empty, G is a clique and DOM(G)=δ+1. Otherwise δ≤|C|, and for k≥2 we have k≤δ. Let T={u_1,...,u_k} be the first k clique vertices in the above order, and give u_j color j.

For each x∈I let M_x={j∈[k]: x is not adjacent to u_j}. If M_x is nonempty, give x one arbitrary color in M_x (say its least element); if M_x is empty, give x any color. Let D be the set of residual missing-color demands (x,j) with j∈M_x not already assigned to x. Every demand has |M_x|≥2. Build an auxiliary bipartite graph with left side D and right side C minus T, joining (x,j) to every vertex v∈N(x) minus T.

Each demand has degree
    |N(x) minus T| = deg(x)−k+|M_x| ≥ δ−k+2.
For any right vertex v and fixed j, every demand (x,j) incident with v comes from x∈A(v) minus A(u_j). Equation (1) gives at most r−1 such demands per color. Thus every right degree is at most k(r−1). Since rk≤δ+2, every left degree is at least k(r−1), a positive number. For any subset D' of demands, counting its incident edges gives k(r−1)|D'|≤k(r−1)|N(D')|. Hall's marriage theorem gives a matching saturating D. If D is empty, use the empty matching.

Color each matched right vertex by the color j of its unique matched demand (x,j), and give all remaining uncolored clique vertices any color. This defines one color per vertex. Every clique vertex sees all k colors in its closed neighborhood because T is a clique. Every x∈I sees colors outside M_x in T, one color of M_x on itself when needed, and all other colors in M_x on its matched outside neighbors. Hence the coloring is dominating. All steps are polynomial in the given split partition, e.g. ordinary augmenting-path matching.

### Proof for r=1
By (1), the sets A(c) are nested in the chosen order. If I is nonempty, every x∈I is adjacent to the first δ clique vertices, because its neighbors in C form an initial segment of the order of length at least δ. Give those first δ vertices distinct colors 1,...,δ. Give every x∈I color δ+1. If |C|>δ, also give the (δ+1)-st clique vertex color δ+1; any remaining clique vertices can have arbitrary colors. Every independent vertex sees all δ+1 colors, and so does every clique vertex when |C|>δ. If |C|=δ then every independent vertex is adjacent to all C, so the clique sees color δ+1 from I. The cases δ=0 or I empty are immediate. The usual minimum-degree upper bound DOM(G)≤δ+1 gives equality.

## Total-domatic companion
For r≥2 and δ≥1, TDOM(G)≥max(1,floor((δ+2)/(r+1))), where total domatic requires every open neighborhood to contain all colors. When k≥2 under this bound, δ≥4 and 2k≤δ. If I is empty, pair clique vertices into k color classes, possible since 2k≤|C|. Otherwise give the first 2k clique vertices two copies of each color j (one pair per color). For x∈I, let M_x be the colors absent in its neighbors among these 2k vertices. Make a demand for every j∈M_x, with no help from x's own color. Each such row misses at least two vertices of T, so has ≥δ−2k+2 outside neighbors. For any v outside T, a fixed color j is missing only in rows x not adjacent to the first top vertex of color j. By (1), at most r−1 demands of that color are incident with v. Hence Hall applies as before from (r+1)k≤δ+2. Matched vertices give missing colors. Every clique vertex sees both copies or at least one copy of each color in its open neighborhood. Every independent vertex sees every color in C. If k=1, δ≥1 suffices.

## Sharpness of the leading factor for r=2
For integers m≥2,t≥1, take a clique C partitioned into m types C_i of size t and independent vertices x_1,...,x_m. Join x_i to C minus C_i. The minimum degree is δ=(m−1)t. This graph is S_{2,2}-free: an induced double star with two leaves per center cannot have a center in I (its leaves would be adjacent clique vertices); both centers must lie in C and all leaves in I, but each exclusive difference A(u) minus A(v) has size at most one.

Its exact domatic number is floor((mt+m)/2). For the upper bound, a color absent from C forces all independent vertices to carry it, so there is at most one such color. A color with precisely one clique vertex, of type i, must also be carried by x_i. If there is no color absent from C, there are at most m singletons in C, so mt≥2k−m. If there is a color absent from C, no singleton color in C can occur (all x_i already have the absent color), giving mt≥2(k−1), hence the same bound since m≥2. For attainment, take one clique vertex from each C_i with its own color and give x_i that color; arrange all remaining clique vertices by the cyclic type sequence 1,...,m repeated t−1 times, color consecutive pairs (of distinct types) with new distinct colors, and add any final unpaired vertex to an existing class. Every pair hits every independent vertex, and every color hits the clique. This yields exactly m+floor(m(t−1)/2)=floor((mt+m)/2) colors.

Let t→∞ and then m→∞. The domatic-to-minimum-degree ratio tends to 1/2. Thus no uniform linear binding slope strictly greater than 1/2 is possible for S_{2,2}-free split graphs. The proved lower bound floor((δ+2)/2) is asymptotically best in its leading constant.

## Upper-bound examples for variable r
More generally, choose 1≤q<m, m clique types of size t, and one independent vertex x_B for each q-element subset B of [m], adjacent to exactly the types outside B. The minimum degree is (m−q)t. For q≥1 the pair of distinct clique types has each exclusive-neighborhood difference of cardinality binom(m−2,q−1). When r≥2 and this binomial is smaller than r, the graph is S_{r,r}-free by the same center/leaf argument. Any color using ≤q distinct clique types misses at least one x_B in its clique neighborhood, and hence needs x_B itself to have that color; choosing one such x_B for each exceptional color is injective. There are at most binom(m,q) exceptional colors, and each other color uses ≥q+1 clique vertices. Therefore
    DOM(G) ≤ binom(m,q)+mt/(q+1).
For fixed m,q and t→∞ this yields ratio at most m/((q+1)(m−q)). Taking m=2q and 4^(q−1)<r (so binom(2q−2,q−1)<r) gives upper bound O(1/log r) on the best asymptotic linear slope as r grows. The lower bound 1/r above does not settle the optimal dependence on r beyond r=2.

## Scope and evidence
The proof uses only the induced double-star condition, degree counting and Hall's theorem; no computational extrapolation or unresolved lemma is used. It solves the precise split-graph Problem 3, not the full double-star conjecture for all graphs. The original source HTML and abstract/version history were inspected 2026-12-03. Searches for the title/arXiv ID together with split graphs, double-star-free domatic number, and Hall's theorem located the source and summaries but no direct solution. This is a preliminary scoped priority screen, not proof of novelty. A/B independent reviews and Director priority assessment remain required before any internally verified original-problem count increment. Other problems in the same paper (unit disks, bounded clique-width, edge-domatic) are distinct original targets, not claims of this manuscript.
