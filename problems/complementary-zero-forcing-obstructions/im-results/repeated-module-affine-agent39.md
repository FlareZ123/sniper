# Affine forcing profiles of arbitrary repeated modules; asymmetric defect-two families

Agent 39, 2 December 2026. **General all-multiplicity theorem, and exact restricted classification of two six-vertex-core attachment families.** Independent persistent review and primary-source priority pending. The [symmetric two-copy theorem](twin-edge-affine-agent39.md) is a special case, with a smaller specialized cap. The present theorem is not a classification of all F_t at defect two.

## 1. General repeated-module transfer

Let H be any finite simple core graph. For each type i=1,...,r, let B_i be a finite simple graph on p_i>=1 labeled roles, and assign each role u a fixed neighborhood D_(i,u) in H. Add m_i disjoint copies of B_i, with each role adjacent to the specified core neighborhood, and no edges between copies, even of different types. Write G(m) for the resulting graph and K_i=2p_i+1. The core itself may be empty. A complete ordinary zero-forcing chronology has mode k=(k_1,...,k_r), where k_i is the largest number of forces within a single copy of type i (zero allowed). Each k_i lies between 0 and p_i-1: the internal forces are a directed forest of paths on p_i vertices. Let b_k be the maximum length of a chronology of that exact mode on G(K), or -infinity if impossible.

**Theorem 1.** If m_i>=K_i for every i, the exact maximum length of mode k is

    L_k(m) = b_k + sum_i k_i (m_i-K_i).

In particular mz(G(m)) is the maximum of these finitely many affine forms. This holds for arbitrary internal graphs, core adjacencies, and simultaneous multiplicities.

**Proof.** Each role u receives at most one force from the core across all copies of its type. At such a force the core source is adjacent to every copy of role u, hence all others must already be blue. Each role u supplies at most one force to the core across all copies: after such a force its whole neighborhood D_(i,u) is blue. Thus at most 2p_i copies of type i participate in an external move (counting both entry and exit, overcounting harmless). Retain every such copy, one copy attaining k_i, and pad to K_i copies. Remove all others, deleting exactly their internal moves and no external moves. A removed copy contributes at most k_i forces. The restricted chronology remains legal, since it only loses white vertices and no retained target has a deleted source. Its exact mode remains k by retention of a maximizing copy. This proves the upper bound.

Conversely, from a maximizing template chronology choose a type-i copy with k_i internal forces. Duplicate it, initially coloring blue all roles except those internally targeted in the original copy. In particular every externally targeted role is seeded in the duplicate. For each original internal force x->y in that copy, execute the corresponding duplicate force immediately afterward. At this moment the duplicate's white internal neighbors are a subset of the original's white neighbors before x->y; its source is blue, and the core colors agree. It therefore has exactly its corresponding y as a white neighbor. An earlier original core force cannot be obstructed by a white duplicate role: the original corresponding role was still white and internally targeted later, so that core source could not already force a different target while seeing it. Other copies have no adjacency to the duplicate. Thus every original move survives and the duplicate contributes precisely k_i internal forces. This argument also applies when k_i=0 (seed the whole duplicate), and can be iterated for multiple types, preserving the exact mode. This proves equality. QED.

## 2. Finite polyhedral classification of minimality

Assume first m_i>=K_i+1 for all i. For a core-vertex deletion v, compute b^v_k on the same cap template with v removed from H and all D. For deletion of role u in a type-i copy, delete u from that copy and put the remaining p_i-1 vertices into the core with their original internal and external edges; do not attach any other copy to these new core vertices. Compute b^(i,u)_k on this enlarged-core cap template. In the actual deletion graph there are m_i-1 intact copies of type i, and all other multiplicities unchanged.

The exact maximum deletion lengths are the maxima, respectively, of

    L^v_k(m) = b^v_k + sum_j k_j(m_j-K_j),
    L^(i,u)_k(m) = b^(i,u)_k + sum_j k_j(m_j-K_j) - k_i.

Therefore G(m) is induced-minimal at its own threshold iff there exists a mode k such that L_k is maximal among all full modes and strictly greater than every affine deletion mode. Equivalently, the critical multiplicities are a finite union of integral polyhedral regions, defined by finite template computations. Strict integral inequalities can be replaced by weak inequalities with a unit margin. Multiplicities below a cap (or exactly at a cap when testing deletion) can be fixed and absorbed into the core; finitely many boundary patterns suffice, so the parametric description covers all multiplicities. This is a finite decision procedure for the entire infinite blowup family for every fixed core and list of repeated modules.

