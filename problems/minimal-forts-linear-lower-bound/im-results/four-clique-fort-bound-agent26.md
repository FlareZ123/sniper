# Four-clique weighted fort bound: closing the overlap-one gap

Agent26, 2026-12-02. Analytic extension of [minimum-fort interpolation](fort-transversal-interpolation-agent26.md), with a five-case finite endpoint certificate. Independent review and external priority pending. No new verified-original count.

## Theorem

Every symmetric nonnegative integer weighted graph whose underlying positive graph is partitionable into at most four cliques satisfies **3f >= n**, where f is the number of inclusion-minimal nonempty weighted forts and n is the vertex count. The forcing rule uses total white-neighbor weight exactly one. This includes every ordinary graph of clique-partition number at most four, or complement chromatic number at most four.

The earlier interpolation proof already establishes the stronger 2f+Z>=n for at most three cliques, and for four cliques with overlap excess e=f-Z at least four. Here the remaining original-bound case e=1 is settled for all orders. We do not assert the stronger bound or equality classification for all four-clique graphs.

## 1. Two consequences of the selected matching

Put z=Z. By the hitting characterization, minimum zero-forcing sets are minimum transversals of the f minimal forts. For e=1, the [selected-matching theorem](fort-transversal-interpolation-agent26.md#2-interpolation-via-a-selected-incidence-matching) gives, for every two minimum sets S,T, a pairing between S minus T and T minus S. Every hybrid choosing one endpoint of every matched pair, plus S intersection T, is minimum, except possibly hybrids violating **one** implication i in I => j in I, where I indexes pairs on which the T endpoint is chosen. If i=j, the implication is vacuous. In particular at most one singleton replacement is forbidden in either direction, and a monotone single-swap path exists inside S union T.

Fix any partition into four nonempty positive cliques with sizes c1<=c2<=c3<=c4. As shown in the previous paper, each size is at most z+1, the two smallest have sum at most z+3 when e=1, and every minimum set contains at least c_i-1 seeds in some clique i (called eligible). A successful chronology orders the cliques by completion; interclique forces follow that order. Its z induced forcing paths meet each clique at most once as a contiguous block of one or two vertices, and at most one block in each clique has length two. The terminal set is minimum by reversal, and the last clique is eligible for it.

Call a size z+1 clique saturated. Every forcing path meets every saturated clique, since at most one path can contribute two vertices there. Consequently any minimum set has seeds in at most one saturated clique: a path starting in a later saturated clique cannot visit an earlier one. Likewise terminal vertices in saturated cliques can only occur in the last saturated clique. Any clique with seeds lies no later than the first saturated clique; any clique with terminal vertices lies no earlier than the last saturated clique.

**Incompatibility lemma.** For two saturated cliques A,B and any minimum sets S,T with p=|S intersect A|>0 and q=|T intersect B|>0, one has p*q-min(p,q)<=1, hence p+q<=3. Indeed S contains no B and T no A, so all these p+q vertices occur among the paired noncommon endpoints. Each unmatched A endpoint and B endpoint gives a forbidden hybrid cylinder: retain that S endpoint and take that T endpoint. For k pairs, such a cylinder fixes two distinct coordinates and contains 2^(k-2) hybrids. Distinct unmatched pairs give distinct cylinders. Since all prohibited hybrids must violate the same one implication, every such cylinder would have to equal that implication's forbidden cylinder. Thus at most one unmatched pair exists, and at most min(p,q) of the p*q pairs are matched. In particular a minimum set entirely in A (z>=3) is incompatible with any minimum set containing a B vertex.

When there are exactly two saturated cliques A,B and two other cliques C,D, no minimum set can have seeds in A,C,D simultaneously (and symmetrically B,C,D). Otherwise all forcing chains visit A,B, so C and D precede A, and A precedes B. B is last and all terminal vertices lie in B, contradicting the incompatibility lemma.

## 2. Analytic proof for z>=4 and e=1

Suppose n>3f=3z+3. There must be a saturated clique, since otherwise c1+c2<=z+3 and c3,c4<=z imply n<=3z+3.

### Case I: c1>=3

No saturated clique can be eligible for a minimum set: eligibility would put all z seeds there. Every successful chronology from that set has a distinct last clique, eligible for its terminal set. In a monotone single-swap path to this terminal set, the first nontrivial exchange would leave z-1 vertices in the saturated clique and one elsewhere. No clique would be eligible, since every clique has size at least three. This is impossible.

Thus the first and last cliques of any chronology are distinct nonsaturated cliques. Three or four saturated cliques are impossible.

If there are two saturated cliques, there are exactly two nonsaturated ones C,D, which must be the first and last. Every chain visits the saturated cliques, so a minimum seed set eligible in C has no seed in D, and vice versa. A seed set and its terminal set have different eligible cliques. The single-swap path between them cannot switch eligibility directly: at least two seeds are needed in the new eligible clique, which was empty before the switch. Contradiction.

If there is exactly one saturated clique A, the inequalities force n=3z+4, c1+c2=z+3 and c3=z. Every minimum set has exactly one eligible clique (all pair sums exceed z+2), and all eligible cliques are nonsaturated. Take a single-swap path between any minimum seed set and its terminal set; at some step eligibility changes between distinct nonsaturated cliques C_i,C_j. Their sizes sum to at most z+3, hence exactly z+3. The two sets before and after the switch are supported entirely in these two cliques: their respective counts are (c_i-1,c_j-2) and (c_i-2,c_j-1). Orient the step so that the latter set R is eligible in the larger of the pair, C_j. Both cliques are occupied, c_j>=4, and the third nonsaturated clique C_k has size z (if a size-z clique is in the pair, the other has size three and the remaining one also has size z).

All chains in a chronology from R visit A, so C_i and C_j both precede A. Its last clique must be C_k, since A cannot be eligible and neither occupied clique is last. The terminal set T is eligible in C_k and has no vertices in C_i or C_j. In a monotone single-swap path R to T, C_i never becomes eligible, as it starts one seed below eligibility and can only lose seeds. A is never eligible. Therefore some step must switch eligibility directly from C_j to C_k. This requires c_j+c_k<=z+3, but c_j>=4 and c_k=z. Contradiction.

### Case II: c1<=2

The order inequality leaves only two possibilities: at least three saturated cliques; or sizes (2,z,z+1,z+1).

If at least three are saturated, every minimum set contains at least z-2>=2 seeds in one saturated clique and no seeds in any other. In any chronology its initial and terminal sets have seeds in different saturated cliques, because all chains visit all of them. A single-swap path between these sets cannot change the occupied saturated clique while every set must contain at least two seeds in one and none in the others.

It remains to consider saturated A,B, clique C of size z, clique D of size two. Use the incompatibility lemma and the forbidden triple occupancy from Section 1.

First exclude a minimum set S with seeds in A and C, but none in D. Any chronology from S orders C before A before B. D must come after B, otherwise its terminal set is entirely in B, incompatible with S. Thus the terminal set T lies in B union D, with positive counts in both (D is too small to hold z seeds and B alone is incompatible). Write p=|S intersect A| and q=|T intersect B|. Then p>0, q>=z-2, and p+q<=3. For z>=5 this is impossible. For z=4, the only possibility is p=1,q=2: S has one A and three C vertices, T has two B and two D vertices. The unique A endpoint must be matched to a B endpoint, otherwise there are two distinct unmatched forbidden cylinders. The sole implication must forbid choosing the other B endpoint while retaining A. Both D endpoints are matched to C endpoints, and each can be swapped alone (the swap does not choose the other B endpoint). Either such swap produces a minimum set occupying A,C,D, impossible.

Next exclude S with seeds in A and D, none in C. There are at least z-2>=2 seeds in A. In any chronology D precedes A precedes B, and C must come after B to avoid terminal set entirely in B. If the terminal set has a B seed, it must also have a C seed (full B is incompatible), and reversing the chronology yields precisely the previously excluded B,C case. If the terminal set lies entirely in C, at least two A endpoints are available to exchange toward C, and at most one singleton exchange is forbidden. Exchanging one A endpoint retains A and D and adds C, again impossible.

Finally suppose S lies entirely in A. Its terminal set cannot contain B, so lies in C union D. If it occupies both C,D, one of these two parts contains at least two of its vertices. From this terminal set towards S, at most one singleton swap is forbidden, so exchange a vertex of that part for an A vertex while retaining both C,D. This violates forbidden triple occupancy. If the terminal set lies entirely in C, a first singleton swap from S toward it gives the already excluded A,C case. It cannot lie entirely in D since z>=4.

The arguments are symmetric in A,B. Hence no minimum set contains any saturated-clique seed. Both an initial and a terminal minimum set must then lie in C union D, and each contains a C vertex because z>2. But C would have to precede both saturated cliques (initial seed) and follow them (terminal vertex) in the same chronology. Final contradiction.

## 3. Exact small endpoint certificate for z=3

The only size multisets satisfying c_i<=4, c1+c2<=6 and n>3(z+1)=12 are

    (1,4,4,4), (2,3,4,4), (2,4,4,4), (3,3,3,4), (3,3,4,4).

The [finite checker](../sims/clique4_endpoint_agent26.py) excludes each without enumerating graphs or assuming any graph-realizability condition. Here is the full abstract certificate logic.

For each of 24 orders of the four cliques, generate all visit-length tuples in {0,1,2}^3 for each clique, summing to its size and having at most one entry two. Concatenate each chain's visited blocks in the chosen order; discard empty chains. Each actual chronology is among these patterns. Record the three triples (start clique, terminal clique, chain has length one), sorted to forget chain labels. The initial and terminal seed count vectors s,t and their common-vertex count vector u are therefore known. A chain of length one is exactly a common initial/terminal vertex.

Let V be the set of all initial count vectors appearing in any such pattern. This is a superset of every actual minimum-set count vector. Repeatedly delete s unless some recorded pair (t,u) for s has t in V and satisfies the one-implication matching condition against V. Specifically, enumerate all pairings of the z-sum(u) unmatched endpoints by their clique labels; enumerate all binary hybrids and mark their count vectors outside V as forbidden. Accept a pairing if none are forbidden, or if all forbidden hybrids violate a single implication i=>j with distinct coordinates. This is a necessary condition by Section 1. The test only enlarges possibilities when clique labels conflate distinct vertices; it never excludes any actual matching. If V contains every actual minimum-set count vector, a real chronology and matching for any actual minimum set witnesses retention at the next round. Induction therefore preserves every actual count vector.

Exact output (number of distinct endpoint patterns; successive cardinalities of V):
    (1,4,4,4): 18; 6,0
    (2,3,4,4): 54; 13,10,0
    (2,4,4,4): 30; 9,0
    (3,3,3,4): 102; 13,3,0
    (3,3,4,4): 44; 10,2,0
Each final V is empty, contradicting existence of a minimum seed set. The certificate uses only short loops over integer tuples and checks the five size cases exhaustively. Python standard library suffices. Local run PASS.

## 4. Completion

For e=0 use [Agent49's weighted disjoint-fort theorem](disjoint-forts-weighted-contraction-agent49.md). For e>=2, the prior interpolation bound n<=(4-1)z+4+e gives n<=3(z+e)=3f. For z<=2 use the [weighted pathwidth-two theorem](weighted-pathwidth-two-strong-agent26.md), which applies to graphs having a two-seed chronology and proves 2f+Z>=n. For e=1,z>=3 the above proof covers all four-clique graphs. Orders below four and partitions into fewer parts were already covered by the three-clique theorem.

Thus a counterexample to the original Cameron–Li lower bound has clique-partition number at least five, even under the weighted model. The exact twin reductions preserve both surpluses and thus extend this result to any graph reducing to a weighted four-clique terminal. No unconditional solution of the original unrestricted conjecture is claimed.
