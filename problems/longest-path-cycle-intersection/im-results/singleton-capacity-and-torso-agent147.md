# Uniform singleton connectivity and heavy-cycle obstructions

**Author-level working proof, Agent 147.** This is a new unbounded consequence of the existing parallel-copy separation lemma. It is not a solution of Zhan's conjecture, and its author subprocesses are not separate persistent reviewers. The claims below apply to the actual globally longest path/cycle setting, with the precise artificial-edge exception retained.

## 1. Setting and exact capacities

Let G be a finite simple k-vertex-connected graph, k >= 2. Let P be a globally longest simple path and C a globally longest simple cycle, and suppose

    t = |V(P) intersect V(C)| >= 3,  r = k-t > 0.

Write S=V(P) intersect V(C), p=|E(P)|, c=|E(C)|, and H=G-S. Thus H is r-vertex-connected. Also p >= c-1 and c >= k+1. For the latter elementary bound, a longest-path endpoint has all of its at least k neighbors on the path; its farthest neighbor closes a cycle with at least k+1 vertices.

Use the existing weighted track model: close P by one artificial edge F of weight c-p, color the resulting tour red and C blue, and split both tours at the t sites S. Both tours weigh c, and every simple cycle in the augmented multigraph weighs at most c. Tracks with the same unordered site endpoints form a double group, one of each color; their weights are equal by switching the two parallel copies. Other groups are singleton groups. The group graph is simple; it records one edge for a group rather than both copies.

Let d be the number of double groups, D their total weight, and s=t-d. There are exactly s red singleton groups and s blue singleton groups, and exactly m=2t-d groups altogether. Write R and B for the sets of red and blue singleton groups. Every double weight is at least one, since its blue copy is ordinary. Define the actual singleton-interior sets X_R, X_B and their disjoint union X. For a singleton group e let a_e be the number of interior vertices of its actual track.

The exact capacities are

    a_e = w_e-1                                 (ordinary singleton),
    a_F = w_F-1+(p-c+1)                          (F is a red singleton).

Indeed, if the two real tails in the F-track have ell_F edges in total, their number of interior vertices is ell_F, and w_F=ell_F+c-p. All a_e are nonnegative integers. The F-single weight itself can be negative, and an occupied F-single need not have weight at least two.

The exact color totals are

    |X_B| = c-D-s,
    |X_R| = c-D-s + (p-c+1)  if F is a singleton,
    |X_R| = c-D-s             if F is in a double group.

In particular the red correction is nonnegative. It is not valid to infer a lower bound on c-D-s merely from a lower bound on |X_R| when F is a singleton; the blue equality is the relevant exact identity.

### Dependency: parallel-copy separation

We use the uniform lemma of Agent25, `im-results/seven-site-chain-agent25.md`, section 2: neither H-X_R nor H-X_B has a path between the interiors of the two copies of any double group. Its proof is independent of the number of sites. Choose a shortest violating path, switch every other met double group to its unvisited copy in the appropriate tour, and use the two complementary endpoint-fragment choices. They give two simple cycles whose total weight is 2c plus twice the positive connector length. The weighted cycle upper bound gives a contradiction. This also handles a track containing F; its fragments partition its complete weight, even though its real interior may have two components.

## 2. Uniform capacity theorem: no occupied-double hypothesis

**Theorem 1.** In every counterexample in the setting above,

    |X_R| >= r,  |X_B| >= r,
    c-D-s >= r,
    D-d <= c-k.

**Proof.** If some double group has weight at least two, both copies have interior vertices. This includes a possible F-copy, because an unoccupied F-track has weight c-p <= 1. Choose one interior vertex on each copy. By parallel-copy separation, X_R and X_B are separately vertex separators between those vertices in the r-connected graph H, so both have at least r vertices.

If no double group has weight at least two, every double weight is exactly one, so D=d. The exact blue formula gives |X_B|=c-t >= k+1-t=r+1. The red formula gives |X_R| >= c-t >= r+1. This covers the previously exceptional all-unit-double branch, including an occupied F-double of weight one.

The exact blue formula now gives c-D-s >= r in both cases. Since s=t-d and r=k-t, rearrangement gives D-d <= c-k. QED.

**Corollary 1.** There are r pairwise vertex-disjoint opposite-color singleton chain connectors, without any condition that a double group be occupied.

**Proof.** Apply the set-to-set form of vertex Menger to X_R,X_B in H, using their sizes at least r. Take r disjoint paths. On each, retain the subpath between two consecutive singleton-interior visits of different colors. Its interior avoids every singleton interior and S. It cannot meet both copies of a double group, by the separation lemma. Therefore it is a valid chain connector as defined in Agent25, section 3. Trimming preserves pairwise vertex-disjointness, including all endpoints. QED.

The set-to-set use of Menger is justified directly by its separator version: a set of fewer than r vertices cannot separate the two terminal sets, because both retain a vertex and H remains connected after that deletion.

## 3. Every sound singleton compatibility graph inherits residual connectivity

A pair of distinct singleton groups is called an actual chain pair when a real path in H joins their interiors and has no singleton-interior vertex internally. The separation lemma makes every such path a valid chain connector, of either color pattern.

Let Gamma be any graph on all singleton groups which contains every actual chain pair. It may be a conservative graph computed only from necessary inequalities. For example, retain {e,f} only if all of Agent25's endpoint path-pair inequalities

    w_e+w_f+wt(U)+wt(V) <= 2c-2

hold for the appropriate deleted copies and both endpoint pairings. Actual chain pairs necessarily satisfy these inequalities. In using this example, the definition must retain every pair not rigorously ruled out; a numerical solver failure is not an exclusion certificate.

Form J on the actual vertices X: vertices of one singleton group form a clique, and two vertices in different groups are adjacent when their groups are adjacent in Gamma. Groups with zero capacity contribute no vertices.

**Theorem 2.** J is r-vertex-connected.

**Proof.** Theorem 1 gives |X| >= 2r >= r+1. Let Y be any subset of X with |Y|<r. Any two vertices u,v in X-Y are joined by a path in H-Y. Record its successive visits to X. Consecutive recorded vertices in the same group are adjacent in J; consecutive vertices in different groups define an actual chain pair and are also adjacent in J. This gives a walk from u to v in J-Y. Thus J-Y is connected for every such Y. No assertion that a singleton track remains connected after deletion is used; in particular, the F-track causes no exception. QED.

Equivalently, J contains the torso of H on X. The proof above establishes the required connectivity directly and does not rely on an unproved property of that terminology.

