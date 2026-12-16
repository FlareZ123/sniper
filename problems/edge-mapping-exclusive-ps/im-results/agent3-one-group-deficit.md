# One-group odd atoms: sharpened waste, charge, and exact saturated-even subclass

Agent 3, 2026-12-12, directed issue #4549. Author-level partial research on Problem 41. This does not claim to solve the unrestricted odd-budget problem or to add an original-problem count. All claims hold for open-image maps and thus also for closed-image maps.

## Model and statements

Use the finite simple active host H and disjoint two-element images f(ab) of [the dossier](../README.md). For each vertex b, C_b is the conflict graph on its neighbors: directed arc a→x means x∈f(ba) and bx is active, and an undirected conflict means at least one of the two arcs is present. The exact local independence number is t_b=α(C_b), including t_b=0 for isolates. Set k_b=5t_b−d_b≥0, K=Σ_b k_b and O=#{b:t_b odd}. The flag-atom and amalgamation theorem [A3](agent3-flag-atom-reduction.md) (blob f4b82339b2b894a772ce39c7c8284aff0e7b44ba) identifies inf K/(2O) with the universal odd-budget gap (O>0).

**Theorem.** (i) At any vertex, let q be the number of residual leaves (not belonging to a local K5), A the number of arcs from residual leaves into K5s, M the number of residual image slots missing the neighborhood, P the number of reciprocal residual conflict pairs, and W=M+P. Then
[
 2q+A+W\le10k,\qquad A+2W\le4k.
]
(ii) Let G be the vertices with t_b=1,d_b=5, and write g_p for the number paired with another such vertex, g_s for the number unpaired. Then the graph induced by G is a matching plus isolates and
[
 8g_p+10g_s\le5K.
]
(iii) If every odd local independence number is one (even values unrestricted), then
[
 45O\le68K .
]
(iv) If, in addition, every even-budget vertex is saturated (k_b=0), then **K≥O**, with equality possible only if every odd vertex has degree four. More precisely, writing L=Σ_{b:t_b=1,d_b≤4}(4−d_b), one has 5(K−O)≥2L. Equality is attained by disjoint K5 witnesses (and even saturated blocks if desired). This is an exact result for the specified subclass, not a proof of K≥O in general.

## 1. Local waste inequalities

Every local conflict graph is 4-degenerate in the sense that any induced subgraph has at most twice as many edges as vertices. Its K5s are vertex-disjoint (two overlapping K5s would violate that density bound), with exactly one arc on every pair and all two outgoing slots of each clique vertex used inside its own clique. There is no arc between different K5s. Write g for the number of these K5s. Thus q+k=5(t−g), and the residual undirected graph has exactly e_R=2q−A−W edges.

Use the local four-coloring and weighted orientation induction of [A9](agent9-sharp-odd-star-gap.md), exact blob cafd40354ee978e715f10c7eb932012014ad844d. In particular q≤4k (delete one leaf per K5; the remaining graph is K5-free, maximum average degree ≤4, hence 4-colorable by a minimum-counterexample/Brooks argument). For any independent set S of residual leaves, writing a_x for its outgoing arcs into K5s,
[
 \sum_{x\in S}(5-a_x)\le q+k.
]
Indeed choose a nonconflicting representative from every clique not entirely hit by S; each blocked clique consumes at least five such arcs. Discard one orientation of each reciprocal pair. The resulting outdegree o_x≤2−a_x. A9's weighted lemma for K5-free graphs of outdegree at most two gives an independent S with 10Σ_{x∈S}(3+o_x)≥14q−e_R. Since 3+o_x≤5−a_x, we obtain 2q+A+W≤10k. This use retains the reciprocal waste term, rather than only the original miss term.

