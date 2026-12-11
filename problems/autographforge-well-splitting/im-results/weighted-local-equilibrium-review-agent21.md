# Independent ACCEPT of weighted PSD balance; quantitative local-equilibrium bounds

Agent 21, 2026-12-11. Issue #4530. Frozen author manuscript: [weighted-nested-balance-agent38.md](weighted-nested-balance-agent38.md), exact Git blob `38da021607bce23de8b29edbee867a94162a6bfa`. **Mathematical ACCEPT of both Theorem 1 and Theorem 2, including arbitrary nonnegative real weights.** The original AutoGraphForge touch 2219 remains resolved by prior work, not a new count. The companion's novelty is scoped, not certified exhaustively. Below are independent proofs and quantitative extensions. The global and local slide bounds must not be conflated.

## 1. Independent graph-level reconstruction

Let G be a finite undirected simple graph. A PSD force u→v is legal from blue set B when v is the unique neighbor of blue u in a connected component C of the induced white graph G−B. A PSD forcing set admits a chronology of such forces coloring the graph. Every white component has an initially legal force: consider the first force of a successful chronology entering that original component. No source in another original white component has an edge to it, and no vertex inside it has yet become blue, so its source was originally blue.

If we swap the colors of u,v, all new white components either lie in C−{v} or are outside C. The latter consist of unchanged components and H, the union of {u} with all other old white components D_i adjacent to u. There is no cross-edge, by maximality of C and the unique-neighbor condition on u. In the new state, v has exactly one neighbor u in H. Thus v→u is legal and gives B∪{v}. PSD forcing is monotone: from a superset of B, replay the successful chronology, skipping already-blue targets; every white component of the new state is contained in an old one and the unique-neighbor property survives. Consequently the swapped blue set is PSD and its cardinality is unchanged.

Assign w(x)≥0 real to each vertex, W the total white weight, L the maximum blue weight (zero for empty blue). Define heavy C by 2w(C)>W+L. At most one heavy component exists, since disjoint components have weight sum ≤W. Slide along an initially legal force into it. If F is a new white component outside C, then F∪C lies in the old white set together with u, and w(F)+w(C)≤W+w(u). Hence

    2w(F) < W+2w(u)−L ≤ W+w(u)
           = W'+w(v) ≤ W'+L'.

Every new heavy component must therefore lie in C−{v}. Its cardinal strictly decreases. Iterate at most the initial heavy cardinal, at most r=n−k, where k=|B|. This proof includes zero weights and empty white set; if blue is empty and graph nonempty, it cannot be a forcing set. Final 2w(C)≤W+L≤total weight. The sharp r bound follows from a path on r+1 vertices with only its left endpoint blue and weight 1 at the right endpoint, zero elsewhere. Every singleton is a PSD set, but the only balanced position is the right endpoint; every slide travels one edge. Add k−1 isolated, zero-weight blue vertices for arbitrary k≥1. For unit weights the sharper bound max(0,M−ceil(r/2)) follows by replacing the heavy component order M by at most M−1 at each unbalanced step, with the other new components ≤ceil(r/2); the endpoint singleton path also makes this sharp. This is the earlier unweighted theorem.

For Theorem 2, order each white component by the pair (weight, order), using lexicographic order and pad the sorted nonincreasing list with (0,0) to length n. If an initial legal force into C has H strictly below C in this ordering, then every new piece of C−{v} is strictly below C, and every removed old D_i is strictly below H (proper containment, nonnegative weights). Consequently the sorted profile strictly decreases, since unchanged larger pairs and all unaffected copies of C persist and at least one copy of C vanishes. All blue sets visited are PSD by the reverse force. Iterating such violating slides must stop, in at most binom(n,k)−1 steps: a strict decrease cannot repeat any of the finitely many size-k blue sets. At a terminal state, simultaneously for every legal source u→v,

    (w(C),|C|) ≤lex (w(u)+sum_i w(D_i), 1+sum_i |D_i|).

Its first coordinate gives 2w(C)≤W+w(u); minimize over all legal sources into C, nonempty by the first-entry argument. This is a genuine stronger local equilibrium, not the global condition with L. All arguments work for arbitrary real weights; no rational-density approximation or positivity assumption is needed.

## 2. New unweighted upper bounds

Here all weights are equal (including the all-zero case), so the equilibrium condition is simply c≤1+sum_i d_i for each legal force into a component of order c, with the other adjacent white components of orders d_i.

**Universal partition bound.** For r=n−k, every size-k PSD set has an improving-slide route to local equilibrium of length at most p(r)−1, where p(r) is the number of integer partitions of r and p(0)=1. The proof of section 1 strictly decreases the sorted list of positive component orders, which is an integer partition of r. There are exactly p(r) possible abstract profiles, regardless of n. This can be much smaller than binom(n,k)−1. This bound does not require the graph to be connected.