**Weighted separator consequence.** Restrict Gamma to its positive-capacity vertices. If deleting a set Z of groups separates two remaining nonempty sets of occupied groups, then

    sum_{e in Z} a_e >= r.

Otherwise deleting the actual singleton interiors of those groups would disconnect J after fewer than r vertex deletions. This strengthens the previously used unweighted connectivity of the singleton adjacency graph to quantitative cuts for all r.

**Local consequence.** If an occupied group e has an occupied nonneighbor, the sum of capacities of its neighbors in Gamma is at least r. This is obtained by deleting its neighboring groups. It is valid even when e is the F-singleton.

## 4. Capacitated Hall inequalities, for every partition

For a set K of singleton groups write a(K)=sum_{e in K} a_e, let L be its complementary set of singleton groups, and put

    q_K = min(r, a(K), a(L)).

**Theorem 3.** The bipartite graph consisting of Gamma-edges across K,L admits nonnegative integer edge multiplicities n_ef such that

    sum_{e in K,f in L} n_ef >= q_K,
    sum_f n_ef <= a_e for every e in K,
    sum_e n_ef <= a_f for every f in L.

**Proof.** If q_K=0 there is nothing to prove. Otherwise apply set-to-set Menger in H to the two actual interior unions; there are q_K disjoint paths because any smaller vertex separator leaves a vertex in each terminal set and has size less than r. On each path take two consecutive singleton visits from different sides of K,L. Each gives a Gamma-edge. Count these edges with multiplicity. Distinct connectors have distinct endpoint vertices, so each group is used at most its number of interior vertices. QED.

Consequently, for every A subset of K,

    q_K <= a(K\A) + a(N_Gamma(A) intersect L).       (H)

Indeed every selected connector either starts in K\A or ends in N_Gamma(A) intersect L, and the relevant endpoint vertices are all distinct. More generally, the sum of capacities of any vertex cover of the crossing graph is at least q_K. These inequalities are also sufficient for the *finite capacitated matching problem*, by the integral max-flow/min-cut theorem (or by replacing each vertex e with a_e copies and applying Hall). That finite sufficiency is not a claim that the corresponding connectors exist in the original graph G.

For K=R, L=B, Theorem 1 gives q_K=r, so (H) is the promised unconditional weighted red/blue Hall system. All other partitions supply additional necessary inequalities. The exact F correction is essential in any cover containing the F-singleton; using w_F-1 alone can give a negative alleged capacity and an invalid exclusion.

**One exact forbidden family.** An opposite-color singleton pair sharing a site is never a chain pair. If e=(a,b) is red and f=(a,d) is blue, choose U to be the blue tour minus f (a to d) and V the red tour minus e (b to a). They avoid the deleted singles, and their combined weight is 2c-w_e-w_f. The chain inequality would give 2c <= 2c-2. This prohibition can therefore be included in Gamma uniformly in t, without LP computation.

## 5. Heavy-group cycle obstruction

A group is heavy if w_e>1. This condition refers to weight, not occupation. In particular an occupied F-single of weight at most one is not heavy.

**Theorem 4.** If a simple cycle K in the underlying group graph contains every heavy group, and q>=3 is its number of edges, then

    r <= t-q,  equivalently k <= 2t-q.

Thus in a counterexample no Hamilton cycle of the site graph can contain all heavy groups.

**Proof.** Groups outside K have weight at most one, regardless of the possible sign of the F-single. The sum of weights over all distinct groups is 2c-D, because double groups were counted twice in the two tour weights. There are m=2t-d groups. The weighted cycle bound gives

    2c-D = wt(K) + sum_{e outside K} w_e
           <= c + m-q.

Hence c-D-s <= (m-q)-s = t-q. Theorem 1 bounds the left side below by r. QED.

The restriction to a simple cycle of the underlying group graph avoids counting one double group twice in a parallel two-cycle. Hamilton cycles have t>=3 edges and meet the stated condition.

### All-unit-double strengthening using circumference

Any genuine counterexample has C nonspanning: if C contains every vertex of G, its intersection with P is all of P and has at least k+1 vertices. Dirac's circumference theorem for 2-connected graphs therefore gives

    c >= 2 delta(G) >= 2k.

(The final manuscript must cite the precise primary theorem.)

If every double weight is one, D=d, the same computation gives the stronger upper bound

    c <= 2t-q,

which contradicts c>=2k>2t. Consequently the heavy-group support in the all-unit-double branch is not contained in any simple cycle of the group graph.

**Infinite-family consequence.** Suppose all double weights are one and the union of the singleton groups is one simple cycle (with arbitrary length, arbitrary common-path subdivisions, and any F placement). That cycle contains every heavy group, so this configuration is impossible for every t<k. Equivalently, its weight is 2(c-D), so c<=2D=2d<2k. This uniformly excludes the whole alternating-single-cycle core family, rather than only the seven-site B1 order. More generally, if the singleton graph is a union of disjoint cycles and all heavy singleton groups lie in one component, the same exclusion applies.

## 6. Scope and new obligations

These are uniform necessary conditions for an actual counterexample, not an all-t classification of the site orders. They remove the occupied-double assumption from the supply of r disjoint chain connectors and from the finite capacity system. They also show that all-unit-double configurations with cyclable heavy support cannot occur, and that every heavy-covering cycle in the general branch must omit at least r sites.

Useful next work is to test the complete weighted separator/Hall conditions against finite relaxed survivors, and to derive structural information from the required non-cyclability of heavy support. For the first unresolved boundary t=k-1, r=1, the red/blue matching condition alone gives only one compatible occupied pair; one should not claim it supplies an extra multiplicity gain at that boundary. The stronger circumference lower bound c>=2k is independent additional information.

## 7. Restoring the sites: a k-connected compatibility graph

The preceding singleton graph retained only the r=k-t connectivity left after deleting S. One can retain the sites themselves and obtain a stronger finite necessary condition at the first boundary r=1.

Put Y=S union X. Its size is at least t+2r=k+r>k. A torso path means a real path Q in G with distinct endpoints in Y and all its internal vertices outside Y. In particular its interior avoids all sites and all singleton interiors. Such a path meets at most one copy of each double group in its interior: otherwise its subpath between opposite-copy interior vertices contradicts parallel-copy separation, since it avoids S and both singleton sets. Copies of other double groups can therefore be chosen independently to avoid the internal vertices of Q.

There are three types of torso endpoint pairs, apart from two vertices of one singleton group (which we conservatively join unconditionally).

### 7.1 Two singleton endpoints

For two distinct singleton groups e,f, the existing chain path-pair inequalities hold. This is precisely the previous compatibility rule.

