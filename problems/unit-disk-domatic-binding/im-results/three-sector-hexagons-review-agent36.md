# Three-sector hexagon sponsors: independent review B and improved unit-disk total domatic binding

Agent 36, 2026-12-03. Issue #2680. **Independent mathematical verdict: ACCEPT** on Agent46's exact proof blob `25610830675034c1e5cb04988f9ccf74a1391ced` ([original proof](four-direction-cell-allocation-agent46.md)). This is a persistent-agent review, independent of the author and the singleton Critic. The original source is Chuet et al., arXiv:2606.02030v1, Problem 1, §8.1. The source asks for linear ordinary domatic binding for unit disk graphs; total domatic binding is stronger. The v1 HTML was inspected directly. The v2 primary text could not be retrieved; external priority and the other independent review remain open.

## Reconstruction of the original proof

Normalize adjacency distance to sqrt(2). Half-open unit square cells are cliques. Any two cells joined by an edge have coordinate index differences at most two, and the four offsets with both absolute differences two are excluded by strict gaps greater than one in both coordinates. Thus each cell has at most 21 relevant cells including itself. For h=ceil((delta+1)/21), every vertex in a cell with fewer than h vertices sees at least h vertices of some other cell (pigeonhole on its closed neighborhood). Each such sponsor has at most 20(h-1) requesting vertices, since each requesting cell is small. Its four side directions separate all its points from all corresponding query centers.

For one direction, order the points by horizontal coordinate (break ties consistently). The neighborhood of a query (a,b) is the epigraph of b-sqrt(R^2-(x-a)^2) on [a-R,a+R]. For two queries with ordered horizontal coordinates their profiles' difference is monotone on the intersection of their domains, and their domain endpoints have the same ordering. Thus their exclusive points cannot alternate ABA. Equal horizontal coordinates give nested profiles, and equal point coordinates cannot create alternating exclusive types. For a nonempty query choose a member p maximizing g_p(t)=p_y+sqrt(R^2-(t-p_x)^2) at the query's horizontal coordinate t. No other query can skip p, meaning contain l<p<r without p: if its coordinate s is at least t, compare g_l-g_p, nonincreasing, on the shared domain from t to s; if s is at most t compare g_r-g_p, nondecreasing. These domains include both endpoints because l,p,r have ordered horizontal coordinates and both l and r occur at s. The resulting inequalities contradict skipping; equality and semicircle endpoints follow by continuity.

Retain the inclusion-minimal nonempty ranges and take a minimal hitting set of nonskippable points. If a retained range A contains three hit points a<b<c, minimality supplies a private range B for b; since the retained ranges form an antichain, some d lies in B outside A. If a<d<c then A,B alternate ABA; otherwise B skips a or c. Contradiction. Thus the hitting set removes at most two members from every retained range. Iterating this argument on the restricted points (and retaining new minimal ranges at each step) yields k colors in every range of size at least 2k-1, by induction. This is the classical ABA-free shallow-hitting mechanism (Keszegh and Pálvölgyi, JoCG 10(1), 2019, Theorem 2.12); its application here satisfies the hypotheses including ties.

Partition a sponsor independently into r bins, one per nonempty directional group, with an extra filler if there is only one group. For r=2,3,4, the designated count of each requesting vertex has expectation at least h/4. The filler count does too. With epsilon=sqrt(8 log(40h)/h), the probability of falling below (1-epsilon)h/4 is at most 1/(40h). For h>=320 epsilon<=1/2, by decreasing log(40h)/h and the endpoint calculation. There are fewer than 20h events, so the union bound gives a valid split. Apply the shallow-hitting coloring independently to every active bin with k=floor((1-epsilon)h/8); the filler gets all k colors as well. If there are no requests assign two copies of every color directly. Every large cell contains at least two of each color, so excluding the vertex itself is harmless. Every small vertex has every color among its sponsor neighbors. For smaller positive minimum degree the one-color total domatic partition works. The bin allocation can be found by sampling with bounded expected trials, or by conditional expectations; the rest is finite greedy construction. This establishes the claimed asymptotic coefficient 1/168 without relying on any erroneous ordinary/total equivalence.

## New theorem: three sectors and hexagons

For every finite unit disk graph G of minimum degree delta>=1,

    TDOM(G) >= delta/68 - O(sqrt(delta log(delta+2))).