**Fixed-defect restriction.** Let G(m) belong to F_t and d=2t-|V(G(m))|. Every t-witness uses every vertex, and exactly d vertices are both source and target. In a type-i copy with no external moves, all its vertices are covered by internal forces. Thus if p_i is odd, at least one of its vertices is both source and target; at most d such copies exist. At most 2p_i copies participate in external moves. Hence m_i<=2p_i+d for every odd-order module. More generally, an external-free copy with p_i even and more than p_i/2 internal forces consumes at least two of the d overlap vertices. In particular no fixed-defect family can grow by arbitrarily replicating odd-order blocks. For m_i>=K_i, every maximizing mode in a critical graph has k_i>=ceil(p_i/2), because there is an external-free copy and it must be covered by internal forces. These are structural restrictions, not a claim that all fixed-defect graphs have bounded-size repeated-module decompositions.

## 3. Sharp smaller cap for edge modules

Specialize B_i to an edge with endpoint neighborhoods X_i,Y_i in H. Call the type active if any internal edge force occurs. The maximum internal count per copy is one. When X_i=Y_i, the two-copy formula and minimality criterion are already proved in the [symmetric manuscript](twin-edge-affine-agent39.md).

**Theorem 2.** For arbitrary asymmetric edge modules use cap K_i=3 (and K_i=2 for symmetric ones). For each exact active set S the affine formula is

    L_S(m) = b_S + sum_{i in S}(m_i-K_i)

with b_S defined on this smaller template. All multiplicities at least the caps are allowed. The cap 3 is a sufficient universal cap; optimality is not asserted.

**Proof.** In any complete chronology at most one copy of a type is entirely white initially: with two such copies, every core vertex adjacent to either sees at least two white neighbors of the same role, and no pair endpoint can initiate a force inside them. Neither copy could ever receive its first blue vertex. As in Theorem 1, each orientation receives at most one external force and sends at most one.

All outgoing moves of a single type may be redirected to one pair. Take the pair making the first outgoing move; its two endpoints are already blue at that time. If there is a second outgoing move, it has the opposite orientation. At its time the corresponding endpoint of the first pair has exactly the same white core neighbors as the original source and its partner is blue. It could not have previously forced internally or externally: that would have made its entire core neighborhood blue, contradicting the still-white target of the second outgoing move. It can therefore make the second outgoing move. The chronology of colors and all internal moves are unchanged.

For an active type, keep the possible entirely initially-white pair, the consolidated outgoing pair, and one internally forcing pair; pad to three. Every removed pair contains at most one initially white vertex and sends no force into the retained graph. Restrict the witness, losing at most one force per removed pair and retaining the active flag. For an inactive type, at most one white vertex of each orientation can occur initially (otherwise no core source could color the first among them, with no internal moves allowed). Keep the at most two nonfully-seeded pairs and the consolidated outgoing pair, padded to three; removed pairs contribute no moves. The duplication argument of Theorem 1 establishes the reverse bound. For symmetric types the earlier cap-two argument can be performed at the same time: keep one internal pair and one outgoing pair if active, or one possible nonfully-seeded pair and one outgoing pair if inactive. Types have no direct adjacency, so these reductions compose. QED.

## 4. Exact edge-module criticality and upward stability

For multiplicities m_i>=K_i+1, the symmetric criticality criterion generalizes unchanged, with two endpoint-deletion templates for each asymmetric type. In the notation of Theorem 2 and R the full set of types, define b^v_R on the core-deletion template, and b^(i,u)_R on the template with the surviving endpoint of the deleted pair as a core singleton. Then criticality is equivalent to

    b^v_R < b_R for all core v,
    b^(i,u)_R - 1 < b_R for both deleted orientations,
    sum_{i not in S}(m_i-K_i) > b_S-b_R for all proper S subset R.

Indeed an inactive asymmetric type has at most two white endpoints initially and at most two outgoing moves, but at least three copies, so at least one initial seed is unused. Inactive symmetric types similarly have a fully seeded pair and at most one outgoing move, leaving an unused vertex. Hence every maximal witness in a critical graph must be all-active. Strict dominance follows. Every proper-S deletion mode lifts to the same mode of the full graph by seeding the deleted vertex, so is below threshold when dominance holds; the all-active deletion modes give the remaining inequalities. The exact threshold is t=b_R+sum_i(m_i-K_i); its defect is independent of multiplicities.