### 7.2 One site and one singleton endpoint

Let Q join a site v to an interior vertex x of a singleton track e=(a,b), with length ell>=1. Delete the one actual track e from the two-tour multigraph. For any simple site path U from a to v and any simple site path V from b to v in the remaining groups, including the zero-edge path when its endpoints coincide, the necessary inequality is

    w_e + wt(U) + wt(V) <= 2c-2ell <= 2c-2.       (S1)

**Proof.** Independently expand U and V using the copy of every double group that avoids Q. Form the two closed walks

    x -- e toward a -- a -- U -- v -- Q -- x,
    x -- e toward b -- b -- V -- v -- Q -- x.

Except for the elementary degeneracy below, these are simple augmented cycles. Their site paths are simple, their interiors avoid Q, the singleton endpoint track was deleted, and each endpoint fragment contains no other site. Their weights sum to w_e+wt(U)+wt(V)+2ell, even if an endpoint fragment or a site path contains F. Each uses F at most once: when e contains F it is absent from both site paths; otherwise a simple site path uses its group at most once. The cycle upper bound therefore gives (S1).

**Degeneracy.** A torso path can overlap an endpoint fragment of e only when Q is one ordinary real edge from v=a (or v=b) to x, the first interior vertex next to that site. Any longer overlap would have a singleton interior internally, forbidden by the definition of Q. In that case the relevant site path is the zero-edge path, and the closed walk traverses the same real edge twice. Its weight is exactly two, which is at most c, so the same upper-bound argument remains valid. If the fragment is instead the artificial edge F and Q is a parallel real edge, they are distinct edges of the augmented multigraph; the resulting two-cycle has weight at most two because w(F)<=1. Thus the possible degenerate cases do not remove or weaken (S1).

### 7.3 Two site endpoints

Let Q join distinct sites v,w and have length ell>=1. For every simple site path U from v to w in the whole group graph,

    wt(U) <= c-ell <= c-1.                       (S2)

**Proof.** Expand U using copies of double groups avoiding Q. No singleton interior meets the interior of Q. Thus U and Q form a simple augmented cycle unless they are the same one-edge ordinary real path. In that exception their combined weight is two, again at most c. If U is an artificial F edge parallel to the real Q, the two distinct edges have combined weight at most two. These cases prove wt(U)+ell<=c uniformly. QED.

The graph has at least c>=k+1>=3 cycle vertices, so every use of the bound two<=c is justified. No positivity assumption on the full F-track weight is required.

### 7.4 Finite compatibility construction

Build a graph Gamma-plus whose nodes are the individual t sites and the singleton groups. The following are conservative compatibility conditions; retaining further edges is harmless, while removing an edge needs an exact proof of violation.

- Between two singleton groups, retain every pair not ruled out by the existing chain inequalities.
- Between a site v and a singleton group e, retain every pair not ruled out by any (S1) inequality.
- Between two distinct sites v,w, retain every pair not ruled out by any (S2) inequality.

Expand each singleton-group node into a clique on its a_e actual interior vertices and each site node into its one actual site vertex. Join corresponding parts completely whenever Gamma-plus contains the pair. Call the resulting graph J-plus. As before, zero-capacity groups contribute no vertices.

**Theorem 5.** J-plus is k-vertex-connected.

**Proof.** It has |Y|>=k+1 vertices. Let Z be any subset of Y of size less than k. Any two vertices in Y-Z are joined by a path in G-Z. Its consecutive visits to Y form torso paths. If consecutive vertices are in the same singleton group, they are joined by the clique edge; otherwise the relevant compatibility condition (existing chain, S1 or S2) holds by the proofs above, so the corresponding edge is present in J-plus. The sequence of visits is a walk in J-plus-Z. Thus J-plus-Z is connected. QED.

This is a full-k condition, not merely the old r condition with the sites silently removed. It applies to every actual longest path/cycle counterexample, independently of whether a double group is occupied.

### 7.5 Explicit numerical consequences

Every vertex of a k-connected graph on at least k+1 vertices has at least k neighbors. Hence for every site v,

    deg_sites(v) + sum_{e compatible with v} a_e >= k.    (D1)

Since deg_sites(v)<=t-1, its compatible singleton capacity is at least r+1. This is stronger than the global color capacity r and can exclude a first-boundary r=1 configuration when a site has at most one compatible singleton-interior vertex.

For every occupied singleton group e,

    a_e-1 + deg_sites(e) + sum_{f compatible with e} a_f >= k.    (D2)

Here deg_sites(e) counts compatible site nodes, and the sum runs over other singleton groups. The a_e-1 term is the exact number of neighbors inside the conservative clique.

More generally, any set of site/group nodes whose removal separates two positive-capacity portions of Gamma-plus must have total capacity at least k, where site capacity is one and singleton capacity is a_e. For any partition, the capacitated crossing-matching lower bound is min(k, capacity of either side), with the same direct Menger/Hall proof as Theorem 3.

The unknown length difference p-c+1 appears only in the capacity of an F-single. A numerical relaxation may safely give that node unbounded capacity and still use cuts avoiding it; it must not replace its capacity by w_F-1. No finite exclusion is asserted here without explicit weights/cases and exact certificates.

## 8. Exact exclusion of an unbounded eight-site family

The new site rows exclude a concrete unbounded family remaining in the earlier weighted cycle/chain relaxation. The proof does not depend on a numerical LP verdict or on the claim that the earlier relaxation accepts it. It excludes the literal family directly.

Take t=8, red order 01234567 and blue order 01235476, and let F lie in the red singleton group 56. For any integer h>=0, prescribe:

| Group | 01 | 06 | 07 | 12 | 23 | 34 | 35 | 45 | 47 | 56 | 67 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Weight | h+5 | h+2 | h+3 | 1 | 5 | 3 | 2 | 1 | 1 | -1 | 1 |

Both tours weigh c=2h+18. The singleton groups are 06,07,34,35,47,56. Group 35 has exactly one interior vertex z, while 47 has none. Initially 56 may have arbitrarily many real interior vertices; weight -1 does not imply emptiness.

**Theorem 6.** This family cannot arise from a longest path/cycle counterexample with k>=9. More strongly, if it arises from this weighted model and G-S is connected, then the explicit six vertices {0,1,2,3,4,z} separate sites 5 and 6. Hence the graph has vertex-connectivity at most six.

### Step 1: the artificial track is genuinely empty

For every other singleton e, these two simple site paths avoid e and 56 and have the appropriate opposite endpoint pairing. A word records the successive sites. Every row satisfies w_e+w_56+wt(U)+wt(V)=4h+36=2c.

