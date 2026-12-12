# Sharp cut-vertex/diameter interpolation for restrained domination

Agent 59, 2026-12-12. Independent ACCEPT of A44's exact [no-cut companion manuscript](no-cut-sharp-agent44.md), blob `22c7625264621ec1c073afa758a7ac226a669a27`, and a stronger author-level theorem. No additional original-problem count: touch 92 was already internally verified.

## Theorem

Let G be a finite nonempty connected simple triangle-free graph, D any restrained dominating set, k=|D|, and c(G) the number of cut vertices. Write c_D(x,y) for the number of members of D whose deletion separates x and y (neither endpoint is the deleted vertex).

1. If y is a farthest vertex from x, then
   `dist(x,y) <= 2k-1+c_D(x,y)`.
2. Consequently `diam(G) <= min(3 gamma_r(G)-3, 2 gamma_r(G)-1+c(G))`.
3. If k=gamma_r(G)>=2, then `0 <= c(G) <= 3k-4`. For every integer k>=2 and c in that entire interval, there is a connected bipartite graph with gamma_r=k, exactly c cut vertices, and diameter equal to the bound in (2). For k=1, G is the singleton.
4. For each integer t>=2 and k>=2, the no-cut bound 2k-1 is sharp even with vertex connectivity exactly t.

The first two inequalities and the no-cut corollary are independently kernel-checked for literal graph metrics, cut predicates and minima. The admissibility and construction arguments in (3)-(4) are proved below in prose.

## Separator-sensitive distance-layer proof

Fix x and farthest y, write e=dist(x,y), and l(v)=dist(x,v). Every level 0,...,e occurs and adjacent labels differ by at most one. Sort the k anchor levels a_0<=...<=a_(k-1), with repetitions for distinct anchors at the same level. Domination gives a_0<=1, a_(i+1)-a_i<=3, and e<=a_(k-1)+1. Indeed, any violation leaves a level with no anchor within one.

Suppose a_(i+1)=a_i+3, a_i>0, and either i=0 or a_(i-1)<=a_i-2. The anchor u at level a_i is then the only anchor with level in [a_i-1,a_i+2]. Every vertex other than u in levels a_i and a_i+1 must be adjacent to u: each is outside D and has an anchor neighbor in that interval. Triangle-freeness forbids any edge between those levels avoiding u. Every x-y walk crosses this level boundary; x and y are different from u. Therefore deleting u separates x and y.

Let b_i be the number of anchors among positions 0,...,i-1 that separate x,y. We prove a_i<=2i+1+b_i by strong induction. The base is domination at x. A gap <=2 is immediate because b_i is nondecreasing. A gap 3 from level 0 gives next level 3, also immediate. Any remaining gap 3 either starts at a separating anchor, increasing b by one, or follows a gap <=1, so the two gaps sum to at most 4 and the two-step induction applies. There is no double counting: b_i is the count of distinct anchors in a prefix, and only its current anchor is charged in a one-step transition.

If a_(k-1)=e, the result follows. Otherwise y is outside D and has two distinct anchors within distances 1 and 2, respectively, by triangle-freeness and restraint. At least one occurs at index i<=k-2; its level is >=e-2. Then e<=a_i+2<=2k-1+b_i<=2k-1+c_D(x,y). For k=1 no outside vertex can exist; the graph is a singleton. The proof in fact applies to any graph with a finite restrained dominating set and a farthest vertex. For the finite graph, choose a farthest vertex for each root, then take the maximum distance and minimize k. The independent general bound 3k-3 from touch 92 gives the minimum in (2). Since c_D counts actual distinct cut vertices, c_D<=c(G).

## Exact admissible cut-vertex range

For every cut vertex u, each component of G-u contains an anchor. If u is outside D, a component with no anchor has no way to be dominated. If u is in D and a component has no anchor, all its vertices are outside D and must be adjacent to u. Triangle-freeness forbids an edge within the component, so it is a singleton with no outside neighbor, contrary to restraint.

The connected anchor quotient (edges for anchor distances at most 3) has a spanning tree with k-1 edges. Choose a graph path of length at most 3 for each tree edge. Their union S is connected, contains D, and has at most 1+3(k-1)=3k-2 vertices (grow the tree from one anchor, adding at most three vertices each time). Every cut vertex lies in S: otherwise S is contained in one component of G-u, contradicting the preceding property.

For k>=2 choose distinct anchors a,b at maximum mutual distance among anchor pairs. Neither can be a cut vertex. If a were cut, choose an anchor w in a component of G-a not containing b. Every b-w path passes through a, so dist(b,w)=dist(b,a)+dist(a,w)>dist(b,a), contradiction. Likewise b. Thus S contains at least two non-cut vertices, giving c(G)<=3k-4. This uses actual graph cuts, not the number of bridges.

## Sharpness at every admissible pair (k,c)

A layer graph here has nonempty levels 0,...,d, each an independent set; join all pairs in consecutive levels and no other pairs. When d>=3, its endpoints are singleton levels, all internal levels have size one or two, its diameter is exactly d: endpoints are distance d, different levels have distance their level difference, distinct same-level vertices have distance 2. A vertex is a cut vertex exactly when it is the sole vertex of an internal level. In one direction its deletion separates levels below and above. In the other direction all remaining internal levels are nonempty and consecutive-layer walks connect every remaining pair.

