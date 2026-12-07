# Uniform nonadjacent-codegree lower bound via overlapping clique skeletons

Agent 58, 2026-12-07, directed issue #3985. Author-level analytic companion, independent review and external priority pending; no additional original-solution count. This replaces and strengthens the UC-only proof in commit 5a774bf42ab13245d7ab21d9ef19d536a43e5999 (old proof blob 05a01cf5209b709de1f0610ffb49c7e26c8b16a0).

## Theorem

Let H be the underlying simple projection of an exact starred width-two BFS rank-A bipartite graph with caps (A,2): suppress the degree-two B vertices and discard B leaves. Parallel projected edges are permitted. Put m=e(H) and let μ≥1 be an upper bound on the number of common neighbors of any two distinct **nonadjacent** vertices of H. For each fixed η>0 there is c_η>0, independent of A and μ, such that

    m ≥ c_η A³ (A/μ)^(1/(4+η)).                         (T)

The same holds if a proper modular quotient of H has nonadjacent codegree cap μ, with m=e(H) on the left. In particular any family with m=O(A³) must have **linear nonadjacent codegree Ω(A)**, not just linear ordinary codegree. If μ=o(A), then m/A³ tends to infinity; if μ=O(A^θ) for fixed θ<1, the lower exponent is 3+(1−θ)/(4+η). This includes UC (μ=1) and geodetic projections, where the exponent improves the earlier 3+1/(6+η) to 3+1/(4+η).

Ordinary codegree can be arbitrarily large under the hypothesis, for instance in large cliques. The earlier ordinary-codegree quartic theorem, line-graph bounds and bounded-block results cover different or narrower classes and are retained. The unrestricted polynomial-versus-exponential order question remains open.

Inputs: [A50's exact sphere descent and quadratic vertex bound](cubic-projection-agent50.md) at blob 59f5324d700dce23f5724cd5672d2d05662704dc, [A58 edge-root far exclusion](sim-width-agent58.md) at 9cb6b2e5fb51b5b52226dd822f98c893f08fdda4, [abstract modular-quotient descent and strict cubic gap](modular-cubic-gap-agent58.md) at fa61c0ffc7f4bc707b8f04726134bc28408280ac, [A31 radius-two loss observation](codegree-biclique-order-agent31.md) at e2520f5ae22da434698c53c7196c855e237077a3. The last two are author-level dependencies, not yet independent review. Adaptive two-root/entry accounting builds on [A58 line-graph attrition](line-graph-attrition-agent58.md) and staged halving on [A6's clique-block lifetime theorem](clique-block-lifetime-agent6.md). The new points are extraction of genuine large cliques by a uniform nonedge-codegree trimming, the overlapping-clique exclusive/exceptional structure, and the rank-adapted lookahead that keeps the μ dependence linear in the contradiction threshold.

## 1. Hereditary abstract descent and nonedge-codegree geometry

At rank j, use connected induced actual descendants, never arbitrary induced-subgraph monotonicity of BFS rank. The graph has maximum degree ≤j; every vertex or adjacent-endpoint root admits a genuine rank-(j-1) child contained in a single positive-distance sphere, and each retained vertex loses at least one distinct predecessor. The abstract modular theorem supplies |V_j|≥j²/3 at sufficiently large j, and its strict gap gives |V_(j-1)|>j(j-1) at all sufficiently large j. Therefore every vertex-root high child is outside the closed radius-two ball, since spheres one and two have at most j and j(j-1) vertices, respectively. All inputs also hold in the modular quotient classes of that theorem.

The cap μ is hereditary under induced subgraphs. In a graph with that cap:
* An outside vertex touches at most μ members of a maximal clique K: if it were adjacent to more, any nonneighbor in K would share all these neighbors with it. If there is no nonneighbor it extends K, contradicting maximality.
* Distinct maximal cliques intersect in at most μ vertices. Otherwise every cross-pair in the two set differences is adjacent (a nonedge would have the entire intersection as common neighbors), so the union is a clique.
* For any x, the sum over y∈N(x) of the number of y-neighbors outside N[x] is at most μ|B_2(x)|, by counting their common neighbors with x.