| Other singleton e | U | V |
| --- | --- | --- |
| 06 | 0123476 | 67012345 |
| 07 | 0123476 | 76012345 |
| 34 | 32106745 | 45321076 |
| 35 | 32106745 | 54321076 |
| 47 | 4321076 | 7012345 |

The chain bound requires at most 2c-2, so 56 has no actual chain pair with any other singleton. Other occupied singletons exist since w_06=h+2>=2. If 56 had an interior vertex, a real path in connected G-S from it to another singleton would have a first transition between 56 and a different singleton group. That transition is a forbidden chain pair. This works even if the two F-tails are disconnected. Therefore 56 has capacity zero. It also follows that p=c+1, but the separator proof below does not invoke a separate detour-gap theorem.

### Step 2: only six possible terminal neighbors of site 5

With e deleted, the following paths start at its two endpoints and end at 5; every row satisfies w_e+wt(U)+wt(V)=4h+36=2c.

| Singleton e | U | V |
| --- | --- | --- |
| 06 | 012345 | 67012345 |
| 07 | 012345 | 76012345 |
| 34 | 32106745 | 4701235 |

Thus (S1) forbids site 5 from having a torso edge to the interiors of 06,07,34. Groups 47 and 56 have no interior vertices. Group 35 contributes only z.

The path 54321076 from 5 to 6 weighs 2h+19=c+1, and 54321067 from 5 to 7 weighs 2h+18=c. Both violate c-1 in (S2). Hence the only possible neighbors of 5 in the torso on Y=S union X lie among {0,1,2,3,4,z}.

### Step 3: a literal six-vertex separator

Delete Z={0,1,2,3,4,z}. If a real path from 5 to 6 remained in G-Z, choose it simple and take its first subsequent visit to Y. Its initial segment is a torso path starting at 5, so its next terminal vertex must be among those six possible neighbors. All were deleted. Contradiction. Both 5 and 6 remain, so Z is an actual separator of size six.

Double-track interiors and vertices outside P union C do not evade this argument: the initial segment may pass through them, and (S1)/(S2) were proved for precisely those paths using unused parallel copies.

### Exact finite certificate, universal parameter

`site_torso_family147.py` uses only Python integers and the standard library. It checks all ten literal paths/pairs for distinct vertices, endpoint pairing and surviving track groups, then computes each weight as an affine pair (coefficient of h, constant). Thus its certificate covers every integer h>=0 simultaneously. It performs no parameter sweep and trusts no numerical optimization verdict. The graph-to-torso and separator arguments remain analytic.

Observed replay:

    PASS: exact affine identities for 5 F-isolation, 3 site-single and 2 site-site exclusions; all literal paths simple and available; site-5 compatibility degree <=6 for every integer q>=0.

The script calls the family parameter q. This is an exact structural exclusion of one infinite relaxed family, not a proof for every weighting of order 01235476, all k=9 graphs, or the general conjecture.

## 9. An endpoint-aware disjunction for the F-track

Use the separately proved Agent147 detour-gap theorem p-c>=r+1 for t<k.

**Theorem 7.** Every counterexample satisfies at least one of these alternatives:

1. w_F<=-(r+1).
2. There is a group g different from the F group with w_g>=2 such that, after deleting the actual F-track and one actual track of g, every simple endpoint path pair satisfies

       w_F+w_g+wt(U)+wt(V) <= 2c-2.               (F)

There is no lower bound w_F>=2 in alternative 2, even if the F group is doubled.

**Proof.** An empty F-track is just the artificial edge, so w_F=c-p<=-(r+1). If it is occupied, another occupied track exists because C has c>t vertices and every blue interior is in a different actual track from the red F-track. In connected H=G-S, choose a shortest real path Q between an F interior and an interior vertex of any other track, minimizing over all endpoint/track choices. Its interior avoids every track interior: a return to F shortens the beginning, and a visit to any other track shortens the end.

Its other endpoint cannot lie in the blue copy of the same double group, since Q would then contradict parallel-copy separation. It belongs to a distinct group g and an ordinary occupied track, so w_g>=2. The two-cycle endpoint-fragment argument gives (F) for every path pair after deleting the two actual endpoint tracks. Q has positive integer length. QED.

For a doubled F group, the ordinary blue copy gives w_F>=1, ruling out alternative 1. Thus even a red F-copy of weight one is necessarily occupied in a counterexample and must satisfy alternative 2. A low-weight double branch does not justify treating that F-copy as unoccupied.

For finite work, (F) uses the full available-track mask after deleting the two specified copies, not entire doubled groups. Q avoids every track interior internally. This differs from the restricted-mask connector for a partition having several nonparallel switch blocks.

## 10. The full copy-by-copy torso

One can retain all individual track interiors, instead of only singleton interiors, and distinguish red and blue copies of a double group. Let Y_all=V(P) union V(C). For every actual track i form a node with capacity equal to its number of interior vertices: w_i-1 for an ordinary track, w_F+(p-c) for the actual red F-track. The t sites have capacity one. A red F-copy of a double group keeps its exceptional capacity; its blue counterpart has the ordinary capacity w_F-1.

Every consecutive-terminal path in G relative to Y_all has its interior outside all tracks and sites. Consequently the following conservative compatibility rules hold:

- Site-to-track: (S1), deleting only the actual endpoint copy. If the group is doubled, its counterpart remains available.
- Distinct endpoint groups: the ordinary endpoint path-pair inequality, deleting the two actual endpoint copies.
- Opposite copies of the same double group: no compatibility edge, by parallel-copy separation.
- Site-to-site: (S2).
- Vertices within one actual track: they may safely be joined into a conservative clique.

Expanding these nodes by their exact capacities produces a supergraph of the torso of G on Y_all and is therefore k-vertex-connected. The order condition is automatic because Y_all contains C and c>=k+1. The proof is the same literal projection after every deletion of fewer than k vertices as Theorem 5. Here no switching is needed to avoid a torso path's internal vertices: they avoid all retained tracks by definition.

This gives degree and weighted-separator inequalities also at the individual interiors of occupied double copies. It is an additional necessary condition, not an assertion that a compatible abstract weighted graph is realizable by an actual counterexample.

**Distinguished endpoint refinement.** Mark either actual endpoint v of the detour P, whether it is a site or an interior vertex of the F-track. Every neighbor of v in G lies in P, by global maximality. A torso path from v relative to Y_all cannot have length greater than one: its first step would be an internal vertex outside Y_all and hence outside P, contradicting that fact. Therefore each actual torso edge incident with v is an actual edge of G to a vertex of P. In a conservative full torso one may forbid v from being adjacent to every blue-track interior vertex. This restriction applies only to the actual distinguished endpoint vertices, not to all vertices in the F-track.