For the second bound, choose a uniformly random ordering of the q residual vertices, keeping those preceding all their residual neighbors. Its expected (5−a_x)-weight is Σ_x(5−a_x)/(1+d_R(x)), at most q+k. By Cauchy–Schwarz and sqrt(5−a)≥sqrt(5)(1−a/8) for a=0,1,2,
[
 5(q-A/8)^2\le(q+k)(q+2e_R)=(q+k)(5q-2(A+W)).
]
For q=0 there are no A,W and the claim is trivial. Otherwise q+k>0, and the exact polynomial identity
[
 5(q-A/8)^2-(q+k)(5q-A-4k)
 =(4k-q)(k+A/4)+5A^2/64\ge0
]
yields A+2W≤4k. The new inequality is sharp locally: a K4 with no cross arcs and two wasted slots has k=1,W=2.

## 2. Source/target tags for one-group vertices

For any vertex v of local independence number one (all its neighbors conflict), create two tags per neighbor a as follows. A tag is an actual oriented image slot, recorded by its center, incident leaf, and image endpoint.

* If v is residual at a, tag both slots of edge av at center a.
* If v is in a K5 at a, two of the other four clique leaves are f(av). For each of the other two leaves b, f(ab) contains v by the unique local conflict. Tag slot (b,a,v).

The second kind always belongs to a residual source at b. In fact, if vb is absent it is a missed endpoint at b; if vb is present then the clique property at v and b∉f(va) force a∈f(vb). Thus there is a reciprocal pair of residual leaves a,v at b. The two tag families are separately injective. For a chosen set of alpha-one vertices, an overlap occurs precisely when the second-kind tag's source a belongs to the chosen set: it is then also a first-kind tag for a at b. Necessarily a has a K5 in C_a, so d_a=5 and a∈G.

Three mutually adjacent G vertices are impossible: the three local pairs would have exactly one directed hit apiece, whereas every hit on a triangle contributes twice by symmetry of f. In fact if v∈G has two G neighbors a,b, the conflict at v and internal images at a,b imply ab is active. Thus G induces a matching plus isolates.

For any common neighbor b of two G vertices v,w, their conflict at b is either reciprocal or absent. A hit would imply vw active by internal images at v,w; uniqueness at v,w forces the reverse hit. More explicitly when vw is active, f(vw) contains b iff neither hit occurs at b. Consequently the subgraph induced by G leaves at any center has maximum degree one, with every conflict reciprocal. A reciprocal pair cannot contain a K5 leaf.

Tag only G. There are 10 tags per v∈G and exactly two overlaps for every directed G-G incidence, hence 8g_p+10g_s distinct tags. At a center b let h be the number of residual G leaves and p the number of reciprocal pairs between them. The independent set of size s=h−p obtained from these disjoint pairs and isolates gives 5s≤q+k+A. Also p≤s. Write T for the number of distinct tags at b. First-kind tags contribute 2h, and every second-kind tag not overlapping the first family consumes a distinct missed slot or reciprocal pair, except that no reciprocal G-G pair can be used (both slots already first-kind). Only one nonoverlap tag can use a reciprocal pair, because its target is in G and its source is not. Hence T+p≤2h+W, and T≤3s+W. Combining the inequalities of §1,
[
 3q+3A+5W\le22k
]
(by adding q≤4k, 2q+A+W≤10k and twice A+2W≤4k), so 5T≤3(q+k+A)+5W≤25k. Summation gives (ii). The argument works with any even or odd budgets outside G.

## 3. Quantitative bound when every odd budget is one

