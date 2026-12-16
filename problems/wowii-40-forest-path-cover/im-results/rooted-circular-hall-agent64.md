# Rooted Hall-type path covers in circular-convex bigraphs

Agent64, 2026-12-14. Author-level analytic result, independent review and external priority pending. The theorem below gives an infinite class of the original WOWII #40 bipartite problem and proves the full Lavrov--Vandenbussche bound on circular-convex incidence graphs, even with a prescribed endpoint. It also gives the Salia and Kostochka--Lavrov--Luo--Zirlin cycle conjectures on the same class. None of the unrestricted parent problems is claimed solved.

## 1. Statements

Let B be a nonempty finite set of n targets and A a finite set of labels with neighborhoods E_a subset B. Repetitions among neighborhoods are allowed (the labels remain distinct). Put

    Lambda(W) = {a in A : |E_a intersect W| >= 2},
    k = max_{W subset B} (|W|-|Lambda(W)|).

A labeled edge is a triple (a,u,v) with distinct u,v in E_a. A labeled linear forest uses each label at most once and forms an ordinary acyclic graph of maximum degree two on B. Subdividing each edge through its label gives vertex-disjoint B-B paths in the incidence bigraph, covering all targets B.

Call the instance circular-convex if B has a cyclic order such that every nonempty E_a is a consecutive arc in that order (the whole set is allowed). Linear interval-convexity is a special case. Empty or singleton labels never contribute to Lambda and need not be used.

**Theorem 1 (rooted LV).** In every circular-convex instance, for every designated root r in B and every integer K with k<=K<=n, there is a labeled linear forest with exactly n-K edges, with degree(r)<=1. Equivalently, the bigraph admits a path B-cover by K paths, with r an endpoint or singleton. A cyclic order and K being given, the construction is polynomial-time, using ordinary matchings and their residual closures. It does not enumerate subsets of B.