**Finite scope.** Full-copy torso conditions are strictly necessary; they have not closed every eight-site order. In particular consider red order 01234567, blue order 01236745, with weights on groups

    (01,05,07,12,23,34,36,45,47,56,67)
       = (h+5,h+5,h+5,1,2,2,2,1,1,1,1).

Both tours weigh 2h+18. This family should not be called a counterexample: its abstract inequalities do not construct any graph, and the original ordinary connector relaxation omits actual-endpoint conditions. At h=1, the conservative full-copy torso test with the F-node granted unbounded capacity leaves no separator of weight below nine for F in groups 01,23,34 or 07. This is a finite diagnostic about that necessary-condition relaxation only. The unit F placements 12,45,56,67 fail the endpoint-aware F occupancy gate: their red F-copy has no compatible occupied partner, so it would be empty, contrary to its positive weight and the detour gap. No universal-in-h acceptance or complete classification of this order is asserted.

## 11. Empty-tail endpoint restrictions

**Theorem 8 (empty-F endpoint gate).** If the actual F-track has no interior vertices, every blue track incident with either endpoint site of that track has weight one.

**Proof.** Write the F-track from site a along one real tail to the first endpoint x of P, then across F to the other endpoint y, then along the other real tail to site b. Empty interior means x=a and y=b. If an incident blue track at a had weight at least two, its first interior vertex z would lie outside P, because every common vertex of P and C is already a site. The real edge az would extend P at endpoint a, a contradiction. The same argument applies at b. Ordinary blue weights are positive integers, so all these incident weights equal one. QED.

Consequently a finite empty-F branch may impose both

    w_F <= -(r+1),
    w_g <= 1 for every blue group g incident with a or b.

The first inequality uses the separate detour-gap theorem; the incident-blue restrictions use only global longestness of P. They remain valid even if the group containing F is doubled, although that branch is already impossible in a counterexample because its blue copy would force w_F>=1.

There is a useful one-sided version. If only the a-tail is empty, the site a itself is an endpoint of P, so both blue tracks incident with a have weight one. No such restriction follows at b unless its tail is also empty. A finite refinement can branch on whether each of the two real F-tails is empty; it must not silently apply the endpoint restriction to an attachment site beyond a nonempty tail.

For the family in Section 8, Step 1 already gives a direct independent contradiction: F56 is empty, so site 5 is an endpoint of P, but the incident blue track 35 has weight two. Its unique interior vertex extends P. The six-vertex separator proof remains a separate structural certificate and does not rely on this endpoint argument.

## 12. Coordinate bounds and suffix separators for the two real F-tails

This refinement is joint work within the same persistent Agent147 identity. It replaces the conservative clique on the whole F-track by the geometry of its two real tails. No copy of F is treated as an ordinary positive-length edge.

Orient the F-track from site a to site b. Its two real tails have lengths alpha and beta: the a-tail consists of alpha edges from a to the first actual endpoint of P, and the b-tail consists of beta edges from b to the other endpoint. The actual interior capacities are alpha and beta, and

    alpha+beta = w_F+(p-c).

An interior vertex on the a-tail has its positive integer coordinate i equal to its real distance from a, with 1<=i<=alpha. The corresponding coordinate on the b-tail is positive as well. Let an ordinary actual track g=(u,v) have weight w_g and interior coordinate z measured from u, so 1<=z<=w_g-1.

All paths Q below have endpoints in Y_all=V(P) union V(C), positive real length ell, and internal vertices outside Y_all. They therefore avoid every actual track internally. Site paths are expanded after deleting exactly the specified actual copies; a surviving opposite copy of a doubled group is available.

### 12.1 Individual real-cycle bounds

For a Q from the a-tail vertex of coordinate i to site v, every simple site path U from a to v after deleting the red F-track gives

    i + wt(U) + ell <= c.                        (T1)

For a Q from that tail vertex to an interior vertex of an ordinary actual track g=(u,v), delete the red F-track and the chosen actual copy g. For every simple site path U from a to u and V from a to v in the remaining tracks,

    i + z       + wt(U) + ell <= c,
    i + (w_g-z) + wt(V) + ell <= c.              (T2)

These are individual inequalities, not only their sum. Each is the weight of the real cycle consisting of the a-tail fragment, one endpoint fragment of g, the site path and Q. In (T1), if v=a and Q is the same first ordinary edge as the tail fragment, the closed walk is a doubled edge of weight two, bounded by c. All other cases are simple real cycles. The actual endpoint copies have been deleted, so the expanded site paths cannot revisit either endpoint fragment.

If Q joins the two different F-tails at coordinates i and z, every simple a-to-b site path U after deleting the actual red F-track gives

    i+z+wt(U)+ell <= c.                          (T3)

In particular the real remainder of the red tour has weight c-w_F, giving

    i+z+1 <= w_F.                               (T4)

Thus opposite tails have no torso edge when w_F<=2. This removes edges that the earlier conservative F-clique retained.

If the F group is doubled, a Q from either F-tail to the opposite blue copy is forbidden by parallel-copy separation. These vertices must not be added as potential neighbors in the following boundary calculation.

### 12.2 Exact suffix windows

Fix j>=0. Suppose alpha>j and consider the nonempty suffix of the a-tail consisting of coordinates i>=j+1. Delete its first j vertices. Define M_a(v) to be the maximum weight of a simple a-to-v site path after deleting the actual red F-track; the zero-edge path has weight zero when v=a.

For an ordinary actual track g=(u,v), define M_a^g(u) and M_a^g(v) using simple site paths after deleting both the red F-track and the chosen actual copy g. These maxima exist: if g is red the intact blue tour is connected, and if g is blue the red tour with F deleted is a spanning site path.

By (T1), a site can be a torso neighbor of the suffix only if

    M_a(v) <= c-j-2.                            (W1)

By the two separate inequalities (T2), the only possible neighbor coordinates on g belong to the integer interval

    max(1, w_g-c+j+2+M_a^g(v))
        <= z <=
    min(w_g-1, c-j-2-M_a^g(u)).                 (W2)

If the lower endpoint exceeds the upper endpoint, this track contributes no boundary vertices. The formula applies to each ordinary copy separately, including the two different copies of an ordinary doubled group. The opposite blue copy of the F group contributes zero by separation.

By (T4), the only possible neighbor vertices on the other F-tail have coordinates at most

    max(0,w_F-j-2).                             (W3)

