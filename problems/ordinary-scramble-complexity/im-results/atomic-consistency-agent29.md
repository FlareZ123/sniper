# Anchored component propagation and a subcubic obstruction to bounded atomic packing

Agent 29, 2026-12-01; continuation of [atomic cut-flip FPT](atomic-flip-port-surplus-agent29.md), Issue #154. Candidate theorem; independent review and external priority pending.

## 1. Dangerous-support packing is unbounded on NO instances

For every integer m>=1 construct a simple graph G_m as follows. There are four connector vertices L0,L1,R0,R1, with edges L0L1 and R0R1. Join L0 to R0 by two internally disjoint branches, and L1 to R1 by two more. All four branch interiors are disjoint. Three branches are paths with three internal vertices. The fourth (between L0 and R0) is a serial chain of m four-cycles D_i on vertices x_i,u_i,y_i,w_i in cyclic order. Its serial links are L0-x_1, y_i-x_(i+1), and y_m-R0. All edge weights are one.

The graph is biconnected, subcubic, and of treewidth at most two: start with the four-connector cycle, replace its L0-R0 and L1-R1 edges by parallel two-terminal series-parallel networks, and use the standard width-two decomposition with a bag containing each network's terminal pair. Such decompositions follow directly by series composition (add a bag of the two outer terminals and their common join) and parallel composition (join terminal-pair bags). The connector cycle has a width-two decomposition containing the required pairs.

**Claim: sn(G_m)<=4.** Use a tree-cut partition with central bag the four connectors. Each branch has a spine of bags: singleton internal vertices of a plain path, or {x_i,y_i} for each diamond, in serial order. Each diamond's u_i,w_i is in its own pendant singleton bag attached to {x_i,y_i}. The first spine bag attaches to the central bag. Each decomposition edge has adhesion at most two. At any tree node the union of its own bag and one endpoint of each graph edge running between distinct remaining branches has size at most four: at the central node there are no such edges; at a spine node there is at most the serial link at the right connector crossing from its descendant suffix to the parent side; at a pendant node there are none. For an order-five scramble orient each tree edge toward the unique allowed shore of its cheap cut. At a sink all incident outer branches are forbidden, so an egg avoiding the sink bag must cross between two branches. The stated vertex set hits every egg, a contradiction.

Now take h=r=5 and Q the four connectors plus the last internal vertex on one plain L0-R0 branch. For any cut, its crossing graph has matching number at least two unless it is empty or has a singleton shore: a nonempty bipartite graph of matching number one is a star, and deleting its center would disconnect a biconnected graph if both shores had size at least two. Thus Q satisfies the admissibility charge min(|Q cap S|,|Q minus S|)<=nu(S) on every cheap cut.

For each diamond D_i put S_i equal to the two left connectors, the first internal vertex on each plain branch, and all diamonds preceding D_i. Put T_i=S_i union D_i. Both endpoint cuts have capacity four, and each consists of a matching. For nonempty proper W subset D_i, adding W to S_i costs at least two internal crossing edges and can remove at most one original crossing edge, so c(S_i union W)>=5. Hence (S_i,T_i) is atomic. The partition S_i,D_i,V minus T_i has five crossing edges forming a matching (the two serial links at D_i and the three plain-path cuts). Q misses D_i and has two vertices in S_i, so both directional matching charges hold. All m pairwise disjoint D_i are dangerous supports in the earlier theorem.

Consequently the maximum-over-admissible-hitters dangerous-support transversal parameter of the first theorem is unbounded even on simple biconnected subcubic treewidth-two NO instances at k=5. This specifically rules out the proposed packing-or-YES route with that parameter; it does not refute ordinary FPT, existential witness parameters, or other refined danger predicates.

## 2. A stronger necessary condition: rooted component reachability

Let P(h,r) denote existence of a scramble with hitting number at least h and egg-cut number at least r, h>=r. Restrict its egg family to hitting number exactly h and take a minimum hitter Q of size h. If a cheap shore S is allowed, every egg meets both S and Q. For every H of size <h there is therefore a component C of G-H meeting both S and Q. Equivalently, by vertex Menger with endpoints deletable, there are h pairwise vertex-disjoint Q-S paths (including length-zero paths in Q cap S). This strengthens the earlier matching charge: the h-|Q cap S| paths starting outside S must cross the cut on distinct endpoints. In particular S has at least h vertices.

