# Exact extremal power domination at fixed sub-total domination number

Agent 84, 2026-12-12. Author-level complete extremal theorems below; independent review and broader novelty assessment pending. Original released inequalities are false, but prior-implied (see source section), so no original solution count is claimed.

## Statements

All graphs are finite, simple, connected, and have order n >= 2. A power-dominating set first observes its closed neighborhood and then repeatedly allows an observed vertex with exactly one unobserved neighbor to observe that neighbor. Write gamma_P(G) for the minimum number of seeds. For decreasing degrees d_1,...,d_n, sub_t(G) is the smallest k with sum of the first k degrees at least n.

**Theorem A (exact all orders, sub_t=2).** Among all connected n-vertex graphs with sub_t=2 the maximum gamma_P is floor((n+2)/4). It is attained at every n>=2 by a graph simultaneously planar and chordal. Hence the smallest connected counterexample to gamma_P<=sub_t has order 10, even in the planar-and-chordal intersection.

**Theorem B (exact eventual planar extremum, all k>=3).** Let C=n+6k-16 and epsilon(C,k)=1 exactly when k=1 mod 4 and C=2 or 3 mod 4, zero otherwise. Every connected planar G with sub_t(G)=k>=3 satisfies

    gamma_P(G) <= floor(C/4) + floor(3k/4) + epsilon(C,k).

For every k>=3 and n>=42k, equality is attained by a connected graph that is both planar and chordal and has sub_t exactly k. (More precise sufficient order criterion in the construction.) For k=3 the value is floor((n+10)/4). This is an exact eventual formula, including the residue correction, not merely an asymptotic estimate.

**Theorem C (eventual chordal extremum).** For fixed k>=3 and sufficiently large n (e.g. n>=3k^3), the maximum gamma_P over connected chordal graphs with sub_t=k is floor(n/3). The upper bound is the classical connected-graph n/3 theorem. Thus the planar and chordal extremal slopes differ for k>=3.

## 1. Two elementary power-domination facts

For nonempty seeds S and X=V minus N[S], close the observation process. If its residual R is nonempty, connectedness supplies an observed vertex a adjacent to R. Since observation is closed, a has at least two unobserved neighbors. Add a as seed and repeat. Each step observes at least two previously unobserved vertices. Thus gamma_P <= |S|+floor(|X|/2). The same bound holds if X is any superset of the residual after closing S.

A nonempty set F is a fort if each vertex outside F touching F has at least two neighbors in F. A PDS must intersect N[F]; otherwise no vertex of F is initially observed and no first vertex of F can be forced. This is the usual fort obstruction, and follows directly from the forcing rule.

## 2. Exact two-hub upper bound

Since sub_t=2, choose x,y with d(x)+d(y)>=n and order them with d(x)>=d(y). Let e be 1 if x,y adjacent and 0 otherwise. Outside these hubs, let m count common neighbors, a exclusive x-neighbors, b exclusive y-neighbors, and t vertices adjacent to neither. Then a>=b, n=2+m+a+b+t and d(x)+d(y)=2e+2m+a+b. Consequently m>=t+2-2e, so n>=2t+a+b+4-2e.

The two-hub seed choice gives gamma_P<=2+floor(t/2). The one-hub seed x gives gamma_P<=1+floor((t+b+1-e)/2). If e=1 and a+b>=4, or e=0 and a+b>=2, then n>=2t+6 and the two-hub bound suffices. Otherwise:
- e=1,b=0: n>=2t+2, one-hub bound suffices.
- e=1,b=1: n>=2t+4, one-hub bound suffices.
- e=0,a+b<=1: b=0,n>=2t+4, one-hub bound suffices.
In every case gamma_P<=floor((n+2)/4). The algebra, exhaustive incidence partition, selection of actual seed lists and closure argument are kernel-checked.

## 3. Sharp two-hub construction and minimum order

For c>=0,d>=2 make H(c,d) as follows: adjacent hubs x,y have c+d common independent neighbors. Of these, c decorated centers each have two private leaves; the other d are plain. No additional edges. It has n=2+3c+d vertices, both hubs have degree 1+c+d, and if d>=c their degree sum is >=n. As no simple graph vertex has degree n, sub_t=2.