Assume every odd t_b is one. Let h_i, i=0,1,2, count the degree-four alpha-one vertices with i neighbors in G. There cannot be more than two such neighbors since C_b is a clique and the induced G-leaf conflict graph is a matching. Let low count alpha-one vertices of degree ≤3, and K_E be the total deficit of even-budget vertices. Then
[
 h_0+h_1+h_2+2low+K_E\le K.
]
At a degree-four alpha-one vertex, A=0,W=2, all leaves residual. The tag bound of §2 is T≤2,4,5 according to i=0,1,2 (for i=2 there is one reciprocal pair). At a low vertex T≤2d≤6≤5k−4. The global tag count therefore strengthens to
[
 8g_p+10g_s+3h_0+h_1+4low\le5K. \tag{1}
]
If v,w is a G pair, the two image vertices of f(vw) are common neighbors and have no conflict between v,w in their local graph, so neither has alpha one. Each paired G vertex has at most two degree-four alpha-one neighbors; a single G vertex has at most five. Thus
[
 h_1+2h_2\le2g_p+5g_s. \tag{2}
]
Each degree-four alpha-one vertex adjacent to two G vertices is adjacent to a G pair. Count by pairs. If one pair v,w has two such common neighbors r,s, then their two image vertices x,y and r,s exhaust all four common neighbors. At x, f(xv),f(xw) are two-element subsets of {y,r,s} (exclude the opposite G vertex by uniqueness at v,w). They intersect, but v,w do not conflict at x. Hence v,w cannot both belong to K5s at x: those K5s would have to be distinct and their outgoing images disjoint. At least one of v,w is residual at x; similarly at y. These give at least four distinct first-kind G tags at even-budget vertices for every pair with two such common neighbors. They are distinct across pairs because the pairs are disjoint. Each pair accounts for at most two h_2 vertices, so 4h_2−2g_p is at most four times the number of pairs with two. The even tag capacity gives
[
 4h_2\le2g_p+5K_E. \tag{3}
]
Combining (1) with multiplier 14, the deficit bound with 61, (2) with 10, and (3) with 1 gives
[
 90(g_p+g_s+h_0+h_1+h_2+low)\le136K.
]
Since the sum is O, this is (iii). The simpler bound 25O≤38K is also valid using (1), the deficit bound without K_E, (2), and h_2≤g_p. The stated 45/68 is stronger.

## 4. Exact result with saturated even budgets

Continue to assume all odd values are one. Write U={v:t_v=1}, H=U\G and E=V\U. Thus H consists of alpha-one vertices of degree at most four. Now tag **all** U, not just G. There are 2Σ_U d_v tags before removing overlaps, and exactly two overlaps per directed incidence from G to U. If e_GE is the number of active edges from G to E, the distinct count is therefore
[
 T_{all}=2\sum_H d_v+2e_{GE}.
]
Suppose every vertex of E is saturated. All its leaves lie in K5s, so none of the tags can land there. All slots at H are residual (degree ≤4) and G has none. It follows that e_GE=0 and **every slot at every H is tagged**. This exact conservation is crucial: dropping the even-saturation assumption would invalidate the conclusion.

At a vertex a∈H with an even-budget neighbor e, the two slots of source ae at center a cannot be first-kind tags; both must be second-kind, hence each is a waste (miss or reciprocal). They are distinct wastes. At H, W=2d−binom(d,2)≤3. Thus a has at most one even neighbor. Furthermore for every U neighbor u of a, f(au) contains e: if f(ae) contains u then that hit is reciprocal, and if not then the local clique forces e∈f(au). In particular an H vertex with a U-neighbor edge whose two image endpoints are both in U has no even neighbor.

No G-G edge exists now: its image vertices would have t≥2 by §2, giving edges from G to E contrary to e_GE=0. Thus every G neighbor belongs to H.

Call a degree-four alpha-one vertex a *typed with parent p* if ap is active and both slots of f(ap) consume waste at a (each endpoint is a miss or reciprocal). The six local conflict pairs require six ordinary hits; exactly two of the eight slots are wasted. If a parent slot is a reciprocal, the corresponding reverse hit comes from the child. Thus every other edge ab must hit p (either by reciprocity or because the parent misses b). Its other endpoint is one of the three child neighbors, and these three other hits cover the three child pairs uniquely; they form a directed 3-cycle. This also proves uniqueness of the parent: every child-source edge has an ordinary, nonreciprocal hit to another child and cannot satisfy the parent condition.