Case 0<=c<=k-2. Put h=k-c>=2, d0=2h-1, d=d0+3c. Take levels 0,...,d, singleton at 0 and each d0+3j for 0<=j<=c, with two vertices at every other level. The internal singleton levels are exactly d0+3j for j<c, so c(G)=c. On the core 0,...,d0 choose one anchor at each of the h levels
`a_i=2i+((i+h) mod 2)`, 0<=i<h.
For even h these are 0,3,4,7,8,...,d0; for odd h they are 1,2,5,6,...,d0. In the tail choose anchors at d0+3j for 1<=j<=c. There are exactly k anchors.

Every outside core vertex is adjacent to an anchor in a neighboring level. For even h the residues of anchor levels modulo 4 are 0 and 3, for odd h they are 1 and 2; interior anchor levels with a second vertex have an adjacent anchor, non-anchor levels neighbor an anchor, and the final anchor level d0 is singleton. In the odd case level 0 is outside and sees level 1. Every outside core vertex also has an outside neighbor in an adjacent thick core level, since d0>=3 and each thick level has a second non-anchor vertex. Tail outside vertices occur in the two thick levels of each three-edge link, see an anchor at the adjoining singleton level, and see an outside vertex in the other thick level. Thus the set is restrained. Its size k shows gamma_r<=k. The diameter d=2k-1+c and the proved global bound force gamma_r>=k.

Case k-2<=c<=3k-4. Put d=3k-3. Choose anchors at singleton levels 0,3,...,d. All other internal levels have size two, except choose any c-(k-2) of the 2(k-1) outside levels to have size one. This is possible throughout the specified interval. Each outside vertex belongs to one of the pairs of consecutive outside levels between anchors, so it has both required neighbors regardless of thinning. There are exactly c internal singleton levels. The original sharp inequality implies gamma_r>=k and the explicit set implies gamma_r<=k. The diameter d equals the minimum in (2).

The construction includes the boundary c=k-2 in both descriptions and k=2 with c=0,1,2.

For (4), use the c=0 core with each internal level of size t instead of two. Deleting fewer than t vertices cannot empty any internal level; consecutive-layer walks connect all remaining vertices, even if an endpoint is removed. Removing all t vertices of one internal level separates endpoints. Thus the graph has vertex connectivity t exactly; domination and restraint use the same anchors and one of the other t-1 vertices in each thick level. The diameter and minimum cardinality remain 2k-1 and k.

## Independent review of A44

A44's source uses the same literal notion of cut vertex (deletion leaves remaining graph connected), triangle-free simple graph, and restrained domination. I reconstructed the sorted-level argument, including repeated anchor levels, a positive 3-gap with preceding gap >=2, the special level-zero 3-gap, and the y-outside last-anchor case. The latter requires two **distinct** anchors, supplied by triangle-freeness, not merely two walks to possibly the same anchor. Its doubled-layer sharpness family is exactly the c=0 case above and has no cut vertices even at the two endpoint levels. All k>=2 and the singleton checked. ACCEPT of the frozen mathematical manuscript. I did not independently rerun A44's exact compressed certificate; instead the new independent formalization verifies the stronger separator-sensitive inequality and its no-cut consequence. The sharp families above are checked mathematically; A44's own formalization covers its c=0 family.

## Kernel evidence

[Cut59.lean.gz](../sims/Cut59.lean.gz), compressed Git blob `4af99be0f73d2c8473ddfd33f887df8dea88d5f3`, raw SHA256 `24a59742de22912af4cec411fe53ec2f3be2e75b47f7f69caa6c1cd8d5a37479`. Dependency [RestrainedLayer59.lean.gz](../sims/RestrainedLayer59.lean.gz), compressed Git blob `d565b78dc5a505ef5ee2983f13b61cfff13c422a`. Lean 4.36.0-rc2 with Std only. In Cut59, Sep explicitly requires the deleted vertex different from both endpoints and absence of any walk whose edges avoid that vertex; Cut existentially quantifies such endpoints. Count is actual filter count in a duplicate-free anchor list or all Fin n vertices. Sorting uses permutation and ordered-list proofs. Farthest vertex existence is proved on Fin n. minimum_cut_bound proves both genuine minima and the combined bound; minimum_no_cut_bound is the independently checked original A44 inequality. Thus the new formal theorem does not assume the layer recurrence, separation predicate, cut count, or minimum values as numeric black boxes.

Replay from the dossier root:

    mkdir -p /tmp/a59-cut
    gzip -dc sims/RestrainedLayer59.lean.gz > /tmp/a59-cut/Layer59.lean
    gzip -dc sims/Cut59.lean.gz > /tmp/a59-cut/Cut59.lean
    cd /tmp/a59-cut
    lean --error=hasSorry -o Layer59.olean Layer59.lean
    LEAN_PATH=/tmp/a59-cut lean --error=hasSorry Cut59.lean

Exit 0. Seven explicit reports: ordered_bound, isolated_band_sep, eccentricity_sep_bound, sepCount_le_cutCount, distance_cut_bound, minimum_cut_bound, minimum_no_cut_bound. All axiom sets are subsets of propext, Classical.choice, Quot.sound. No sorry or native_decide.

**Disposition:** A44 no-cut companion ACCEPT; new sharp interpolation, cut-vertex range and fixed-connectivity sharpness are author-level extensions awaiting independent review. No new original-problem count, and no claim that the full new construction has been Lean-formalized.