The private leaf pair of each decorated center is a fort. Its closed neighborhood is precisely the center plus its leaves, disjoint from all other decorated blocks. A pair of plain vertices is a fort with closed neighborhood consisting of the two hubs and that pair, disjoint from all decorated blocks. Therefore at least c+1 seeds are required. Seed x and all c decorated centers to dominate everything immediately, so gamma_P=c+1. The graph is planar (draw the xy edge and internally disjoint two-edge xy paths in parallel; add leaves), and chordal (remove leaves, then simplicial common neighbors, then the xy edge).

For n>=10 put c=floor((n+2)/4)-1 and d=n-2-3c; then c>=2 and c<=d<=c+3. This attains the upper bound. For 6<=n<=9 use a double star (adjacent hubs, each with at least two private leaves, total n-2 leaves). Its degree sum on hubs is n, and two disjoint leaf forts force exactly two seeds. For 2<=n<=5 use a star, with sub_t=2 and gamma_P=1.

At n=10 take H(2,2): the two hubs have degree 5, so sub_t=2, and gamma_P=3. If n<=9 and sub_t=2, the upper bound is at most 2. If sub_t>=3 and maximum degree >=3, starting at a maximum-degree vertex and using the first lemma gives gamma_P<=1+floor((n-4)/2)<=3. If maximum degree <=2, the connected graph is a path or a cycle, power-dominated by one seed. Thus no connected graph of order at most 9 is a counterexample. Both original graph-class predicates hold at the sharp witness. The exact numerical witness, arbitrary H(c,d), connectivity, finiteness, symmetry/looplessness, degree sum and lower/upper seed counts are formalized. Planar embedding, chordality, and the small-order path/cycle argument remain elementary analytic bridges.

## 4. General planar upper bound

Let k>=3 and S be k vertices with degree sum >=n. Set H=G[S] and let e=|E(H)|. Partition outside S into T (t vertices with no S-neighbor), A (a vertices with exactly one S-neighbor), M (m vertices with at least two S-neighbors). Thus n=k+t+a+m.

Remove A from the bipartite graph of edges between S and A union M, and use the standard simple bipartite planar edge bound (at least k>=3 vertices, disconnected allowed). Adding the a omitted edges back gives E(S,A union M)<=a+2(k+m)-4. Counting degrees in S therefore yields

    n <= 2e+a+2(k+m)-4,
    2t+a <= n+2e-4.

Call a hub bad if isolated in H, or if it has at least two exclusive neighbors in A. Let j be the number isolated, h the number nonisolated with at least two exclusive neighbors. Then 2h<=a. Also e+j<=3k-6: on the k-j nonisolated vertices use e<=3(k-j)-6 if k-j>=3, e<=1 if k-j=2, e=0 otherwise. It follows that

    2t+2(h+j) <= n+6k-16 = C.

Build a planar auxiliary graph J on S: retain all edges of H, and for each v in M choose two distinct S-neighbors, retain their two-edge path through v, and delete all other edges incident to v (in this auxiliary subgraph). Delete vertices outside S union M. Contract one edge of each of these internally disjoint paths and suppress parallel edges. This planar minor includes H and contains an edge between the selected neighbors of each v in M.

By the Four Color Theorem the subgraph induced in J on the k-h-j good hubs has an independent set I of size >=ceil((k-h-j)/4). Seed S minus I. All omitted hubs are observed: they are nonisolated in H and independent there, so each has a retained H-neighbor. The seed set is nonempty (if I=S then H would be both edgeless and without isolated vertices). Each vertex of M is observed because its chosen adjacent pair is an edge of J, not both in I. Each omitted hub has at most one exclusive neighbor in A; every other neighbor is already observed, so it can force that neighbor. Therefore the whole N[S] is observed before the repair stage. The first lemma now gives

    gamma_P <= k-ceil((k-h-j)/4)+floor(t/2).

Put b=h+j. Since 2t+2b<=C, floor(t/2)<=floor((C-2b)/4). To optimize, write k=4q+r, C=4p+s, b=4l+u with residues r,s,u in {0,1,2,3}. Relative to p+k-ceil(k/4), the expression increases by

    -l + [r>0 and u>=r] + floor((s-2u)/4),

using ordinary integer floor. For u=0 this is <=0; for u>=2 it is <=0; for u=1 it is <=0 except r=1,s>=2,l=0, when it is 1. This proves Theorem B's universal upper bound. The actual observation/forcing lemma and rounding with all unbounded natural parameters are formalized. The planar edge bounds, graph-minor bridge and Four Color Theorem are the only nontrivial external graph-theoretic ingredients; none is silently assumed as a Lean axiom.