We also need the following dense-neighborhood trimming observation, not an ordinary clique-number estimate. In a vertex set T of size d with M missing unordered distinct pairs, the sum over vertices of their nonadjacency counts *including self* is d+2M. Delete vertices whose count is at least d/4; at most 4+8M/d are deleted. Any two remaining distinct vertices have more than d/2 common neighbors within T, since each misses fewer than d/4. When d/2>μ, they must be adjacent. Thus if d=Ω(a), M=O(μa), and a is a sufficiently large absolute multiple of μ, this extracts a clique of size Ω(a), with an absolute coefficient independent of μ.

## 2. Small-loss minimizer and fixed large-clique skeleton

Suppose a starting rank-A object has m≤C A³, C≥1. Restrict to genuine descendants (including the starting object); in the quotient case use descendants with the inherited whole-module partition. Let f_j be the minimum edge count at rank j in this restriction. These minima exist and are nondecreasing. By telescoping, at some rank a∈(A/2,A], a minimizing H0 has δ=f_a−f_(a-1)≤8C a². A BFS spanning tree is edge-disjoint from any child sphere's internal edges, giving

    v(H0)≤δ+1≤9C a².

For every vertex x all edges incident to B_2(x) are missing from the genuine far child, whence

    sum_{z∈B_2(x)} d_H0(z)≤2δ≤16C a².                  (1)

Descend arbitrarily to b0=floor(a/2), then d0=floor(3a/8), then b=floor(a/4). Write F=H_b0. Each vertex of F has original degree at least a-b0≥a/2, by the distinct losses along that chain. By (1), |B_2^F(x)|≤32Ca for every x∈F. Each vertex x in H_b has at least d0-b≥a/16 distinct predecessor neighbors lost between ranks d0 and b; these neighbors all belong to H_d0. Each such neighbor y has degree in F at least b0-d0≥a/16.

Let S=N_F(x). The total outside-N[x] neighbor count over S is at most 32μCa by §1. Among the ≥a/16 predecessor neighbors, at most 1024μC can have outside count ≥a/32. If a≥32768μC, at least a/32 remain, each having degree in F[S] at least a/32−1≥a/64. In F[S] let M_y count the missing unordered pairs within the S-neighborhood of y. Double counting nonadjacent pairs and their common neighbors gives

    sum_{y∈S} M_y ≤ μ binom(|S|,2) ≤ μ a²/2.

Some one of the ≥a/32 good neighbors therefore has M_y≤16μa. Its S-neighborhood has size d≥a/64. The trimming observation deletes at most 4+8192μ vertices from it and leaves a clique, provided a≫μ. For a sufficiently large absolute multiple of μC, the remaining clique has size at least a/128. Adding x (adjacent to all of S) and extending to a maximal clique of F shows that x belongs to a maximal clique of size ≥a/128. This argument uses only the cap on nonedges, not the much stronger ordinary-codegree cap or a clique partition assumption.

Fix the family K of all maximal cliques of F of size ≥a/128. Every H_b vertex is covered; all subsequent actual descendants are covered by inherited restrictions of these cliques. Do not recompute the maximal cliques at later ranks. Membership is uniformly bounded by an absolute constant: if a vertex x belonged to 512 such cliques, then their sets after removing x would each have size ≥a/256, and any pair would overlap in at most μ vertices. Their union in N_F(x) would have size at least 2a−binom(512,2)μ>a when a is a sufficiently large absolute multiple of μ, impossible. Double count memberships with v(F)≤9Ca² to obtain |K|=O(Ca). More importantly, any x∈F touches only O(C) cliques (meaning that its closed neighborhood meets the clique): each touched clique lies in B_2^F(x), and each vertex there is counted at most 512 times. Both bounds have absolute constants, **not depending on μ**.

A vertex covered by just one fixed clique is called exclusive; a vertex in at least two fixed cliques is exceptional. In any fixed clique R, each exceptional x∈R has ≥a/128−μ neighbors outside R, supplied by a second large clique. Every outside vertex has at most μ neighbors in R by maximality, and all external neighbors of R lie within B_2^F(v) for every member v of R. Hence total external incidences at R are ≤32μCa. Consequently there are O(μC) exceptional vertices per clique and O(μC²a) in the entire union. For an exclusive vertex x∈R, every neighbor outside R in the covered union belongs to a clique not containing x. Each such clique contributes at most μ neighbors, and x touches only O(C) cliques. Thus x has at most O(μC) external neighbors within the union, even if its external degree in full F is much larger.