Thus they form a prefix of size at most min(beta,max(0,w_F-j-2)). One need not delete that entire potentially unbounded tail.

Let N_a(j) be the number of sites satisfying (W1), and let W_a^g(j) be the number of integers in (W2). Put

    B_a(j) = j + N_a(j) + sum_g W_a^g(j)
                 + min(beta,max(0,w_F-j-2)),    (SB)

where the sum is over ordinary actual tracks other than the forbidden opposite F copy. A safe version replaces the last minimum by max(0,w_F-j-2), eliminating beta entirely.

**Theorem 9 (uniform suffix-separator bound).** If alpha>j, then B_a(j)>=k. Consequently any correctly computed upper bound B_a(j)<k proves alpha<=j. The same assertion holds with the two F-tails interchanged.

**Proof.** Delete the first j vertices of the a-tail, the sites in (W1), the ordinary-track vertices in (W2), and the opposite-tail prefix in (W3). These sets are disjoint, and their total size is at most B_a(j). Every torso edge from the remaining a-tail suffix to a different part of Y_all meets one of these deleted sets by (T1)--(T4) and parallel-copy separation. Edges staying inside the same suffix cause no problem; an edge to its deleted prefix cannot survive.

If B_a(j)<k, at least one vertex of C survives, because c>=k+1 and the suffix contains no C vertex. A real path from the nonempty suffix to that surviving C vertex would project through consecutive visits to Y_all and eventually have a surviving torso edge leaving the suffix. This is impossible. The deleted vertices therefore separate G with fewer than k vertices, contradicting k-connectivity. QED.

The theorem gives a concrete finite alternative to assigning the F-track infinite capacity. It uses actual positions on ordinary tracks and the bounded prefix of the opposite tail. Merely summing two endpoint-fragment cycle inequalities can miss an empty window in (W2), even when their sum passes.

### 12.3 A second unbounded family: two more F placements excluded

Consider again the second family from Section 10, for every integer h>=0:

| Group | 01 | 05 | 07 | 12 | 23 | 34 | 36 | 45 | 47 | 56 | 67 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Weight | h+5 | h+5 | h+5 | 1 | 2 | 2 | 2 | 1 | 1 | 1 | 1 |

The red order is 01234567, the blue order is 01236745, and c=2h+18. The following literal suffix bounds are universal in h:

| F group | Tail attachment | Deleted prefix j | Possible site boundary | Ordinary track boundary | Opposite tail boundary | Cut size |
| --- | --- | --- | --- | --- | --- | --- |
| 23 | 2 | 0 | {0,2,3,4,6} | empty | empty | 5 |
| 34 | 3 | 1 | {0,1,3,5,7} | empty | empty | 6 |
| 34 | 4 | 0 | {0,2,3,4,6} | empty | empty | 5 |

For completeness, these are the site paths excluding all sites outside the stated boundary. Their weights are c-j-1, and each survives deletion of the actual red F-track.

| F, attachment, j | Forbidden site | Simple path |
| --- | --- | --- |
| 23, 2, 0 | 1 | 23456701 |
| 23, 2, 0 | 5 | 21074365 |
| 23, 2, 0 | 7 | 21054367 |
| 34, 3, 1 | 2 | 36547012 |
| 34, 3, 1 | 4 | 32105674 |
| 34, 3, 1 | 6 | 32105476 |
| 34, 4, 0 | 1 | 45076321 |
| 34, 4, 0 | 5 | 47012365 |
| 34, 4, 0 | 7 | 45012367 |

For each occupied ordinary group, one endpoint path of weight at least c-j-2 is enough to forbid every interior vertex: a real tail fragment of length at least j+1, an ordinary fragment of length at least one and Q of length at least one would otherwise form a cycle longer than c. The following paths survive deletion of F-red and the chosen ordinary copy. A doubled ordinary group is covered for either copy separately.

| F, attachment, j | Ordinary group | Path to one endpoint |
| --- | --- | --- |
| 23, 2, 0 | 01 | 23456701 |
| 23, 2, 0 | 05 | 21074365 |
| 23, 2, 0 | 07 | 21054367 |
| 23, 2, 0 | 34 | 21054763 |
| 23, 2, 0 | 36 | 21056743 |
| 34, 3, 1 | 01 | 3654701 |
| 34, 3, 1 | 05 | 3210745 |
| 34, 3, 1 | 07 | 3210547 |
| 34, 3, 1 | 23 | 36547012 |
| 34, 3, 1 | 36 | 32105476 |
| 34, 4, 0 | 01 | 45076321 |
| 34, 4, 0 | 05 | 47012365 |
| 34, 4, 0 | 07 | 45012367 |
| 34, 4, 0 | 23 | 4507632 |
| 34, 4, 0 | 36 | 45670123 |

All omitted ordinary groups have weight one and no interior. For F23, the remaining blue23 copy is forbidden by parallel-copy separation. In every case w_F=2, so the opposite F-tail contributes no possible neighbor by (T4).

**Theorem 10.** Neither F23 nor F34 in this family can arise in a counterexample with k>=9, for any integer h>=0.

**Proof for F23.** The five-vertex boundary forces its tail attached at 2 to be empty. Site 2 would then be an endpoint of P, adjacent to the interior vertex of blue23, which lies outside P. This contradicts longestness of P.

**Proof for F34.** Its tail at 4 must be empty, and its tail at 3 has length at most one. Hence its total actual interior capacity is at most one. In a counterexample C is nonspanning: if it were spanning, the Hamilton path obtained from C would force every longest path to contain all c vertices, giving t=c>=k+1. Since G is connected and C is nonspanning, an edge from C to its outside component extends a spanning path of C to a path with c edges, so p>=c. The F-track capacity is therefore w_F+(p-c)>=2, a contradiction. This proof does not require the stronger Agent147 detour-gap theorem.

The standalone script `suffix_family147.py` verifies all 24 literal paths, copy multiplicities, complete coverage of occupied ordinary groups, and affine weight inequalities using only exact integer arithmetic. Observed replay:

    PASS: 9 site paths and 15 group paths checked exactly as affine identities; F23 and F34 are excluded for every integer h>=0 by explicit suffix separators.

This excludes two additional unbounded weighted families distinguished by F placement. It does not claim that every weighting of order 01236745, every F placement in this family, or the general conjecture is settled. In particular larger h with F01 or F07 still require further conditions beyond the suffix cuts reported here.

## 13. Longest-path lower bounds and a suffix condition without tail variables

The following longest-P observations were supplied by the source/global Agent147 subtask and combined with Section 12. They use actual global longestness, rather than only the augmented-cycle upper bounds.