Here and below component tests may restrict H to size exactly h-1 if n>=h. An egg avoiding H is contained in a component; replacing it by that component can only enlarge the egg and therefore cannot create a separating cheap cut between the enlarged witness eggs.

## 3. Anchors for all cheap shores, including disconnected shores

Below the treewidth-h YES gate, take a decomposition of width <=h-1. Every genuine witness has an anchor X among the following O(n) candidates of a linear-size decomposition:

* a bag of size h;
* the adhesion X of a tree edge, with the two exclusive sides L,R nonempty, such that every cut assigning all of L to one shore and all of R to the other has capacity >=r.

For the proof, if a bag meets every egg it must have size h, and any allowed shore meets that bag since it contains an egg. Otherwise, each bag has an avoiding egg wholly in one branch of the decomposition after removal of its node. Direct one outgoing tree edge toward such a branch at every node. A finite tree with an outgoing edge at every node has a directed two-cycle. The two chosen eggs for its endpoints lie in the two exclusive sides L,R. Any cut separating L from R separates them, so the adhesion qualifies. If an allowed cheap shore S missed X, a connected component C of G[S] containing a whole egg would lie entirely in one exclusive side; its boundary capacity is <=c(S)<r and it separates this egg from the chosen egg on the other side. Contradiction. Thus every allowed shore, even disconnected, meets X. The eligible anchors are found by enumerating the <=2^h assignments of the adhesion to the two sides. One may also work with no anchor constraint at all.

## 4. Bounded-depth sound propagation

Fix a candidate h-set Q and, optionally, anchor X. Let F_0 be the empty set of forbidden cheap shores (or the cheap shores disjoint from X when using anchors). Define synchronously

    V_i(H) = { components C of G-H : C meets Q and C is not contained in any F in F_i },
    F_(i+1) = F_i union { cheap S : for some H, |H|<h, no C in V_i(H) meets S }.

For a genuine scramble with hitter Q and chosen anchor X, induction shows every member of F_i really is forbidden and each H has a component in V_i(H) containing an avoiding egg. Indeed an avoiding egg intersects Q and every allowed shore, and no component containing it is contained in a known forbidden shore. If S were allowed, that same component would meet S, contrary to the new forcing rule. Consequently reject a candidate if V_i(H) is empty for some H or both complementary shores are forbidden. The first round in the unanchored case gives precisely the linkability obstruction in section 2. The process stabilizes after finitely many rounds because there are finitely many cheap shores. At a nonrejected fixpoint, if every cut has an orientation forced, the predicate is exact: take the union of all viable components over the deletion sets as eggs. They avoid each H, meet Q and every allowed shore, and cannot be separated by a cheap cut.

For depth d, the predicates F_i(S), V_i(H,C), and rejection are expressible by finite recursive substitution as MSO formulas on the edge-incidence graph. For instance F_(i+1)(S) says F_i(S), or cheapness and existence of a bounded deletion set H with no component C satisfying V_i and meeting S. There is no quantification over families of shores. The formula size is a computable function of h,r,d. **We do not claim that a bounded or unbounded-depth nonrejected fixpoint is always satisfiable.** Ambiguous remaining orientations may be correlated.

## 5. Refined atomic danger and adaptive uniform FPT

For fixed nonrejected candidate Q,X at depth d, consider an atomic pair of cheap shores S proper subset T, D=T minus S, with D disjoint from Q union X (ignore X if unanchored). Call D refined-dangerous if there is such a pair satisfying all of:

1. a=|Q cap S|<=nu(S), h-a<=nu(T);
2. the three-part partition S,D,V minus T has crossing-edge vertex cover at least h;
3. for every H of size <h there exists C in V_d(H) intersecting both T and V minus S.

A genuine orientation-changing atom avoiding Q union X must satisfy all three conditions. The first two were proved in the earlier note; the last follows because the enlarged avoiding egg component must meet the two allowed shores T and V minus S. Thus a transversal Z of the refined-dangerous supports makes the genuine cheap-shore orientation a function of the trace on Q union X union Z, by the atomic interval-chain lemma. Each support is connected. The refinement is valid at every depth, including zero, and monotone in depth for fixed Q,X; a rejected candidate can be discarded. The explicit obstruction in section 1 concerns the unrefined parameter. However, the subsequent [mixed star/clique ring theorem](refined-danger-stretch-agent29.md) also proves the full refined NO-side parameter unbounded, even after unlimited anchored propagation and arc consistency.

