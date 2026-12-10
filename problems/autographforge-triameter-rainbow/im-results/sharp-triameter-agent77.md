# Path counterexamples and the sharp corrected triameter bound

Agent 77, 2026-12-10. Original touch 200 is false by a classical path construction, **prior-implied, no novel solution count**. New sharp repair below is an author-level theorem pending independent review and literature priority.

## 1. Exact source and disproof

Pastorek, AutoGraphForge, frozen normalized list [line 506 at b036a06f06f71a1db30456c6dd8d83135850fbe7](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L506), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99:

    [   200] (nontrivial) ⇒ triameter ≤ (((23/6) · two_rainbow_domination_number) + (-5/3))

GraphCalc's [classics](https://graphcalc.readthedocs.io/en/stable/_modules/graphcalc/graphs/invariants/classics.html) implements triameter as the maximum of the sum of three pairwise shortest-path distances over distinct triples; connected graphs only. Its [domination module](https://graphcalc.readthedocs.io/en/stable/_modules/graphcalc/graphs/invariants/domination.html) uses singleton red or blue labels, or uncolored, with every uncolored vertex adjacent to both colors. Standard set-valued rainbow domination also permits a vertex carrying both colors; the counterexample works for both semantics.

For every integer w>=2 consider P_(2w-1) on vertices 0,...,2w-2 with edges between consecutive integers. Label even vertices alternately red and blue, leave odd vertices uncolored. Every uncolored vertex has one neighbor of each color, so the minimum weight is at most w. Under singleton semantics the two endpoints must be colored and no two consecutive uncolored vertices are possible, so the minimum weight is exactly w. Distances on the path equal |i-j|; for i<j<k their sum is 2(k-i), hence the triameter is 4w-4. The proposed bound fails for w>=15, since

    (4w-4) - ((23/6)w-5/3) = (w-14)/6.