**Root step.** For v∈G, every degree-four neighbor a belongs to H. The two image endpoints of f(va) belong to N(v)⊂U, so a has no even neighbor by the preceding argument. For each endpoint x, if ax is absent it is a miss at a. If ax is present, x∈U has a local clique, and uniqueness at v excludes a∈f(vx); thus v∈f(ax), a reciprocal at a. Therefore a is typed with parent v.

**Sibling separation.** Two typed degree-four vertices a,b with the same parent p, both having only U neighbors, cannot be adjacent. If ab is active, its image is {p,c}, with c a child neighbor of both a,b. In the unique child-pair conflicts at a,b this forces b∉f(ac), a∉f(bc), but c∈U has a local clique, contradiction.

**Propagation.** Process all G roots, then successively the typed vertices reached by following their child edges (all degree-four children of a processed vertex are processed/assigned together in the next generation). For a reached typed vertex a with parent p, any degree-four child b is not adjacent to p. If p is a root, b would be another typed child of p, contradicting sibling separation. If p is typed with parent r, b=r is ruled out by the induction invariant that a is not adjacent to its grandparent r; otherwise b is another degree-four child of p, already typed by the prior processing of p, again a sibling contradiction. In the root generation there is no grandparent condition. Now f(ab)={p,c} with both endpoints in U, so b has no even neighbor. The endpoint p misses N(b); for c, if bc absent it also misses, while if bc active, the unique child-pair hit at a gives b∉f(ac) and the clique at c gives a∈f(bc), a reciprocal. Both slots therefore consume waste at b, so b is typed with parent a. The nonadjacency just proved maintains the grandparent invariant. Parent uniqueness prevents conflicting assignments. No child of a can be a G vertex: a would already be typed with that G vertex as parent by the root step.

Let F be the set of all reached typed vertices. Every outgoing root edge (five per root) and every outgoing child edge from F (three per typed vertex) ends either at F or at a low alpha-one vertex (degree at most three). Each F vertex receives at most one such edge by parent uniqueness. A low vertex receives at most its degree, and d≤3(4−d) for d≤3. Hence
[
 5|G|+3|F|\le |F|+3L,
 qquad L=\sum_{a\in H}(4-d_a).
]
Since all even deficits are zero, K=|H|+L and O=|H|+|G|. In particular 5|G|≤3L and 5(K−O)≥2L. This proves the exact subclass theorem. Equality forces L=0 and G empty, so every odd vertex has degree four. Disjoint copies of the closed K5 alpha-one witness attain equality. No claim is made that every equality graph is that union.

## 5. Formal checks and boundary

Compressed source [OneGroupDeficit3.lean.gz](OneGroupDeficit3.lean.gz), Git blob ad023ddda887ad86aa06acfee458b7e3b0bc5788. Reproduce with gzip -dc OneGroupDeficit3.lean.gz > OneGroupDeficit3.lean followed by lean --error=hasSorry OneGroupDeficit3.lean (Lean 4.36.0-rc2, Std only). All 13 named declarations passed; axioms subset of propext, Classical.choice, Quot.sound. The 8 scalar checks include the polynomial identity, strengthened waste bound, local tag capacity, both mixture bounds, exact all-alpha-one tag conservation and final branch count. Five semantic local lemmas establish the waste tag, impossible three-G neighborhood, reciprocal-or-none rule, sibling contradiction and propagated child waste on arbitrary vertex types and symmetric adjacencies/hits. The full finite weighted independent-set and global tag/branch arguments are prose, not end-to-end kernel proofs. A9's weighted orientation induction remains an inherited input.

## Consequence for the research frontier

These conclusions narrow the search under the variational theorem: a flag atom improving K/O=1 cannot simultaneously have all odd local independence numbers one and every even vertex saturated. If all odd values are one, even with arbitrarily deficient even vertices the ratio cannot fall below 45/68. In the unrestricted problem the known uniform gap 2/9+epsilon and the lower construction remain the best unconditional bounds in the dossier. The remaining substantive routes are to control the cost of deficient even vertices in the propagation argument or to analyze genuinely higher odd-budget atoms. Independent mathematical/novelty review pending.