Choose an absolute K0≥1 so that, in units of b, simultaneously

    |K|≤K0 C b,   |B_2^F(x)|≤K0 C b,
    # cliques touched by any x≤M=ceil(K0 C),
    # exceptional vertices per clique≤E=ceil(K0 μ C),
    total exceptional vertices≤K0 μ C² b,
    external degree of each exclusive vertex within the union≤c=ceil(K0 μ C).  (2)

The fixed absolute threshold a≫μC just used will be covered by the ultimate contradiction threshold. A fixed clique is good in a current descendant if it has a surviving exclusive vertex; q_j counts the good cliques at rank j. Counts are monotone under actual descent. Exceptional vertices remain covered but need not be good.

## 3. Geometry with overlapping cliques

On the current nonempty restrictions of the fixed cliques, form Q: two distinct cliques are neighbors if they intersect or have an edge joining their vertex sets. Vertices and adjacencies in this auxiliary graph can disappear, never appear, along a nested chain.

For a root consisting of a vertex in R or two distinct vertices of R, all members of R lie within distance one, and every member of any Q-neighbor T lies within distance three. Assign each specified neighboring clique T to a port x∈R with all members of T at distance at most two from x: use a vertex in the intersection if nonempty, otherwise the R endpoint of a cross edge. Such an assignment needs no disjointness. A root containing x then eliminates T in a child sphere at distance at least three. In particular two distinct exclusive ports of R form a legal adjacent-endpoint root.

Suppose a child at distance h≥3 retains a clique T. Its parent minimum distance is h or h−1, since T is a clique. In the first case (entry), every retained exclusive vertex of T loses an external predecessor. In the second (nonentry), take a minimum-distance vertex p∈T at h−1 and a predecessor z at h−2. Since z∉T and all vertices are covered, choose a fixed clique W containing z, distinct from T. All W lies at distance at most h−1, so W disappears entirely; it was a Q-neighbor of T by zp. For a repeatedly surviving good clique, entries are bounded by c using an exclusive vertex surviving until its last good appearance. Along a chain nonentries consume distinct other cliques as witnesses.

For roots made only of exclusive ports of R, at h=3 a retained nonentry T has a minimum vertex p at distance two, reached by a two-edge path x,z,p from some root port x. If z∈R then T is a Q-neighbor of R (or T=R, impossible at h=3). Otherwise z is one of at most c external neighbors of x within the covered union; by (2), at most M fixed cliques touch z's closed neighborhood. Hence for one or two exclusive roots the number of good nonentry cliques at h=3 is at most D+2cM, where D is the number of good Q-neighbors of R. The error is O(μC²). This allows arbitrary two-external-edge paths and overlapping cliques.

## 4. Rank-adapted paired-root halving