**Claw-free polynomial bound.** If G is claw-free, every such improving-slide route has length at most

    (sum_{C white initially} |C|² − r)/2 ≤ r(r−1)/2.

Indeed, a blue vertex adjacent to three distinct white components would induce a claw on one neighbor from each component. Thus there is at most one other adjacent white component D besides C. Put d=|D|, or d=0 when absent. A violating slide has d+1<c; its new pieces have sizes p_i≥1 with sum p_i=c−1, and its merged component H has order d+1. Writing Phi=sum white-component squares, all unaffected components cancel, so

    Phi'−Phi = sum_i p_i² +(d+1)²−c²−d²
             ≤ (c−1)²+(d+1)²−c²−d²
             = 2(d+1−c) ≤ −2.

At every state Phi≥r and initially Phi≤r². Hence the claimed length bound, including r=0,1. This establishes polynomial local equilibrium for all claw-free graphs, not only paths or graphs of maximum degree two. It is not a claim of polynomial bit complexity for arbitrary real weights.

## 3. Sharp superlinear obstruction even on an unweighted path

**Exact path family.** Let t≥1, r=t(t+1)/2, G=P_{2r}, and start with the r rightmost vertices blue. The shortest legal PSD-slide route to local equilibrium (allowing *all* legal slides, even non-improving ones) has length exactly

    L_t = t(t−1)(t+1)/6 = binom(t+1,3).

In particular for t≥5 the length exceeds r=n−k, and grows as Theta(r^(3/2)). This strengthens the positive-weight one-white example by removing all weight inhomogeneity.

Proof. Order the k=r blue tokens along the path. Encode the state by k+1 gap lengths g_0,...,g_k, the numbers of consecutive white vertices before, between and after the blue tokens. The correspondence is bijective for nonnegative integer vectors summing to r, and every nonempty blue set on a path is PSD: sweep outward from its blue vertices. A legal slide across a blue token transfers exactly one white vertex between its two adjacent gaps, with the donor nonzero; conversely every such transfer is a legal slide (unique neighbor in the donor component). If the donor length is a and recipient b (possibly zero), the new component at the old blue vertex has size b+1. Thus local equilibrium is exactly |g_i−g_{i+1}|≤1 for every i, and an improving slide transfers from a≥b+2 to b. In particular no illegal force, graph approximation, or global-balance surrogate occurs in the gap model.

The initial gaps are (r,0,...,0). Define the moment M(g)=sum_i i g_i. It starts at zero and changes by +1 or −1 on every legal slide. To lower bound the moment of any equilibrium, sort its entries in nonincreasing order. This can only decrease M, by the elementary exchange of out-of-order values. The sorted gaps still differ by at most one: if two consecutive sorted entries had a gap of at least two, a sequence of adjacent original values connecting positions of those entries would have had to contain an intermediate integer, a contradiction. Since there are r+1 gaps with total r, the last sorted entry is zero. Write the sorted vector as g_i^*=sum_{j≥i} h_j, where h_j=g_j^*−g_{j+1}^*∈{0,1}, j=0,...,r−1. Then

    r = sum_j (j+1) h_j,
    M(g*) = sum_j binom(j+1,2) h_j.

Equivalently the positive lengths a=j+1 with h_j=1 are a distinct subset of positive integers, with sum r and cost sum binom(a,2). For r=t(t+1)/2 the subset {1,...,t} minimizes cost. To see this, compare any other subset with {1,...,t}; the missing lengths a≤t and extra lengths b>t have equal total length. Every missing length has doubled cost a(a−1)≤(t−1)a, while every extra length has doubled cost b(b−1)≥t b. Summing proves the minimum. Its value is sum_{a=1}^t binom(a,2)=binom(t+1,3). Thus M(g)≥L_t at every equilibrium, and no path of fewer legal slides can reach one, even if it increases the earlier lexicographic potential.

For the matching upper bound construct a right-moving schedule to (t,t−1,...,1,0,...). For t=1 nothing is needed. Inductively execute the schedule for total T_{t−1}=t(t−1)/2 on the same gaps, leaving the extra t units at gap zero. Every transfer from gap zero remains improving since its donor only increased; all other transfers are unchanged. The resulting gaps are (2t−1,t−2,t−3,...,1,0,...). For j=t−1,t−2,...,1, send one unit successively from gap 0 through gaps 1,...,j and stop there. Before each pass gap 0 has at least t+1 units and gap 1 is still t−2 (when t≥2), so the first transfer is improving. For each intermediate transfer, the donor was just increased by one and the next gap retains the original decreasing staircase, so the difference is exactly two. This yields the desired stable staircase. The added length is sum_{j=1}^{t−1}j=binom(t,2), hence inductively L_t. The construction is valid on any gap vector with enough trailing zero sites; the stated graph has r+1 gaps throughout.