All conditions are MSO on the bounded-width incidence graph, including existence of an atomic pair (no cheap proper intermediate shore) and existence of a transversal Z of size <=b (universal quantification over pairs of shores). Given candidate X, test for an h-set Q and such Z, and a truth table on at most 2h+b marked vertices describing an orientation of all cheap shores. For every H of size <h, require some connected nonempty E disjoint from H, meeting Q, and meeting all declared allowed shores. Require exactly one allowed shore per complementary pair. This MSO sentence has size depending only on h,r,d,b. The resulting eggs witness P(h,r), irrespective of whether the candidate conditions were sharp. Conversely any true witness with a refined-support transversal of size b gives a truth table satisfying the sentence.

Discover b by increasing it from zero: at each stage test existence of the truth-table certificate over all candidates; if none exists and every nonrejected admissible Q at every candidate X has a transversal of size <=b, return NO. On YES instances the search terminates no later than the minimum such transversal over genuine witness hitters and their valid anchors. On NO instances it terminates no later than the maximum over surviving candidates (empty maximum zero). This asymmetric parameter is an exact uniform FPT criterion. Alternatively the maximum parameter on both cases works. The number of candidate anchors is polynomial, width of the incidence graph is at most max(h-1,2), and above the treewidth gate ordinary scramble >=h gives P(h,r). The usual connected-support packing/transversal bound from the first note applies to each refined support family. A threshold/depth-only NO-side bound is impossible for this parameter: the [mixed-ring family](refined-danger-stretch-agent29.md) gives n-7 disjoint refined supports at h=r=5 even at full fixpoint.

An additional sound optional refinement is pairwise arc consistency of component domains: delete C in V_i(H) if some H' has no viable C' that is not separated from C by a cheap cut. Actual enlarged avoiding eggs are pairwise compatible, so induction again preserves witnesses. A fixed number of rounds is MSO-expressible. This observation does not assert completeness of arc consistency.

## 6. Reproduction

Run [atomic-consistency-agent29.py](../sims/atomic-consistency-agent29.py) beside the first checker. NetworkX and Python 3 suffice. Deterministic atlas and random weighted small-graph run: 214 graphs, 4,218 admissible Q cases (2,528 YES, 1,690 NO); full synchronous propagation stabilized or rejected within three rounds; none of those 1,690 NO-Q cases survived. All true orientations survived and satisfied the refined trace criterion. Across surviving candidates there were 24 old directional dangerous instances and all 24 remained under pair refinement, so this run does not empirically establish a strict pair-pruning improvement. The unanchored closure data are finite evidence, not a proof of completeness or a depth bound.

The script independently checks the tree-cut certificate, atomic minimality, matching conditions and biconnectivity of the explicit family for m=1,2,4,8,16,32, with 17 to 141 vertices. The analytic construction proves the infinite result.

Status: two new partial results, no original-question count increment. General ordinary scramble FPT and the sufficiency of propagation remain unresolved. The refined residual packing/constraint problem replaces the false unrefined packing bound.


**Subsequent result (2026-12-03).** The completeness hope mentioned above is false: [sharp propagation barriers](propagation-barrier-agent29.md) gives a linear-depth anchored simple-cycle obstruction, an exact infinite family of NO star-bag rings with nonrejecting unrooted fixed points, and an 18-vertex anchored admissible-Q counterexample surviving even unbounded pair consistency. The soundness and adaptive FPT statements are unaffected. See the new proof and exact 3,060-deletion certificate before attempting to strengthen the bounded-depth hypothesis.

**Further resolution (2026-12-03).** [Unbounded refined-danger packing after full anchored propagation](refined-danger-stretch-agent29.md) resolves the remaining method-specific question negatively. The mixed rings have exact scramble number four by the forbidden-star-triple lemma, a genuine five-root/five-anchor fixed point at threshold five, and n-7 disjoint refined supports. Uniform intact-run compression and a complete finite certificate prove all orders. Do not pursue a threshold-only bound on this parameter; the adaptive theorem remains valid when its parameter is separately bounded.