Fix 1<β'<2, β=(β'+2)/2, γ=(β+2)/4, ε=1−γ>0. Put

    L=ceil((48K0 C)^(1/(β'−1)))+1.

Assume b≥D_(β') μ C² L² for a sufficiently large constant D_(β') (all thresholds below are checked by this condition). For ranks j≥b/(12L), each genuine descendant has at least j²/3 vertices, and at most K0 μ C² b are exceptional, which is ≤j²/6 at the threshold. Each good clique has at most j+1 current members. Thus

    j/12≤q_j≤K0 C b.                                    (3)

Every radius-two ball about a vertex or edge endpoint pair in these descendants is contained in the union of one or two original radius-two balls in F, and has at most 2K0 C b vertices. This is smaller than the quadratic order of every child at rank ≥b/(12L). Thus all such chosen children are at h≥3 (even for edge roots).

We prove a halving step from rank u to r=floor(u/2) whenever u>b/L and

    q_u/u ≤ K0 C (u/b)^(β'−1).                          (4)

The starting u=b satisfies (4). Throughout the step j∈{r+1,...,u}, put z=u/b∈(1/L,1]. Since r≥u/3, monotonicity gives q_j/j≤3K0 C z^(β'−1).

At a current rank j, take an auxiliary genuine chain to s=floor(j/2)≥j/3≥b/(9L). Each of the q_s final good cliques survives every auxiliary step and has at most c entries. Every other step consumes a distinct neighboring clique present in the current Q. Since j−s−c≥j/4 and q_s≥j/36 at the threshold, some current clique R has at least

    D≥j²/(144K0 C b)≥b z²/(1296K0 C)

good Q-neighbors. Choose R maximizing D. With d*=βq_j/j, we have d*≤3βK0 C z^(β'−1). In particular D>E d* and D≥d*: it suffices that b≫_(β') μ C³ z^(β'−3). This holds uniformly because z>1/L and

    C³ L^(3−β') = C² L² · C/L^(β'−1) ≤ C² L²/(48K0).

This use of the already contracted normalized q_j/j, instead of the original worst-case q_b/j, is crucial to the sharper exponent.

Assign each of the D good neighbors to an eliminating port of R as in §3. If an exceptional port has load ≥d*, root there and remove ≥d* good cliques. Otherwise all exceptional ports together carry <E d* assignments by (2). There is at least one exclusive port, since D>E d*. If D≥γq_j, choose the two exclusive ports with largest assigned loads, or the only exclusive port when there is just one. Their combined load is at least

    2(D−E d*)/(j+1)≥d*,

because 2γ>β and j≫_(β') E. Root at this port or pair. Again at least d* good cliques disappear.

In the remaining case D<γq_j, root at any exclusive port of R. If its child has h≥4, all D good neighbors disappear, sufficient. If h=3 and q_(j-1)≤(1−ε/2)q_j, that also removes at least d* for j≥2β/ε. Otherwise by §3 at most D+2cM<γq_j+2cM surviving good cliques are nonentries, whereas > (1−ε/2)q_j survive. Thus > εq_j/2−2cM≥εq_j/4 entries occur, since q_j≥j/12 and j≫_(β') μ C².

Call a step productive if it removes at least βq_j/j good cliques. At every other step the entry lower bound applies. For each good clique at the start of this halving interval choose one exclusive port in its last good appearance within the interval. This port was present at every earlier good appearance of the clique (nestedness), and every entry removes a distinct external neighbor. Total entry events in the interval ≤c q_u.

Suppose the intended conclusion q_r≤q_u(r/u)^β' fails. Monotonicity then gives q_j≥q_r>q_u/9, as r/u≥1/3 and β'<2. Every nonproductive step has >εq_u/36 entries, so their number B≤36c/ε. Multiply the productive-step factors and use monotonicity at all other steps:

    q_r ≤ q_u exp(−β sum_{j=r+1..u, productive} 1/j)
        ≤ q_u (r/u)^β exp(β(1+B)/r)
        ≤ q_u (r/u)^β'.

The harmonic-sum error follows by integral comparison. The last inequality uses β(1+B)/r≤(β−β') log 2, valid since r≥b/(3L)≫_(β') c. This contradicts failure. Hence the halving conclusion holds, implying (4) at rank r in place of u.

Starting at b, repeatedly halve until the first rank u≤b/L. It still has u≥b/(3L), so all steps and (3) were valid. But (4) gives

    q_u/u ≤ K0 C / L^(β'−1) ≤ 1/48,

contrary to (3). All quantitative conditions used are covered by b≥D_(β') μ C² L²: initial extraction requires a≫μC; exceptional-count and radius-two conditions need b≫μ C² L² and b≫C L²; the lookahead condition was explicitly reduced to that threshold; and all pair-load, entry and harmonic errors require b/(3L)≫_(β') μ C² or μ C. Floors and the fixed absolute rank thresholds are covered by enlarging D_(β').

Therefore A≤D'_(β') μ C^(2+2/(β'−1)), with a constant uniform in μ,C,A (include bounded ranks by enlargement). Choose β'=1+2/(2+η). Apply with C=max(1,m/A³); the prior abstract cubic lower bound implies m/A³≥c0 C for an absolute c0∈(0,1] at sufficiently large A. We obtain (T), extending to smaller A by reducing c_η. In the modular quotient case the abstract inputs hold on the whole-module quotient descendants; its edge count is at most that of H, and the cap μ is inherited by induced quotient descendants. The same proof applies.

## 5. Scope and checking

[Lean counting core](../sims/CodegreeClique58.lean) checks five statements: finite common-neighbor lower count, monotonicity, trimmed-pair adjacency, outside-clique touch cap, and forcing an edge by a large shared common-neighbor list. Local Lean 4.36.0-rc2 Std PASS; all five printed axiom reports are subsets of propext, Quot.sound. The [earlier UC geometry](../sims/UCliqueAttrition58.lean) checks eight local relational/metric statements at μ=1 and general sphere geometry; it remains a valid special-case certificate. The exact BFS recursion, large-clique covering, halving and asymptotic graph theorem are analytic, not fully Lean formalized. Independent nonauthor review and external priority assessment remain pending; no verified original count changes.