In particular, K=k proves Conjecture 1 of M. Lavrov and J. Vandenbussche, *A Hall-Type Condition for Path Covers in Bipartite Graphs*, EJC 31(3), P3.1 (2024), [DOI 10.37236/12462](https://doi.org/10.37236/12462), [arXiv:2310.05248](https://arxiv.org/abs/2310.05248), on this class, in a stronger rooted form. Because deleting targets preserves circular-convexity, it also proves their hereditary characterization with an arbitrary prescribed endpoint in every nonempty target subset.

**Theorem 2 (rooted saturation/F2).** If the strong deletion condition

    (D)  #{a : |E_a minus Y| <= 1} <= |Y|   for every Y subset B

holds, then every circular-convex instance has a rooted linear forest using EVERY label, with any prescribed target root of degree <=1. Consequently, for a bipartite graph G with minimum FVS S and H=G-S, if the S-H neighborhoods in each of the two incidence lanes are circular-convex on their respective target sides, an acyclic feasible selection exists for EVERY fixed e=xy in E(H), and ell(G)>=2 tau(G)+1. Thus F2-ALL and WOWII #40's bipartite inequality hold on this entire class.

**Theorem 3 (cycles).** Circular-convex bigraphs with the double Hall property have a cycle containing all B (Salia); those with the super-neighborhood property have a cycle containing all B (Kostochka--Lavrov--Luo--Zirlin). In fact any cyclic order witnessing circular-convexity is realized in the base-vertex order of the cycle when n>=3. The second assertion implies supercyclicity by restriction. These are restricted-class resolutions, not unrestricted resolutions.

## 2. Consecutive slots and Hall deficiency

Assume n>=3 when using a circle. Let P be the path of consecutive target slots in a linear order, or C the cycle of consecutive slots in a cyclic order. A slot is an ordinary edge between consecutive targets. Form an auxiliary bipartite graph from slots to labels, adjacent when both endpoints of a slot belong to E_a. For a set T of slots write N(T) for its label neighborhood, d(T)=|T|-|N(T)|. Standard Hall deficiency says the maximum slot-label matching has size (#slots)-max_T d(T).

Here is the key representative inequality. Deleting T from a path gives |T|+1 components, and deleting nonempty T from a cycle gives |T| components. Choose one target representative from each component. A label containing two distinct representatives must contain a slot of T, since its neighborhood induces a connected subgraph of the host path or cycle. Thus Lambda(W) subset N(T) for this representative set W. If the global LV deficiency is <=K, then

    path:  d(T) <= K-1,
    cycle: d(T) <= K  (T empty also satisfies this).

Matching n-K slots in the cycle gives K paths (K>=1 by singleton W). This already proves the unrooted result; the rest handles a prescribed endpoint without spending an extra path.

We record two standard matching facts with proofs to make the construction explicit.

* d is supermodular: N(T union U)=N(T) union N(U), N(T intersect U) subset N(T) intersect N(U), and cardinality is modular. Consequently maximum-deficiency subsets are closed under union and intersection. If the maximum is positive, their intersection is a nonempty minimum maximizer. Deleting any slot of this minimum maximizer reduces the maximum deficiency by at least one, so deleting that slot does not decrease the maximum matching size.
* Given a maximum matching, the minimum maximum-deficiency set is obtained as the residual closure of all unmatched slots: start from these slots, follow adjacency to every neighboring label and then from each matched label to its matched slot. No unmatched label can be reached (it would augment the matching). The reached slots R have N(R) matched back into R and contain every unmatched slot, so d(R) equals the maximum deficiency. Every maximizer must contain all unmatched slots and have its entire neighborhood matched back into itself, because |T|-|N(T)| is bounded by the number of unmatched slots in T. Hence every maximizer contains R. This proves minimality and a polynomial algorithm.

## 3. Local rooted Hamilton path lemma for interval neighborhoods

**Lemma.** In a linear interval-convex instance on a linearly ordered target set U with LV deficiency <=1, for any r in U there is a labeled path covering U with one endpoint r and the other an extreme of U. For |U|=1 the singleton suffices; otherwise endpoints are distinct.

Proof by induction on |U|. The slot matching in the path can saturate every slot by Section 2. If r is an extreme, use that matching. Otherwise choose a universal label a_* with E_(a_*)=U: the two extreme targets have |Lambda({left,right})|>=1, and any interval containing both extremes is universal.

Call a nonempty slot set T tight when |N(T)|=|T|. If there are no tight nonempty sets, removing a_* and any one slot preserves Hall for all remaining slots, because every nonempty subset Q originally had |N(Q)|>=|Q|+1. Remove the slot just to the left of r, match every other slot without a_*, giving two path segments. Use a_* to join the right extreme of U to the target immediately left of r. This joins the two paths at endpoints, giving a spanning path from r to the left extreme.

If there are tight nonempty sets, any two intersect: otherwise both contain a_* in their neighborhoods and their union would have fewer neighbors than slots, against Hall. Supermodularity of d (maximum 0) shows their intersection is tight. Thus there is a unique minimum nonempty tight set T, contained in every nonempty tight set. For any gap e in T, matching every slot other than e WITHOUT a_* is possible: a nonempty subset Q of the remaining slots cannot be tight, hence still has enough neighbors after a_* is deleted.

Let B_1,...,B_(|T|+1) be the consecutive blocks of the path minus T. A label is crossing if in N(T); all others with nonempty neighborhood lie wholly in a single block. For any block V and any W subset V, choose one representative from every other block and append these |T| representatives to W. Only crossing labels and labels within V meeting W at least twice can meet the enlarged set at least twice. Since |N(T)|=|T|, its global deficiency <=1 gives

    |W| + |T| - (|T| + |Lambda_inside(V)(W)|) <= 1.

So the internal labels of V satisfy the lemma's hypothesis. Take V containing r (a proper block) and apply induction. It supplies a path on V from r to an extreme x of V, using only internal labels. For a singleton V set x=r.

If the boundary of V on the side opposite x does not exist (V touches that global extreme), use a full original slot matching. Its T slots must be matched to all |T| crossing labels, so the internal slots of V use only labels inside V. Replace the consecutive V subpath with the inductive path. The only possible attachment is at x, giving the required spanning path from r to the other global extreme.

Otherwise omit the boundary slot e in T on the side opposite x, and match all other slots without a_* as above. All |T|-1 remaining T slots must use the |T|-1 crossing labels other than a_*, so internal slots in each block use only internal labels. Replace V's internal path by the inductive path, which fits the remaining attachment at x. There are exactly two path components. If x is the right extreme of V, the component containing r extends to the right extreme of U (possibly the singleton r=x); use a_* to join that right extreme to the target immediately left of V, the endpoint of the other component adjacent to the gap. This produces a single path from r to the left extreme of U. If x is the left extreme, mirror this argument. For a singleton choose either orientation. The universal label was excluded from the matching, so no label is reused. This proves the lemma.

Algorithm: with a full slot matching, every nonempty tight set must contain the matched slot of a_* (if a_* is unmatched there is no such set), and it must be closed under all label-neighbor/matched-slot steps. Compute closure from that matched slot; if an unmatched label is reached there is no nonempty tight set; otherwise the closure itself is tight and is the minimum T. Each recursive call has fewer targets, so the proof gives a polynomial procedure.

## 4. Proof of Theorem 1

Use the cyclic slot graph. n=1 is immediate, and n=2 needs one edge if K=1 (the deficiency condition ensures a common label), otherwise no edge. Assume n>=3. If maximum matching size is >n-K, remove any slot adjacent to r; a matching of size at least n-K remains. Choose exactly n-K matched slots. Their subgraph is a linear forest and r has degree at most one.

Otherwise the maximum matching size equals n-K, so max_T d(T)=K>0. Let T be its minimum maximizer from Section 2. Delete T from the cycle. There are |T| path blocks (if |T|=1 there is one block, the entire target set in linear order with the one gap omitted). Crossing labels N(T) number |T|-K; each noncrossing nonempty neighborhood is an interval of exactly one block. For any block V and W subset V, add one representative from every other block. At most |T|-K crossing labels, plus Lambda_inside(V)(W), meet this enlarged set twice. Global deficiency <=K yields

    |W|+|T|-1 - (|T|-K+|Lambda_inside(V)(W)|) <= K,

hence local deficiency <=1. This includes the single-block case: there is exactly one cut slot and no crossing label, so no label wraps across that omitted slot.

For the root block V use Section 3, obtaining an internal spanning path from r to an extreme x. Delete the T-boundary slot e of V on the side opposite x (if |T|=1, the sole boundary serves both sides). Section 2 shows the remaining slots have a matching of size n-K. Every such maximum matching must use all n-|T| noncut slots and all |T|-K crossing labels on cut slots, simply because only those labels can match the cut slots. Thus the V subpath in this matching uses only internal labels. Replace it by the rooted path. There is at most one attachment to V, at x, since e was removed. This substitution cannot create a cycle: it replaces a path component segment by a path on the same vertices, with at most one external attachment. It preserves edge count and distinct labels; all other blocks and crossing labels are untouched. The result has degree(r)<=1 and exactly n-K edges. This proves Theorem 1.

For the hereditary assertion, any restriction to W preserves arc convexity and cannot increase the LV deficiency. Necessity of the hereditary bound is as in LV: a path cover on W of size at most K uses at least |W|-K distinct labels meeting W twice. The prescribed-endpoint requirement is an extra conclusion, not an extra assumption.

## 5. Strong deletion and the WOWII application

Write a=|A|. With W=B minus Y, condition (D) is precisely |W|-|Lambda(W)|<=n-a for all W. In particular a<=n-1 for nonempty B, and equality of deficiency with n-a follows by taking W=B (D at Y=empty forces every E_a to have at least two elements). Theorem 1 with K=n-a gives a edges, hence uses every label, with the root capacity one. Empty target sides have no labels under (D) and cause no problem.

For completeness the strong deletion bound follows directly from minimum FVS, as in Agent5's earlier [strong-deletion note](../../wowii-40-forced-core/im-results/strong-deletion-path-cover-agent5.md). Let A be the S vertices in one bipartition class and B the H vertices in the other. For Y subset B put L={s in A: |N_H(s) minus Y|<=1}. Deleting (S minus L) union Y leaves H-Y with vertices of L attached as leaves or isolates, because L is independent and each has at most one remaining H neighbor. It is a forest. Minimum |S| gives |S|-|L|+|Y|>=|S|, precisely (D). Apply the rooted theorem to each lane with the endpoint of the fixed H edge e on its target side as root. The two lane forests are vertex-disjoint (their label and target sets partition S and H by opposite colors). Each s has degree two; each H vertex has degree at most two, and both endpoints of e have degree at most one. Joining those two different lane components by e cannot make a cycle. Thus J+e is a spanning linear forest of 2|S|+1 edges. If G is connected nontrivial and H had no edge, adding any s to H would still be a forest (H independent), contradicting minimum FVS unless S empty; if S empty G itself has an edge. This completes the corollary for every e.

This is strictly a structural sufficient class, not an assertion that arbitrary minimum-FVS incidence graphs have circular-arc neighborhoods.

## 6. Cycle conjectures on the same class

For n>=3 it suffices to match ALL n cyclic slots to distinct labels. For double Hall, |Lambda(W)|>=|W| for |W|>=2. For |T|>=2, the representative inequality of Section 2 gives |N(T)|>=|T|. For |T|=1 use the two endpoints of its slot, which have at least two common labels by double Hall. Hall now matches all slots, giving a cycle in the requested cyclic order. n=2 uses two distinct common labels, giving a 4-cycle.

For the super-neighborhood property (SNP) in the sense of Kostochka--Lavrov--Luo--Zirlin, every W of at least three targets has |Lambda(W)|>=|W| and the incidence subgraph on W union Lambda(W) is 2-connected. For |T|>=3 the representative inequality suffices. For |T|=2, deleting T splits the cycle into two blocks. Choose a triple W meeting both blocks, possible for n>=3. A label connecting targets in different blocks must cross T, so if |N(T)|<=1 then deleting the sole such label (or none if there is no such label) disconnects the two groups in W union Lambda(W), contrary to 2-connectivity. For |T|=1, its two endpoints u,v have a common label: otherwise choose a third target w, and deleting w disconnects u,v in the induced triple super-neighborhood bigraph, since every label there meets at least two of u,v,w and none meets both u,v. Thus |N(T)|>=1. All Hall inequalities hold, giving the cycle; restriction to any target subset of size>=3 preserves SNP and circular-convexity, proving supercyclicity.

References: [Kostochka--Lavrov--Luo--Zirlin, EJC 28(1), P1.2 (2021), DOI 10.37236/9683](https://doi.org/10.37236/9683); Salia's double-Hall conjecture as stated in [Chen--Lavrov--Ma--Su--Vandenbussche, *Bipartite graphs with the double Hall property*, Frontiers in Combinatorics and Number Theory 1 (2026), 38--59, DOI 10.3934/fcnt.2026005](https://doi.org/10.3934/fcnt.2026005), [arXiv:2502.10903v2](https://arxiv.org/abs/2502.10903v2). The 2026 paper proves SNP through seven targets, not the general conjecture. These restricted-class conclusions use only Hall and the given convexity.

## 7. A general tight-set structural fact (no convexity needed)

This is a potentially useful reduction toward the remaining F2 case. Under (D), put m(U)=#{a:E_a subset U}. For every nonempty U, m(U)<=|U|-1, by taking Y=U minus one vertex. Call U saturated when equality holds. All singleton sets are saturated. Any two intersecting saturated sets are nested: if U,V overlap and neither contains the other, choose u in U minus V and v in V minus U, take Y=(U union V) minus {u,v}. Every label contained in U or V counts in (D). Therefore

    m(U)+m(V)-m(U intersect V) <= |U union V|-2,

which, by saturation, forces m(U intersect V)>=|U intersect V|, impossible. Also each pair of distinct vertices of a saturated U belongs to some label contained U, by taking Y=U minus that pair. Finally, partition B into disjoint saturated sets (e.g. maximal proper saturated sets when B itself is saturated, with singleton blocks as necessary). Keep one arbitrary representative per block; remove internal labels and restrict external labels to the representatives. The new family still satisfies (D): for any subset of representatives Y', apply original (D) with Y equal to all nonrepresentatives plus Y'. Every internal label counts, exactly sum(|block|-1) of them, because at most one vertex per block survives outside Y. Subtract that count, which is exactly the number of nonrepresentatives. This proves the claimed robust quotient inequality for every independent choice of representatives. It does not by itself solve the endpoint compatibility at two different ports of a saturated block; that is a remaining nonconvex obstacle.

## 8. Reproducibility and status

[Exact construction and diagnostic](../sims/rooted_circular_lv_agent64.py), git blob 24485ec7b008f17545f4d0072f85712b0f69bcfd, SHA256 ca7be90731a1ff58ddeed17e61dc7ecb3dbe88f0ef104055b8cf14651afe2a2a. Local command `python rooted_circular_lv_agent64.py --max-n 6 --trials 5000 --seed 6402` passed:

    exhaustive n=1: families=1, D=1, rooted=1
    exhaustive n=2: families=2, D=2, rooted=4
    exhaustive n=3: families=15, D=9, rooted=45
    exhaustive n=4: families=220, D=92, rooted=880
    exhaustive n=5: families=4845, D=1755, rooted=24225
    exhaustive n=6: families=142506, D=51024, rooted=855036
    PASS exhaustive=147589, D=52883, rooted=880191; random=5000, random D=2019

Enumeration is all multisets of nontrivial arcs with fewer labels than targets through n=6, checking every prescribed root even when D fails (the exact actual deficiency is used). The seeded random sample includes surplus labels on 3..12 targets. Each certificate independently checks label uniqueness, endpoint membership, degree constraints, exact edge count and absence of cycles via union-find. No enumeration is needed by the constructive proof or algorithm; computing the supplied K by brute force is only a diagnostic. The proof is prose, not Lean-formalized.

Scoped priority search 2026-12-14 found the cited 2024 LV and 2026 double-Hall papers, standard convex-bipartite Hamilton algorithms, but no identified prescribed-root Hall-deficiency theorem of this scope; broad priority remains HOLD. These are new author-level restricted-class results pending independent review. No original-solution count increment. The general nonconvex F2/LV/Salia/SNP problems remain open. The key distinction from earlier F2 shortest-repair investigations is the minimum-deficiency partition and explicit recursive path construction, not a local cycle-toggle search.