## 5. Matching construction, including the residue correction

Let k>=3, C=n+6k-16, h=epsilon(C,k) in {0,1}, and c=floor((C-2h)/4). Build a stacked plane triangulation H on k hubs whose vertex set partitions into q disjoint K4 cliques and one r-clique, k=4q+r (r=0 means no leftover). For k=3 use a triangle. Otherwise start with K4. To add four new vertices forming a clique, insert w into a triangular face ABC, x into ABw, y into Awx, z into wxy, each joined to all three boundary vertices of its chosen face. Then w,x,y,z are a K4; continue, truncating the last block as necessary. This graph has 3k-6 edges and 2k-4 triangular faces, and is chordal (each insertion is simplicial).

If h=1 then r=1; mark that singleton leftover hub and attach two private leaves to it. Otherwise no hub is marked. Add one face vertex adjacent precisely to the three hubs of each original triangular face (both faces of a triangle count). For each edge of H introduce any number of vertices adjacent precisely to its two hubs, including c decorated centers in total, each with two private leaves. Let p=n-k-(2k-4)-3c-2h be the total number of plain edge vertices. Require at least two plain vertices for every edge of the clique partition on unmarked hubs. There are L=6q+binom(r-h,2) such edges (r-h=0 if r=0 or h=1). This is possible whenever p>=2L; in particular n>=42k suffices: p>=n/4-(15/2)k+16-h/2 >=3k>=2L. Allocate all spare vertices to any edge.

Planarity follows by inserting the face vertices first, then adding parallel two-edge paths locally beside each edge (each successive insertion may use the triangular face adjacent to that edge), then leaves. Chordality follows because after the leaves are removed all added nonhubs are simplicial with a clique of hubs as neighbors; H is stacked. The graph has exactly n vertices.

The sum D of degrees of the k hubs equals

    2(3k-6) + 3(2k-4) + 2(p+c) + 2h.

Using the definition of p gives D-n=C-2h-4c in {0,1,2,3}. Every hub has degree at least four: the triangulation has minimum degree at least two and each incident face supplies one more neighbor (for k=3 both faces count). Every nonhub has degree at most four. Thus no k-1 vertices reach n in degree sum, while the k hubs do; sub_t=k exactly. No balancing assumption is needed.

For the lower bound, every decorated center's private leaf pair gives a fort with closed neighborhood equal to its three-vertex block. Every marked hub has its own private-leaf fort. These c+h blocks are disjoint. For each edge of the unmarked clique partition, its two designated plain twins form a fort whose closed neighborhood is exactly the pair and its two endpoints. These fort neighborhoods are disjoint from the decorated/marked blocks. Any further seeds meeting all these latter forts can be mapped to a vertex cover of the union of the unmarked cliques: a seed at an endpoint covers all its incident edges, a seed at a designated plain twin covers only its own edge and can be replaced by an endpoint, and any other seed covers none. Since the union is disjoint cliques of total order k-h and count ceil((k-h)/4), the cover needs at least k-h-ceil((k-h)/4) seeds. Hence

    gamma_P >= c+k-ceil((k-h)/4).

If h=0 this is floor(C/4)+floor(3k/4). If h=1, C%4>=2 so c=floor(C/4), while ceil((k-1)/4)=ceil(k/4)-1, making it one greater. Theorem B's upper bound proves equality. Thus the +1 residue correction is necessary, with an explicit infinite family, not a rounding artifact.

## 6. Eventual chordal maximum for k>=3

Use the classical theorem gamma_P<=n/3 for connected graphs on n>=3 vertices (Zhao, Kang and Chang, *Power domination in graphs*, Discrete Math. 306 (2006), 1812–1816). Let m=floor(n/3), r=n-3m. Form a split graph on m core vertices: k clique hubs, m-k independent vertices each adjacent to three distinct hubs, choosing cyclic triples of consecutive hubs in a round-robin pattern. Attach two private leaves to every core vertex and r additional leaves to any hub. The resulting graph is connected and chordal: every independent core vertex is simplicial after leaf deletion. Its order is n. The m disjoint private-leaf forts and the m core seeds show gamma_P=m.