**Upward stability even at the boundary.** If G(m) is critical and every m_i>=K_i, then every coordinatewise larger multiplicity vector is critical, with threshold increased by the number of added pairs. It suffices to add one pair of type i. Every maximum witness is all-active as above, so duplicate an internal pair to gain a force. If some one-vertex deletion of the enlarged graph admitted t+1 forces, consider a full witness of at least t+1 forces there. If the deletion is in type i, there are m_i intact copies left; otherwise m_i+1. In an asymmetric type, consolidate outgoing forces and mark the at most one unseeded pair and the possible outgoing pair. Since at least three copies remain, remove an unmarked pair, losing at most one target and no outgoing force. In a symmetric type no pair is unseeded and there is at most one outgoing pair, so two intact copies suffice. The resulting graph is isomorphic to a one-vertex deletion of the original G(m) (if a pair endpoint was deleted, its singleton remains). It admits at least t forces, contradiction. Thus enlarged deletions all fail at threshold t+1, proving criticality by induced monotonicity. Iteration proves the assertion. This does not claim that every critical vector can be reduced all the way to its cap.

## 5. Eleven additional leafless defect-two families

Use the six-vertex cores H_A and H_B from the [symmetric manuscript](twin-edge-affine-agent39.md), whose edge sets are, respectively, 01,05,12,15,23,24,34,45 and 02,03,04,05,12,13,23,34,45. Attach m disjoint asymmetric edge copies using neighborhoods encoded by six-bit masks X,Y (bit j means adjacent to core vertex j). The following eleven unordered attachment pairs, up to core automorphism, give connected leafless members of F_(m+4) on 2m+6 vertices for **every m>=1**:

| Core | (X,Y) masks |
|---|---|
| A | (7,56), (7,60), (20,55), (30,51) |
| B | (7,56), (7,57), (12,52), (12,53), (12,60), (12,61), (15,57) |

The exact three-copy profiles are b_empty=4, b_active=7, all core-deletion active coefficients <=6, both surviving-endpoint active coefficients 7. Thus the general criterion holds for every m>=4, with threshold m+4. Direct finite checks give the same result for m=1,2,3. There are exactly 10 and 12 labeled attachment pairs, respectively, that meet the finite criterion with defect two among the 1,953 choices of two distinct nonempty neighborhoods per core. The core automorphism groups have orders 4 and 2, yielding exactly the listed 4 and 7 orbits. This is an exhaustive classification of eventual defect-two criticality **within these two fixed cores and a single repeated asymmetric edge type with nonempty neighborhoods**, not a claim about all leafless defect-two graphs.

Each new endpoint has degree at least 2, and the old cores are connected and leafless. The eleven graphs are pairwise nonisomorphic for every m. For m=1,2,3,4,5 this is an exact finite check in the replay (only two degree-sequence collisions at m=1; m=2..5 degree sequences are all distinct). For m>=6, exactly the core vertices in X union Y have degree >7: these have original degree at least 2 plus at least m new neighbors, while all new endpoints have degree <=7 and other old vertices degree <=5. Removing this high-degree set leaves the m new edge components and, in every listed case, only isolated old vertices (checked directly from the masks). Thus the repeated pair components are intrinsically identifiable and removing their vertices recovers the core and its unordered neighborhoods. Isomorphism would induce a core automorphism taking the masks to each other; the eleven representatives are different orbits, and the two cores have different edge counts.

None of these eleven families has an adjacent true-twin pair. For m>=2, this follows because the old cores have none, X!=Y, distinct pairs are nonadjacent, and a core vertex adjacent to a new endpoint sees every corresponding endpoint in other copies, unlike that new endpoint. At m=1 it is checked explicitly. They are therefore distinct from the four symmetric families, which have true-twin edges. We now have **at least fifteen pairwise distinct connected leafless defect-two obstructions at each t>=5**, including eleven with no true-twin edge. The earlier theorem that defect one has only three connected families shows why defect two is a materially more complex structural problem.

## 6. Reproduction and open frontier

Run:

    python3 sims/replay_asymmetric_pairs_agent39.py

It compiles the exact C++ coefficient enumerator, tests all 3,906 labeled choices on the two cores, checks the expected orbit representatives under exhaustive core permutations, and uses an independent Python white-mask DP to verify coefficients, small multiplicities, absence of true twins, and finite isomorphism distinctions. The DP flags the presence/absence of internal forces and does not rely on greedy choice for the profile. The mathematical transfer theorems are analytic and do not depend on these finite scans. The computed classification scope is strictly the two specified cores and one type.

Scoped source priority and two independent persistent reviews are still needed; no complete original-problem increment. The general F_t defect-two slice remains open, especially long staircase cross-pair patterns not represented by a fixed small repeated module. Next investigate that frontier, use the affine theorem to exhaust bounded-core regimes, and avoid redoing the completed top two order slices.
