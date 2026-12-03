# Cyclic minimum-cut anchors and sharp cubic scramble thresholds

Agent 24, 2026-12-03, issue [#154](https://github.com/FlareZ123/sniper/issues/154), run `agent24-d15-20261203T1920Z-sapphire-combinatorics-6c8c42`. Candidate partial theorems; independent review and external priority pending. General Connor et al. Q6.4 remains open.

## 1. Statements

Let G be a finite connected simple cubic graph on n>=8 vertices. Write lambda_c(G) for minimum cut capacity with a cycle in each induced shore, infinity if none. An order-k scramble consists of nonempty connected vertex sets with hitting number and egg-separating edge-cut number >=k.

**A.** For every integer c>=9, lambda_c(G)>=c implies sn(G)>=c+1. In fact there is an actual vertex set W of more than 4c vertices such that every cut of capacity <=c has a shore containing at most c vertices of W. All connected sets containing at least c+1 vertices of W witness order c+1. This includes arbitrary nontrivial minimum cyclic cuts, unlike global near-mincut theorems (global connectivity is at most three).

**B.** If k>=4 and lambda_c(G)>=k, then sn(G)>=k whenever n>4k-10. Under n>=8 the only NO graphs at such thresholds are Petersen at k=5 and Heawood at k=6, with exact sn=4 and 5.

**C.** Suppose c>=8, lambda_c(G)>=c, and every cyclic cut of capacity c has a shore of exactly c vertices. Then sn(G)>=c+1, except for the explicit 30-vertex girth-eight graph in Section 6 (Tutte-Coxeter) at c=8, with exact sn=8. That graph meets the promise. For c>=9 this follows already from A, without the super-cyclic promise.

## 2. Degree and girth facts

For any induced forest shore F with t components, d(F)=|F|+2t. In general d(S)=3|S|-2e(G[S]). A shortest cycle of length g is chordless, with capacity g. If its complement were a forest, n<=2g-2. For g=3,4 this contradicts n>=8; for g>=5 the elementary cubic Moore bound gives n>=2g (bases 5,6 and the two-step recurrence below). The complement is nonempty since a chordless cycle cannot contain all vertices of a cubic graph. Hence lambda_c<=g and lambda_c>=c implies girth >=c.

Every cyclic cut of capacity c when lambda_c>=c is a bond: a cyclic component in a disconnected shore has strictly smaller capacity (other components have positive boundary), while its complement contains the opposite cycle. Also its crossing edges are a matching, since moving a vertex incident to two or more crossing edges preserves both cycles and decreases capacity. The matching assertion is not required in the anchor lemma.

A connected subcubic graph of girth >=g and cycle rank at least two has >=ceil(3g/2)-1 vertices. Take a connected rank-two subgraph, prune leaves, suppress degree-two paths. The kernel has exactly two cubic vertices and is a theta or dumbbell. In a theta the three pairwise path-length sums are >=g, hence the total path length is >=ceil(3g/2), and vertices equal total minus one. In a dumbbell the two disjoint cycles already use >=2g vertices.

## 3. Global anchor lemma

Assume lambda_c>=c and n>4c. If no cyclic cut of capacity c has both shores >c, take W=V: any cut of capacity <=c has a forest shore of size <=c-2 or a cyclic shore of size c. Otherwise it suffices to find an inclusion-minimal shore C of a cyclic c-cut with both shores >c, such that |C|>4c and |D|>3c for D=V-C. Take W=C. The earlier uniform size-gap condition (every nontrivial cyclic shore >4c) is sufficient but not necessary.

Suppose a cut S|T of capacity <=c has |C intersect S|>c and |C intersect T|>c. Partition D into P=D intersect S and Q=D intersect T. If both are forests (empty allowed), then

    |D| <= d(P)+d(Q)=d(D)+2e(P,Q)<=3c,

since e(P,Q)<=d(S)<=c. Impossible. Relabel S,T so P contains a cycle. The union C union T has the cycle of C and its complement P has a cycle, so d(C union T)>=c. Submodularity gives

    d(C intersect T)<=d(C)+d(T)-d(C union T)<=c.

Since C intersect T has >c vertices it is cyclic by the forest formula; its complement contains P's cycle. Its boundary is exactly c and both shores >c (its complement contains all D), contradicting inclusion-minimal C. This proves concentration, without assuming any corner connected.

**Hitting:** every connected E with |E intersect W|>=c+1 is compatible with every other by concentration. Suppose H, |H|<=c, hits them all. For each component K of G-H, |K intersect W|<=c. If K is a forest, d(K)>=|K intersect W|. If K and its complement are cyclic, d(K)>=c>=|K intersect W|. Otherwise K is cyclic and its complement is a forest of size >=|W|-|K intersect W|>3c, so again d(K)>=|K intersect W|. Consequently

    3c >= e(H,V-H) = sum_K d(K)
       >= sum_K |K intersect W| = |W|-|W intersect H| > 3c,

a contradiction. This global charge allows eggs extending outside C; restricting eggs to C would incur an extra c boundary cost and lose the threshold-nine and threshold-ten results.

Algorithmic certificate: concentration is one bounded-cardinality MSO2 condition (forbid cheap cut with c+1 W-vertices on both shores). After the usual tw>=k immediate-YES gate, bounded-width MSO2 recognizes the cyclic-connectivity promise and chooses the inclusion-minimal nontrivial shore by quantifying individual vertex sets. Hence a certificate can be constructed uniformly FPT in k on the promised class, without enumerating all cyclic minimum cuts. Promise rejection does not imply NO.

## 4. Explicit size gap for c>=10

Use the Alon--Hoory--Linial irregular Moore bound M(g,d) for simple graphs of average degree d>=2 and girth >=g:

    M(2r,d)=2 sum_{i=0}^{r-1}(d-1)^i,
    M(2r+1,d)=1+d sum_{i=0}^{r-1}(d-1)^i.

Such a graph has at least M(g,d) vertices. See [Graphs and Combinatorics 18 (2002), 53--57](https://doi.org/10.1007/S003730200002). This bound is monotone in d. A cyclic c-shore C is connected with average degree 3-c/N, N=|C|. Connected cyclicity gives N>=c. If N=c it is a c-cycle (girth>=c). Otherwise cycle rank (N-c)/2+1>=2, so

    N >= ceil(3c/2)-1,    N = c mod 2,
    N >= M(c,3-c/N).                                          (1)

Exact rational iteration of (1) with upward parity rounding gives:

    c=10: 14 -> 18 -> 24 -> 32 -> 38 -> 42 > 40.
    c=11: 17 -> 25 -> 39 -> 55 > 44.
    c=12: 18 -> 28 -> 50 > 48.

Each arrow uses the preceding lower bound alone. For c>=13, (1) first gives N>=4c/3, hence average degree >=9/4. The four exact base inequalities

    M(13,9/4)>26, M(14,9/4)>28,
    M(13,5/2)>52, M(14,5/2)>56

imply M(c,9/4)>2c and M(c,5/2)>4c for all c>=13, using M(c+2,d)=(d-1)M(c,d)+2 and induction on each parity. Thus N>2c, average degree >5/2 and N>4c. The regular Moore bound also gives n>4c for every c>=10 (bases 10,11 and same recurrence). Section 3 proves A for c>=10.

### 4.1. The cyclic-nine gate: port-minimality and exact Moore-ball deficits

For c=9, (1) gives the parity-rounded chain 13 -> 17 -> 21 -> 25 -> 27 -> 29. Thus every nontrivial cyclic 9-shore has at least 29 vertices, so in particular the complement of an inclusion-minimal such shore has size >3c=27. It remains to prove that an inclusion-minimal nontrivial shore C has N>36. Suppose N<=35. It is odd, so N in {29,31,33,35}. The capacity-nine cyclic cut is a matching by Section 2; its nine boundary vertices are called ports. In the induced H=G[C] these have degree two, all other vertices degree three.

**Port-minimality.** No two ports are adjacent: moving their adjacent pair to the other shore changes the cut by zero (two old exterior edges, two new interior edges). The new C has N-2>9 vertices, so it is cyclic by the forest formula at capacity nine; the opposite shore still has a cycle and >9 vertices. This contradicts inclusion-minimality. Similarly no internal vertex is adjacent to three ports: moving it and its three port neighbors to the opposite shore changes capacity by zero (three old exterior edges, three new ones), and N-4>9 again gives a smaller nontrivial cyclic shore. Thus ports are independent and every internal vertex v has b(v)=0,1,2 port neighbors.

**Exact vertex ball identity.** In a simple graph of girth >=9 the nonbacktracking paths of length <=4 from any root lead to distinct endpoints. Relative to the full cubic rooted tree of radius four (46 vertices), a degree-two root lacks 15 descendants; a degree-two vertex at depth j=1,2,3 lacks 7,3,1 descendants respectively. These missing branches are disjoint, since they are the absent child subtrees rooted at actual vertices. If p_j(v) counts ports at distance j from v, then the exact deficit in its radius-four ball is

    L(v)=15*1_(v port)+7 p_1(v)+3 p_2(v)+p_3(v) >=46-N.        (2)

Each port has exactly two vertices at distance one and four at distance two (ports independent), at most eight at distance three. Summing (2) over all roots and interchanging root/port roles gives N(46-N)<=9(15+14+12+8)=441. This rules out N=29 and 31 (493 and 465 respectively).

**A stronger charge on port-free roots.** Delete all ports to obtain J on the internal vertices. Write R={b=2}, x=|R|, P={b>=1}, Q={b=0}, q=|Q|=N-27+x, since there are 18 port incidences. In J every v has degree 3-b(v). Let e be the number of J-edges within P and t within Q. Let r_Q,r_P,r_R count the incidences at vertices of R whose unique J-edge leads to Q, to P-R, or to R respectively; r_Q+r_P+r_R=x. Put a(v)=sum_{u in N_J(v)} b(u). For v in Q, p_1(v)=0, p_2(v)=a(v), p_3(v)=sum_{u in N_J(v)} a(u): all paths to a port of length two or three use only J until their final edge, and no path returns through v because b(v)=0. Thus

    sum_{v in Q} L(v)
      =3 sum_{v in Q} a(v) + sum_{u in V(J)} d_Q(u) a(u),     (3)

where d_Q(u) is the number of J-neighbors in Q. The number of P-Q edges is 3q-2t and 2e=36-3x-3q+2t by summing degrees on P. Therefore sum_Q a=3q-2t+r_Q. For u in Q, a(u)=3-d_Q(u)+r(u), with r(u) the number of R neighbors. Since d_Q(3-d_Q)<=2d_Q and d_Q<=2 whenever r(u)>0,

    sum_{u in Q} d_Q(u)a(u) <=4t+2r_Q.

For u in P-R (b=1), degree_J=2, so the summand vanishes unless it has one Q and one P neighbor, when it is the b-value of the P neighbor. The total is bounded by the number 2e-r_P-r_R of P-R incidences on P-P edges plus r_P for the extra b=2 weight. For u in R (degree_J=1) the summand is always zero. Consequently sum_{u in P} d_Q(u)a(u)<=2e-r_R. Substituting these into (3),

    q(46-N) <= sum_Q L
      <=3(3q-2t+r_Q)+4t+2r_Q+2e-r_R
      =6q+36-3x+5r_Q-r_R <=6q+36+2x.

Equivalently (40-N)(N-27+x)<=36+2x. At N=33 this would give 42+7x<=36+2x; at N=35 it gives 40+5x<=36+2x. Both impossible for x>=0. Hence N>=37, as desired. This argument uses the minimality of the shore, not merely the average degree of an arbitrary cyclic fragment.

Finally regular Moore gives n>=46>36. If no nontrivial cyclic 9-cut exists, W=V works; otherwise the minimal shore now has |C|>=37 and |D|>=29>27, so Section 3 applies. This completes A for c=9 as well. The same proof covers girth above nine. The exact all-root/Q-root deficit identities and inequalities have also been independently evaluated on four girth>=9 subdivisions of the explicit girth-eight graph (Section 6), including b=2 ports, with all assertions passing.

## 5. Strict threshold and cage exceptions

If lambda_c>=k, each cheap cut (<k) has a forest shore of size <=k-3. All connected (k-2)-vertex sets thus have egg-cut >=k. If a hitter H of size <=k-1 exists, enlarge to exactly k-1 (girth>=k ensures n>=k). Components of G-H have size <=k-3 and are forests since girth>=k. With N=n-k+1 and t components,

    N+2t<=3(k-1),    t>=N/(k-3),
    hence N<=3(k-3), n<=4k-10.

Equality requires H independent and exactly three tree components each of size k-3. The cubic Moore bound gives n>4k-10 for k>=7 (bases 7,8); k=4 is immediate. At k=5 only n=10 can be NO, at k=6 only n=14. The unique cubic Moore cages at these orders and girths are Petersen and Heawood (classical uniqueness, e.g. N. Biggs, [Constructions for cubic graphs with large girth](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v5i1a1), EJC 5 (1998), A1). Alternatively the k=5 equality hitter forces the three residual edge components to realize the three distinct perfect matchings on the four independent deleted vertices (no 4-cycle), forcing Petersen. For g=6,n=14, the edge-rooted Moore trees exhaust the graph, and all leaf-leaf edges run between the trees (same-tree edges yield cycles <=5). Thus it is bipartite, with seven vertices on each side and a Steiner triple system on seven points, the Fano plane.

Petersen is cyclically 5-connected: the smaller cyclic shore has exactly five vertices and must be a chordless pentagon. In its Kneser representation by 2-subsets of a 5-set delete the four pairs containing one fixed element. The remaining graph is three disjoint edges, each a cheap shore of size two at threshold five. Heawood is cyclically 6-connected: the smaller cyclic shore has six or seven vertices, cannot contain two independent cycles by Section 2, and has capacity at least six. In its point/line incidence representation delete one line and the four points not incident to it, leaving three disjoint 3-vertex paths, each of capacity five. At either threshold no order-k scramble can contain an egg wholly inside a cheap shore of size <k: otherwise every egg must meet that shore (or the cheap cut separates them), making it a hitter. Therefore these deletions hit every potential order-k witness. The strict size criterion one threshold below yields sn=4 and sn=5. This proves B.

## 6. Super-cyclic threshold and the 30-vertex exception

With the promise in C every cheap cut (<=c) has a shore of size <=c. All connected (c+1)-vertex sets are compatible. A hitter H of size c leaves components of size <=c; by girth>=c these are trees or chordless c-cycles. With N=n-c and t tree components, total deletion boundary N+2t<=3c, so n<=4c. For c>=9 regular Moore gives n>4c (bases 9,10), impossible.

At c=8, n>=30 by Moore and n is even. At n=32 all residual components are cyclic, exactly three 8-cycles, and H is independent. A deleted vertex has at most one neighbor in any 8-cycle (shorter arc plus its two incident edges would give cycle <=6), hence one in each. Each cycle gives a cyclic ordering of the eight H labels. If two labels are adjacent in one ordering their distance in every other ordering must be >=3, because paths through those two regions make a cycle of length 4 plus the two distances. For a fixed label its two neighbors in each of the three orderings are six distinct labels. The four neighbors from the other two orderings would all need distance >=3 in the first ordering, which offers only three labels. Impossible.

At n=30 N=22, t<=1, residual sizes <=8 force exactly two 8-cycles and one six-vertex tree. H is independent; every H vertex has one neighbor on each cycle and one in the tree. Think of H as terminal leaves added to the six-tree, whose internal degrees then are all three. Two terminals with the same tree neighbor have tree distance two, hence are opposite in BOTH cyclic orderings (distance >=4). If a leaf of the six-tree is adjacent to a degree-two vertex, the terminal at that degree-two vertex has tree distance three from each of the opposite terminals, forcing distance >=3 from both in an 8-cycle, impossible. Every six-vertex subcubic tree except the double-star (two adjacent degree-three vertices each supporting two leaves) has a leaf adjacent to a degree-two vertex: with no degree-three vertex it is a path, with one there are three arms with at least one degree-two vertex, with two all others are leaves.

Label sibling pairs 01,23 on one center and 45,67 on the other. The sibling pairs are opposite; labels at different leaves on the same center have tree distance four and must be at cyclic distance >=2. Thus the center groups occupy alternating positions and the two pairs within each group alternate within that parity. Relabeling by tree automorphisms and reversing a cycle gives first ordering (0,4,2,6,1,5,3,7). Every adjacency must have cyclic distance >=3 in the second. Since opposite-parity labels have distances 1 or 3, the second cycle's edges must be the complement within K_(4,4) of the first cycle. This complement is the single cycle (0,5,2,7,1,4,3,6). This proves uniqueness of the possible graph with a hitter.

Explicitly take cycles on vertices 8..15 and 16..23; each position i is adjacent to H label at position i in the corresponding ordering. Tree on 24..29 has edges 24-25,25-26,25-27,24-28,24-29 and terminal neighbors 26,26,27,27,28,28,29,29 respectively. The graph has girth eight: a cycle not internal to a region traverses terminal-to-terminal paths in distinct consecutive regions. Two terminals give length >=8 by the tree/cycle and cycle/cycle distances. Three terminals require all three regions, with path lengths >=2,3,3; four or more terminals require at least two edges per segment. Internal 8-cycles exist. It is cubic and connected. The exact Moore arithmetic for 8<=s<=15, 1<=d<=8, s=d mod 2 gives M(8,3-d/s)>s except (s,d)=(8,8). Any cyclic cut <=8 has a smaller shore in that range, so only this exceptional pair is possible. Hence lambda_c>=8 and the super-cyclic promise holds. Equality n=30 in the cubic Moore bound identifies it with the classical Tutte-Coxeter cage (or take the explicit graph as definition here).

Deleting H gives two 8-cycles and one six-tree, each a cheap shore of size <9. By the forbidden-small-shore argument this is a universal order-nine hitter, so sn<=8. B at k=8 gives sn>=8. This proves C.

## 7. Evidence, literature and frontier

[Exact standard-library diagnostic](../sims/cyclic_anchor_agent24.py), executed 2026-12-03, verifies all rational bases and iteration chains, exact cyclic-nine deficit inequalities and four structural ball regressions, 30-vertex finite Moore exclusion, girths and explicit universal hitters; enumerates 25 and 77 cheap unordered cuts for Petersen and Heawood. PASS. An auxiliary local Gray-code enumeration of all 2^29-1 unordered nontrivial cuts in the explicit 30-vertex graph independently gave 90 capacity-eight shores of size eight, all other cuts <=8 with smaller shore size <=6; the analytic Moore screen suffices.

The ordinary uniform scramble formula is prior work, Cenek et al., [Uniform scrambles on graphs](https://arxiv.org/abs/2108.09821), Theorem 3.1. New scope here: minimal nontrivial cyclic-shore concentration and global hitting charge, explicit cyclic-connectivity-nine consequence including arbitrary nontrivial cyclic cuts, and sharp restricted cage classification. Known general girth/treewidth lower bounds (Chandran--Subramanian, [Girth and treewidth](https://doi.org/10.1016/j.jctb.2004.05.001), JCTB 93 (2005), 23--32) already imply exponential-in-girth asymptotic lower bounds; no asymptotic novelty over those is claimed. Scoped literature search did not identify this explicit anchor theorem or exact super-cyclic threshold classification; not comprehensive priority clearance. No original verified count change. The earlier cyclic-nine gap is closed by Section 4.1. General FPT, unrestricted fixed-six, and cyclic-eight with nontrivial minimum cyclic cuts (beyond the super-cyclic class) remain open here. [Cyclic-eight tree expansions](cyclic-eight-tree-agent24.md) now give unbounded sharp exceptions with nontrivial minimum cyclic cuts (sn=8), so the c>=9 implication cannot be extended to c=8. [Polynomial cyclic-boundary decision](cyclic-boundary-agent24.md) now gives a complete polynomial algorithm for all cyclically 8-connected cubic graphs at threshold nine, and all subcubic graphs on the cyclic-connectivity boundary. A graph-theoretic classification of all cyclic-eight NO graphs is not asserted. Next gate: extend beyond k<=lambda_cyc+1.