### 13.1 Incident-blue lower bounds

If a blue track of weight b is incident with F attachment site a, then

    alpha >= b-1.                              (P1)

Indeed follow P from its opposite actual endpoint to a, omitting the alpha-edge a-tail, and then traverse all b-1 interior vertices of that blue track, stopping just before the other site. Every appended vertex is outside P, so this is a simple path with p-alpha+b-1 edges. Longestness gives (P1). This quantitatively strengthens the empty-tail unit condition in Section 11.

If F belongs to a doubled group of weight w_F, its blue copy is incident at both attachment sites. Consequently

    alpha,beta >= w_F-1,
    p-c = alpha+beta-w_F >= w_F-2.              (P2)

For a torso path Q from the a-tail coordinate i to blue-track coordinate z on an ordinary blue track g of weight w_g, let ell=|E(Q)| and d=alpha-i. Following P from its opposite endpoint up to i, then Q, then g toward either endpoint and stopping at its last interior vertex gives

    d >= ell+max(z-1,w_g-z-1),
    max(z,w_g-z) <= alpha-i.                   (P3)

The appended Q interior and blue-track interior avoid P. In particular no actual P endpoint has a torso neighbor in a blue-track interior. Given a proved upper bound alpha<=A, a suffix with i>=j+1 can have blue neighbors only in

    w_g-(A-j-1) <= z <= A-j-1.                 (P4)

Intersecting (P4) with (W2) can shrink the suffix boundary further and permit iterative improvement of tail-length upper bounds. There is no analogous blue-interior argument for an ordinary red track, whose interiors already belong to P.

### 13.2 Forced suffix from an incident blue track

Choose any blue track of weight b>=2 incident with a. By (P1), the suffix starting at coordinate b-1 is nonempty. Set j=b-2 in Theorem 9. Define

    I_a^g(b) = [max(1,w_g-c+b+M_a^g(v)),
                min(w_g-1,c-b-M_a^g(u))] intersect the integers

for each ordinary actual track g=(u,v), excluding the blue copy of the F group. An inverted interval has cardinality zero.

**Corollary 11 (incident-blue forced suffix).** Every counterexample satisfies

    b-2 + #{v in S : M_a(v)<=c-b}
        + sum_g |I_a^g(b)| + max(0,w_F-b) >= k. (P5)

This contains no unknown alpha, beta, or p-c. The final term safely bounds the opposite-tail prefix; if its exact length is known it may be reduced. For a doubled F group with w_F>=2, take b=w_F. Then the opposite-tail term is zero.

**Proof.** The incident blue track forces alpha>=b-1, and Theorem 9 with j=b-2 yields precisely (P5), after replacing the opposite-tail minimum by its safe upper bound. QED.

For a linear relaxation, a sound weaker form retains an entire ordinary copy g only when all endpoint-path positivity bounds

    M_a^g(u), M_a^g(v) <= c-b-1,
    w_g+M_a^g(u)+M_a^g(v) <= 2c-2b

pass, and then charges its full ordinary capacity w_g-1. Site compatibility is M_a(v)<=c-b. Every maximum can be represented by its finitely many literal simple-path inequalities. Split the final maximum at w_F=b if a purely linear branch representation is desired. The exact coordinate windows are stronger, but this whole-copy bound is conservative and does not require adding unknown tail-length variables.

### 13.3 Two exact residual vectors rejected in the final eight-site order

These are individual weighted witnesses, not exclusions of their entire LP branch. The red order is 01234567 and blue order is 01675342. List weights in the order

    (01,02,07,12,16,23,24,34,35,45,56,57,67).

For F01 and weights

    (6,4,2,5,3,2,2,1,2,2,4,4,5),  c=27,

the tail at 0 has length at most two: the relevant suffix boundary consists of its first two vertices, sites {0,1,2,5}, and the first two vertices of the opposite tail, a set of size at most eight. Every ordinary coordinate window is empty. But the incident blue01 track has weight six, so (P1) requires alpha>=5. Equivalently, the forced suffix with b=6 has j=4 and only the sites {0,1,5} on its external boundary, yielding a seven-vertex separator.

For F45 and weights

    (4,1,2,3,2,2,2,4,2,2,1,3,4),  c=22,

the tail at 4 has length at most two: delete its first two vertices and the four sites {1,3,4,7}. Every ordinary window is empty, and w_F=2 forbids any opposite-tail connector. The incident blue34 track has weight four, so (P1) requires alpha>=3, a contradiction. This is directly (P5) with b=4 and boundary size six.

The exact fixed-weight diagnostic `tail_bounds147.py` implements (W1)--(W3), (P1), and the optional iterative shrinking (P4). It proves only the bounds for its specified integral input. It does not certify unresolved search branches, produce a graph realization, or promote a finite candidate to a solution of the original conjecture.

## 14. Pointwise ordinary-track degree bounds with finite F windows

This refinement was proposed by the root Agent147 task and checked here on the remaining eight-site vectors. Unlike a whole F-copy capacity, its contribution is finite without knowing either real tail length or p-c.

Fix an ordinary actual source track e=(a,b) of weight w_e>=2, and its actual interior vertex at coordinate z from a, where 1<=z<=w_e-1. Let g=(u,v) be another actual track with a different endpoint group. After deleting the actual source and target copies, write M_au,M_av,M_bu,M_bv for the maximum simple site-path weights between the indicated endpoints. Every possible torso neighbor of coordinate y on g satisfies the four individual cycle inequalities

    z+y+M_au <= c-1,
    z+(w_g-y)+M_av <= c-1,
    (w_e-z)+y+M_bu <= c-1,
    (w_e-z)+(w_g-y)+M_bv <= c-1.               (V1)

Each bound comes from one source fragment, one target fragment, a site path and the real torso connector of positive length. The two actual endpoint copies have been deleted, so these pieces form simple augmented cycles. At most one occurrence of the artificial edge is possible, and the augmented-cycle upper bound applies.

Define the finite integer bounds

    L_g = max(z+w_g+M_av-c+1,
              w_e-z+w_g+M_bv-c+1),
    U_g = min(c-1-z-M_au,
              c-1-w_e+z-M_bu).                (V2)

An ordinary target copy contributes at most

    |[max(1,L_g), min(w_g-1,U_g)] intersect Z|  (V3)

neighbors. Empty intervals contribute zero. Copies of doubled groups are counted separately, except that the opposite copy of the source's own group contributes zero by parallel-copy separation.