In particular P29 is an exact connected counterexample, triameter 56 and weight 15, with proposed RHS 335/6=55+5/6. The violation is unbounded on paths. This follows from the classical path rainbow formula (Brešar and Kraner Šumenjak, *On the 2-rainbow domination in graphs*, Discrete Applied Mathematics 155 (2007), 2394–2400, [DOI](https://doi.org/10.1016/j.dam.2007.07.018), also stated as Lemma 2.1 in Wu and Xing's later work on the difference of 2-rainbow and Roman domination). The explicit singleton construction supplies the exact source-semantics bridge. Do not count as a novel original solution. No claim P29 is smallest among all graphs.

## 2. Sharp universal repair

**Theorem.** For a finite connected graph G of order at least 3 and a 2-dominating set D (every vertex outside D has at least two distinct neighbors in D), let w=|D|. Then

    tr(G) <= 6                    if w=2,
    tr(G) <= 4w-4                 if w>=3.

Both branches are sharp at every w. Consequently the same piecewise bound holds with ordinary 2-domination number, singleton 2-rainbow domination number, and standard set-valued 2-rainbow domination number. The sharp affine bound uniformly over w>=2 with leading coefficient 4 is tr<=4w-2.

**Proof.** Necessarily w>=2. For w=2, all outside vertices are adjacent to both D vertices, hence all pairs of vertices are at distance at most 2 (also true if D contains all vertices). This proves tr<=6.

Suppose w>=3. Fix a triple of distinct terminal vertices X. We will build a connected subgraph containing X with at most 2w-1 vertices, implying the sum of the three G-distances is at most 4w-4: take a spanning tree of the subgraph, whose three terminal-to-terminal paths use each edge at most twice. Let U=V minus D, t=|X intersection U|.

Delete all U-U edges from G to form H, whose c connected components have D-sets D_i of sizes d_i>=1. Every U retains at least two D neighbors. Any edges of G between distinct H-components are U-U. The quotient graph of components is connected. Choose a spanning tree of this quotient and one corresponding original U-U edge per tree edge. Let P_i be the set of endpoints of these chosen edges in component i, together with all U terminals in that component (call these portals). Thus sum |P_i|<=2(c-1)+t. If c>=2 each P_i is nonempty and d_i>=2. If c=1 and t=0, P_1 is empty; otherwise all P_i are nonempty.

**Local connecting lemma.** In H_i, start with the induced graph on D_i union P_i. Each of its components contains a D-vertex (each portal has at least two D-neighbors). Write r_i = d_i minus its number of components. Thus r_i>=1 for nonempty P_i. Add unused U vertices one by one to connect this graph: while disconnected, H_i connectivity ensures some unused U has neighbors in two or more current components, because H_i has no U-U edges. Such an addition lowers the component count by at least one, so at most d_i-r_i-1 extra U are needed. We have constructed a connected local graph containing D_i and P_i using at most

    2d_i+|P_i|-r_i-1

vertices. Connecting these local graphs with the chosen quotient edges yields a connected graph containing all terminals. If all P_i are nonempty, its vertex count is at most

    2w + t - 2 - sum_i (r_i-1).                   (1)

If c=1,t=0 the local lemma directly gives at most 2w-1. Thus t<=1 is done. For t=2 we need save one vertex from 2w; for t=3 we need save two from 2w+1.

**Rank-one portal replacement.** When r_i=1 and P_i is nonempty, exactly one component of the induced graph on D_i union P_i has two D vertices, with all other components having one. Every portal must be in that single nontrivial component, so all have precisely the same two D neighbors. If no D terminal lies in component i, we can discard the local graph and use just the portal set and either one of those two D neighbors. It is connected, retains every chosen quotient endpoint and every terminal in the component, and uses |P_i|+1 vertices. Compared with the local bound 2d_i+|P_i|-2, this saves 2d_i-3>=1. All savings are additive across components.

**Case t=2.** If some r_i>=2, (1) suffices. Otherwise every r_i=1. If c>=2, at most one component contains the single D terminal, so use rank-one replacement in a different component. If c=1, every portal (the two U terminals) has the same pair A of D neighbors. Consider the connected graph K on D in which two vertices are joined if directly adjacent in H or have a common U neighbor. Contract A to a single vertex. If the D terminal belongs to A, both U terminals connect to it directly. Otherwise choose a shortest path from the contracted pair to the D terminal in this graph on w-1 vertices, of length at most w-2. Lift it to a walk in H of length at most 2(w-2) starting at one vertex of A: each K-edge lifts to a path of length at most two, and the contracted pair occurs only at the start. Attach the two U terminals to that start vertex. The resulting connected subgraph has at most 2(w-2)+2=2w-2 edges after taking a spanning tree, as required.

**Case t=3.** All terminals are U. If c>=2, then (1) already saves two if some r_i>=3 or at least two r_i>=2. Otherwise either all ranks equal one, in which case replace in two components, or exactly one rank is two, in which case replace in any other component. This gives the required savings.

It remains c=1,t=3. If r_1>=3, (1) suffices. If r_1=1, all three portals share two D neighbors and a three-edge star connects them, which is within 2w-2 for w>=3. If r_1=2, the components of the induced graph on D union P_1 partition D into either one triple and all singleton blocks, or two pairs and singleton blocks. Every portal has at least two neighbors within one nonsingleton block.
- Triple case: any two portal neighborhoods intersect (subsets of size at least 2 of a triple). Connect the first portal to each of the other two by a two-edge path through a common D neighbor. The union has at most 4 edges, at most 2w-2.
- Two-pair case: if all portals belong to one pair, use a three-edge star. Otherwise contract the two pairs in K, which is connected as above, giving a graph on w-2 vertices. Choose a shortest path between the contracted pairs (length at most w-3). Lift to a walk of length at most 2(w-3) between some vertices of the pairs; neither contracted pair is an internal vertex. Attach each of the three portals to the endpoint in its own pair. The resulting union contains a spanning tree on its used vertices with at most 2(w-3)+3=2w-3 edges.

This exhausts the possibilities. For every terminal triple a connecting tree with at most 2w-2 edges exists, proving the bound. QED.

**Sharpness and implications.** K_(2,3) has 2-domination number and both rainbow numbers equal to 2; three vertices in the larger part have pairwise distance 2, so tr=6. For w>=3 the path P_(2w-1) has tr=4w-4 and an explicit weight-w labeling. The 2-domination number is w by the same endpoint/nonconsecutive argument. Thus the exact maximum tr for each 2-domination or singleton rainbow value w is attained. No affine leading coefficient less than 4 can work because the paths are unbounded; at coefficient 4 the intercept cannot be below -2 because K_(2,3) attains 6 for w=2.

To extend to ordinary set-valued rainbow weight w, replace each doubly labeled vertex by two adjacent true twins, assigning one color to each. Replicate all incident edges between corresponding fibers; original vertices embed by one representative each. Any path projects to a walk in G of no greater length (delete repeated consecutive vertices), so distances among representatives are exactly original distances. In the expanded graph each uncolored vertex has two distinct colored neighbors, and the colored set has exactly w vertices. The bound just proved for the expanded graph bounds the original triameter. This proves the ordinary set-valued version; paths attain it as well (the classical path formula or the bound itself supplies the matching lower weight).

## 3. Lean and literature scope

[Tri77.lean](../sims/Tri77.lean) (Lean 4.36.0-rc2) checks the literal P29 alternating-color certificate, exact weight and maximal path-distance triple sum, strict negation of the released bound, all-w numerical violation threshold, and scalar portal-count/tree-perimeter inequalities. Ten declarations kernel-checked with only standard axioms (or no axioms). The general connected-subgraph proof above is analytic, not claimed end-to-end formalized.

Scoped searches for triameter versus 2-domination/rainbow did not locate the sharp corrected theorem; related work includes Das and Abdioğlu, *On Triameter of a Graph*, 2025, and the established 2007 rainbow path formula. **Priority HOLD for the stronger sharp repair**, independent mathematical review pending. The original inequality is already disproved by classical paths and does not receive a new candidate count.