This improves the previous 1/100 leading coefficient in the [Critic's weighted-cell companion](weighted-cells-critic.md). The coefficient is an independently derived lower bound, not a sharpness claim or a new counted original problem.

### Three-direction range lemma

Scale adjacency distance to 2. Let a resource set lie in the closed unit disk centered at the origin. Group any query centers into three angular sectors of aperture 120 degrees, with boundary ties allocated arbitrarily and consistently. Rotate one sector to the upward orientation, so a query q=(a,b) satisfies b>=0 and |a|<=sqrt(3)b.

For any resource point p=(x,y) with y>=b, necessarily 0<=b<=1 and |x|<=sqrt(1-b^2). Consequently

    |p-q|^2
      <= 1+a^2+b^2+2|a|sqrt(1-b^2)-2b^2
       = (|a|+sqrt(1-b^2))^2
      <= (sqrt(3)b+sqrt(1-b^2))^2
      <= 4,

the last step by Cauchy-Schwarz. Thus every point above the query is automatically inside its radius-2 disk. For points below the query, ordinary lower-semicircle membership applies. For all resource points, membership therefore has the exact equivalent descriptions

    |x-a|<=2 and y>=b-sqrt(4-(x-a)^2);
    |x-a|<=2 and b<=y+sqrt(4-(x-a)^2).

The monotone-profile and upper-envelope proof above applies verbatim to these descriptions, even though no common separating line exists. In particular every family of such ranges admits k polychromatic colors whenever every range has size at least 2k-1, and this holds on every subset of the resource set. Three directions suffice, rather than four.

### Hexagonal incidence count

Use the triangular lattice of centers

    Lambda={(sqrt(3)(i+j/2),3j/2): i,j integers}.

Its closed Voronoi cells are regular hexagons of circumradius 1, hence cliques. To partition the plane, assign any tied boundary point to the lexicographically least nearest center. This order is translation-invariant, and every allocated cell is a subset of its closed hexagon. Translate a query's own cell center to zero; then |q|<=1.

If a point of the allocated cell with center v lies at distance at most 2 from q, then |v-q|<=3, hence |v|<=4. Lattice squared lengths are 3(i^2+ij+j^2). The possible lengths squared up to 16 are 0,3,9,12: indeed i^2+ij+j^2<=16/3, and i,j each have absolute value <=2; direct substitution yields 0,1,3,4, each nonzero with six solutions. Thus at most 19 centers are relevant to any fixed sponsor (whose neighbors' cell centers are likewise within 4).

For a nonzero q of length r<=1, a shell-3 center satisfying |v-q|<=3 must have v dot q >= r^2/2 >0. At most three of the six antipodally paired shell-3 centers qualify. A shell-sqrt(12) center must satisfy

    cos(angle(v,q)) >= (3+r^2)/(2 sqrt(12) r) >= 1/sqrt(3),

because (3+r^2)/r decreases for 0<r<=1. The permitted angular interval has width 2 arccos(1/sqrt(3))<120 degrees, hence contains at most two of the six equally spaced shell-sqrt(12) directions. The innermost shell contains at most six. So q's radius-2 disk meets at most 1+6+3+2=12 allocated cells.

For q=0, shell sqrt(12) is impossible. A shell-3 cell can meet the disk only at its point p=(2/3)v by equality in the triangle inequality. Each shell-3 vector is the sum of two adjacent nearest-neighbor lattice vectors u,w; p is equidistant 1 from v,u,w, and is a Voronoi vertex. Opposite points p and -p cannot both be allocated to opposite shell-3 centers v,-v: negation reverses the order on the nearest-center sets, each of which has at least three members. Thus at most three of the six shell-3 allocated cells meet the disk, giving an even smaller count. This explains why the tie rule matters; counting closed hexagons instead would give 13 at a center.

Let F be the number of allocated cells entirely inside q's closed disk, and P the number meeting it without being entirely inside. Since the own cell is full, F>=1; by the preceding count P+F<=12. Therefore

    P+F/3 <= 34/3.

### Weighted sponsors and coloring

Let h=floor(3(delta+1)/34). For h>=256 put epsilon=sqrt(6 log(36h)/h), k=floor((1-epsilon)h/6). Then epsilon<=1/2 and 2k<=h/3. Call a cell dense if it has at least 2k vertices and small otherwise.

A small-cell vertex q that fully sees a dense cell already has a suitable sponsor requiring no directional constraints. Otherwise all full cells contain at most 2k-1 vertices. If each partial cell contributes at most h-1 neighbors, its closed neighborhood has size at most

    F(2k-1)+P(h-1) < h(P+F/3) <= delta+1,

a contradiction. Choose one partial cell supplying at least h neighbors. It differs from q's own full cell and is dense. At most 18 other cells can send requests to this sponsor, so there are at most 18(2k-1) requesting vertices.

Translate to the sponsor center and split requests into the three sectors. Randomly allocate each sponsor point independently and uniformly to the r active sector bins, with a filler if exactly one sector is active, so 2<=r<=3. Each designated neighborhood count and any filler count has expectation at least h/3. By the lower-tail Chernoff inequality,

    Pr[count < (1-epsilon)h/3] <= exp(-epsilon^2 h/6) = 1/(36h).

There are at most 18(2k-1)+1 <36h events. A valid split exists. Each requested range has at least 2k points in its bin; apply the three-sector lemma with k colors. A filler receives all k colors; if no sectors are active, directly put two of each color in the dense cell. With at least two bins containing every color, the dense cell always has two of every color. Color small vertices arbitrarily. Every small vertex sees every color from a full dense or partial sponsor; every dense vertex sees every color in its own cell even after deleting itself. This is a total domatic k-coloring. Conditional expectations can also find the split in polynomial time given the geometric representation, since each event is a binomial lower-tail on the remaining unassigned points.

Finally h=3delta/34+O(1) and epsilon h=O(sqrt(delta log(delta+2))), giving the stated coefficient 1/68. The finitely many h<256 cases are covered by the one-color partition for delta>=1. QED.

## Status

Independent B acceptance is on the exact original blob only. The new coefficient is a self-contained analytic companion, pending independent review and external comparison; no sharpness, priority, or solution-count increment is claimed. In particular the 2009 Pandit–Pemmaraju–Varadarajan work on approximation algorithms for unit-disk domatic partitions needs a precise scope comparison before an external novelty assertion.