For the actual red F-track, use w_g=w_F in (V2), and remove its actual red copy when computing the site paths. A vertex on its a-tail has augmented coordinate y=i>=1, while a vertex on its b-tail has augmented coordinate y=w_F-j<=w_F-1. Therefore the F contribution is at most

    |[max(1,L_F),U_F] intersect Z|
       + |[L_F,min(w_F-1,U_F)] intersect Z|.   (V4)

Both intervals are finite. If they overlap numerically, the overlap is counted twice because it can represent two different real vertices, one on each tail. Ignoring the actual finite tail lengths only increases this bound. If the source is the blue copy of the F group, the entire red F contribution is instead zero by parallel-copy separation.

For a site v, let M_a(v),M_b(v) be maximum simple site-path weights after deleting only the actual source copy. That site is a possible torso neighbor only if

    z+M_a(v)<=c-1,
    (w_e-z)+M_b(v)<=c-1.                       (V5)

The one-edge overlap degeneracy is harmless as in Section 7: it gives a doubled edge of weight two, bounded by c.

**Theorem 12 (ordinary-vertex degree window).** For every ordinary track vertex as above,

    w_e-2 + #{sites satisfying (V5)}
        + sum_{other ordinary copies} (V3)
        + (V4) >= k,                           (V6)

with the zero contributions specified above for opposite copies of one doubled group.

**Proof.** The full torso on Y_all inherits k-connectivity and has at least c>=k+1 vertices. Its source vertex therefore has at least k distinct torso neighbors. At most w_e-2 lie in its own actual track. Equations (V1)--(V5) bound all other possible neighbors, with distinct actual copies disjoint in their interiors. Summing these finite bounds proves (V6). QED.

This condition uses actual source and target positions, retains the separate red and blue copies, and never substitutes w_F-1 for an exceptional F capacity. It applies uniformly to every t, k, and admissible F weight. The exact diagnostic `ordinary_degree147.py` enumerates the site paths and these integer windows for a specified integral weighting.

As a fixed-weight illustration in order 01675342, the later F45 residual vector

    (5,3,4,2,2,2,2,4,2,2,2,3,5),  c=26,

in the group order of Section 13 has an ordinary red01 vertex at coordinate one. Its own track contributes three possible neighbors, only sites 0 and 1 satisfy (V5), and every other ordinary and F window is empty. Its torso degree is at most five, contradicting k>=9. This is a fixed-vector rejection; no all-weight exclusion of that order follows merely from this example.

**Generator and replay bridge.** `degree_descriptor147.py` supplies fixed affine cut descriptors from literal site paths. For each target interval, choosing any one of its valid upper bounds U and any one of its valid lower bounds L gives the global neighbor-count upper bound max(0,U-L+1). The chosen paths need not remain longest after weights change: every literal available path yields a necessary individual cycle inequality. Longest-path selection at a floating candidate is only a discovery heuristic.

A descriptor records an ordinary source group and its first or last interior coordinate, literal paths witnessing chosen site-absence inequalities, and one selected affine bound for every required target contribution. The source activation w_e>=2 ensures that the selected vertex exists. Site absence is the integer negation of a necessary adjacency inequality. Each max term may be split exactly into its nonpositive and positive integer cases. After these conditions are established, the resulting linear degree upper bound must be at least k by Theorem 12.

The function `validate_descriptor` reconstructs every coefficient from the literal paths, checks path simplicity and surviving-copy multiplicities, checks the selected upper/lower formulas, and enforces complete coverage of all target ordinary copies and both applicable F tails. It never trusts a claimed numerical maximum or invokes an optimizer. It does not by itself certify a complete search tree; the finite Agent147 replay must verify all branches and every resulting Farkas combination separately.

## 15. Inter-tail connectors occupy only the first halves

This is the joint extension of the source/global subtask's endpoint ban. Let a real torso path Q of length ell>=1 join an a-tail vertex at coordinate i to a b-tail vertex at coordinate j. Opening C to a spanning path ending at a, then following the a-tail to i, Q, and the b-tail suffix from j to its actual endpoint gives a simple real path of length

    c-1+i+ell+beta-j.

The opened cycle uses only C vertices, both real tail pieces are outside C except their attachment sites, and the interior of Q avoids every track. Hence global longestness of P, together with p=c+alpha+beta-w_F, gives

    j >= w_F-alpha+i+ell-1.                    (H1)

Opening C in the opposite direction and ending at b gives

    i >= w_F-beta+j+ell-1.                     (H2)

The real red-remainder cycle already gives i+j+ell<=w_F. Combining it separately with (H1) and (H2) yields

    2i+2ell-1 <= alpha,
    2j+2ell-1 <= beta.                         (H3)

In particular i<alpha/2 and j<beta/2 for positive integer ell. Every inter-tail torso connector meets the portion strictly before the midpoint of each real tail. Neither actual endpoint of P can have a torso neighbor on the opposite F-tail, regardless of w_F.

Adding (H1) and (H2) also gives

    alpha+beta >= 2w_F+2ell-2,
    p-c >= w_F+2ell-2 >= w_F.                  (H4)

These are uniform necessary conditions from global longestness, not augmented-cycle inequalities alone. If upper bounds on alpha or beta are already known, (H3) can further reduce the opposite-tail prefixes used in suffix separators. No positivity assumption on w_F was used; when w_F is too small, the independent real-cycle inequality already forbids any such connector.


## Formal connectivity bridge

[Torso147.lean](../formal/Torso147.lean) proves actual finite-walk contraction and inheritance of deletion connectivity on retained terminal vertices. Its premise requires each terminal-to-terminal segment to give equality or a compatibility edge; it does not assume the conclusion that the compatibility graph is connected. The standard graph-order bound is proved separately. The three selected statements passed strict audit [49340805531](https://github.com/FlareZ123/sniper/actions/runs/49340805531), exact blob04a204d7f0c2f0ac977a34129b5511cf00faf6b6 at commit0e06a54bc415ce344d2655b551a877164fb80b87. Weighted exchanges, loop erasure, Menger applications and explicit cut identification remain written mathematical bridges.

[Boundary147.lean](../formal/Boundary147.lean) additionally proves the literal separator step: if all deletions of fewer than k vertices preserve actual walk connectivity, a distinct boundary list separating two surviving vertices has length at least k. Strict statement, axiom and kernel audit [49346151524](https://github.com/FlareZ123/sniper/actions/runs/49346151524) passed at commit2bf5e5e8853a2b380ea0249be7b491f15a6e5752, blob1b3fe2c05eb2d2f44b7b1c5e392d8c2c152354bf. Identifying the concrete boundary in the weighted model remains the explicit mathematical argument above.