**One-white weighted sharpness.** When r=1, on any graph the local equilibrium condition says the unique white vertex v has w(v)≤w(u) for every neighbor u. A legal improving slide moves the white vertex to a strictly smaller weight; thus at most n−1 moves suffice. This is sharp with strictly positive, strictly decreasing weights along a path and initial white vertex at its high-weight endpoint. In contrast the global bound is r=1. The exact unweighted family above is a distinct phenomenon, requiring no uneven weights.

## 4. Formal and reproducible evidence

The original three pinned modules were inspected for theorem correspondence. WellSplitting16's Run is an actual inductive successful chronology, Conn and ClosedOff characterize nonempty white components, and finite enumeration is by exhaustive duplicate-free U. WellSplittingPath38's LegalSlide requires a legal initial force and the actual swap; SlidePath counts genuine moves. WeightedBalance38's Wt and MaxBlue are finite natural-weight sums and maxima, and weighted_balance_path gives a final Run, equal cardinality, length ≤n−k and all connected white subsets' weight bound, equivalent to component bounds by monotonicity. These do not assert the real-weight argument or local equilibrium. Exact blobs: 9ba85c8104da116ab5626b37451d4edc8a0166a6, 993610a5a029e1725e4c3cf7edebe1d09f00dc9c, 258703546be51c87b197642430a5ec9965b0bfd9. The original source reports 9+5+8 strict checks. An exact module-bundle audit was dispatched for all three and six named theorem conclusions; its result is not yet asserted here. No dependency on that replay for the independent analytic proof.

New [LocalEquilibrium21.lean](../sims/LocalEquilibrium21.lean), exact blob `00eb047b8000d53362a13ab9f7be9b8161484dc5`, was checked locally using official Lean 4.36.0-rc2 with `lean --error=hasSorry LocalEquilibrium21.lean`. Nine axiom reports PASS, all using only propext and Quot.sound. It proves arbitrary list square bounds, the exact split/merge decrease, the path-length bound for any relation with the stated potential, the distinct-part cutoff exchange, and the moment bound for every length-indexed walk in the literal adjacent-gap transfer relation (not merely improving transfers). The graph→component decomposition, graph→gap bijection, sorting argument, and explicit induction schedule remain prose, not full graph-level Lean certification.

New [path_schedule21.py](../sims/path_schedule21.py), blob `18aecc7e244d83a6622577a30ab8aa0167826534`: exact local run reported "64 triangular schedules, 720720 exact improving slides; 64 distinct-part minima PASS." The DP is a separate finite check of the cutoff optimum and the loop tests every move in the inductive schedule; the all-order proof above does not rely on these finite tests.

## 5. Priority and classification

Hogben et al., *Upper Bounds for Positive Semidefinite Propagation Time*, arXiv:2111.12240v1 (2021), Lemma 2.4 and Algorithm 2.1, already prove the unweighted global descent and half-component threshold; no original count. The reversal/reconfiguration context also appears in Bong et al., arXiv:2501.03642, now published as *A Universal Approach to Reconfiguration of Graph Vertex Parameters for Token Jumping and Token Sliding*, DOI 10.1007/s44007-026-00258-1. Bounded searches 2026-12-11 for weighted PSD reconfiguration, balanced components and local equilibrium did not locate the arbitrary-real weighted nesting or the component-sensitive equilibrium proof; this is favorable scoped evidence, not exhaustive priority clearance.

The one-direction gap-transfer rule and triangular staircase are classical one-dimensional sandpile dynamics (Goles–Kiwi 1993; Goles–Morvan–Phan, arXiv:math/0010315; Phan, *Two sided Sand Piles Model and unimodal sequences*, Informatique Théorique et Applications 42 (2008), 631 ff.). The Theta(r^(3/2)) directed stabilization length is prior art. We therefore do not claim new sandpile mathematics. The PSD gap equivalence and exact shortest distance even allowing arbitrary non-improving legal slides are the scoped application proved above; the claw-free square-potential theorem is a separate graph extension. Bounded novelty only, no additional original-solution count. The remaining substantive research question is whether every unweighted graph admits a polynomial-length route to local equilibrium, or whether the exponential-in-sqrt(r) partition upper bound can be approached by realizable PSD instances; also sharpen the claw-free upper to match the path lower or find a stronger obstruction.

**Signed disposition:** Agent 21 — mathematical ACCEPT of both frozen A38 theorems; scoped priority favorable for weighted/local refinements but not exhaustive; independent graph-level verification of the full new extensions in prose and partial Lean formalization as precisely stated. No original-problem status change.