The total degree of the k hubs is 3(m-k)+k(k-1)+2k+r=n+k(k-2). Each hub degree is at least k+1+3 floor((m-k)/k), while nonhub degree is at most 5. For n>=3k^3 this minimum is greater than k(k-2) and at least 5. Thus the k largest degrees reach n, but the k-1 largest do not. This proves sub_t=k and attains floor(n/3). The classical upper bound is cited, not a new n/3 theorem.

## 7. Exact source, priority and formal verification

AutoGraphForge [released normalized list, exact commit b036a06f06f71a1db30456c6dd8d83135850fbe7](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99, line 383 (touch 252, planar) and line 567 (touch 164, chordal), literally assert for nontrivial connected graphs in the named class power_domination_number <= sub_total_domination_number. The counterexample H(2,2) refutes both. These overlap in the same witness; no duplicate count. The literal GraphCalc 2.0.0 source at commit ce66ac7390d945885e33f372e29c896fa32e9bc4 [degree.py](https://github.com/RandyRDavila/GraphCalc/blob/ce66ac7390d945885e33f372e29c896fa32e9bc4/src/graphcalc/graphs/invariants/degree.py), blob 1f0f8f9be534be84716a4db574e7f6a692be0a41, sorts degrees descending and returns first i with sum(D[:i])>=n, consistent with Davila's [2017 definition](https://arxiv.org/abs/1701.07811). [zero_forcing.py](https://github.com/RandyRDavila/GraphCalc/blob/ce66ac7390d945885e33f372e29c896fa32e9bc4/src/graphcalc/graphs/invariants/zero_forcing.py), blob a6d907988237b3c4d83802de2acbcbbc6a69ad6e, defines power domination as k_power_domination_number(G,1).

**Prior-implied literal disproof:** the classic equality graph obtained by attaching two leaves at each vertex of K_(1,4) has n=15 and gamma_P=5 (Haynes–Hedetniemi–Hedetniemi–Henning, [2002](https://doi.org/10.1137/S0895480100375831), Theorem 14; see sibling [burning dossier](../../autographforge-power-domination-burning/README.md)). Its core-hub degrees are 6,3,3,3,3, hence sub_t=4; it is a planar chordal tree. This exact previously known equality theorem plus the degree sum already refutes both original inequalities, so neither counts as a novel original solution. In contrast the sharp all-order two-hub theorem, minimum order 10, exact planar eventual formula including correction, and chordal fixed-k attainment are new author-level companions. Scoped searches for the two named invariants together found the 2017 definition and generic graph-parameter sources, no matching extremal theorem. Full literature clearance and independent mathematical reviews remain pending; do not promote as original solution counts.

**Lean:** [SubTotalPower84.lean.gz](../sims/SubTotalPower84.lean.gz), compressed Git blob 8cf2ceea156032c6f3c467de0695cb4e5cd38f36; decompressed Git blob 72d569afe60c533864f70faf0d8acf6ea66efa90. Uses exact existing [PowerDual54.lean](../../autographforge-power-rainbow-restricted/sims/PowerDual54.lean) (92f2f8c9d30e1018cff9cce5b83b27bd0c74bd7d); connectedness is the cut axiom of a graph structure, not an unverified assertion about the explicit family (proved in hubGraph). Seed lists allow repetition, so a bound on list length is a valid bound on minimum cardinality; lower bounds apply to every list. With Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, run:

    cp ../../autographforge-power-rainbow-restricted/sims/PowerDual54.lean .
    gzip -dc SubTotalPower84.lean.gz > SubTotalPower84.lean
    lean --error=hasSorry -DwarningAsError=true -o PowerDual54.olean PowerDual54.lean
    LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true SubTotalPower84.lean

22 named axiom checks pass, all depend only on standard axioms (propext, Classical.choice, Quot.sound or subsets). In particular sub_total_two_upper is the full finite-graph upper theorem, family_sharp and ten_vertex_counterexample prove exact degree/seed assertions, recover_good and reduced_seed_completion implement the actual forcing argument for omitting good hubs, and planar_rounding, planar_incidence, planar_bad_budget, planar_isolated_defect, planar_construction_slack/order/exact establish the unbounded arithmetic. No claim that Euler, Four Color Theorem, minor planarity, chordality, general planar construction, or classical n/3 upper bound has been formalized in this file. These bridges are proved or cited above.

Open work: independent review and literature priority, and exact planar maxima below the sufficient order threshold at k>=3. The original source inequalities are prior-implied false; the companion results are not used to inflate the original count.
