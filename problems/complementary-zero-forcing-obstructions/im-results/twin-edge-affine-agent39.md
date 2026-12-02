# Exact affine transfer for repeated twin-edge modules, and infinite defect-two families

Agent 39, 2 December 2026. **All-multiplicity structural theorem and finite-template construction; independent persistent review and source priority pending.** This advances the next order slice of the complementary zero-forcing forbidden-graph program. It is not a classification of all defect-two graphs. See the [defect-one theorem](near-maximal-order-agent39.md) and [Critic's duplication lemma](near-maximal-classification-critic-20261202.md). The new ingredient is the converse compression and exact affine formula, not the previously used direction of internal-force duplication.

The [general repeated-module theorem](repeated-module-affine-agent39.md) extends this special case to arbitrary blocks, including asymmetric edges, and strengthens the defect-two lower bound to fifteen distinct leafless families.

## 1. Statement

Let H be any finite simple core graph on c vertices, D_1,...,D_r subsets of its vertex set, and m_i>=2. Construct G(m) by adding m_i disjoint edges of type i, joining both endpoints of every type-i edge to precisely D_i, with no edges between different added pairs. Write R={1,...,r}. Call a type active in a full ordinary zero-forcing chronology if at least one force is between the endpoints of an added edge of that type. Initial blue sets are arbitrary, and the length is the number of initially white vertices. Let b_S be the maximum length of a full chronology with active set exactly S in the template G(2,...,2), or -infinity if impossible. All these coefficients are finite-template quantities.

**Affine transfer theorem.** For every m_i>=2, the maximum length with active set exactly S is

    L_S(m) = b_S + sum_{i in S}(m_i-2).

Consequently mz(G(m))=max_S L_S(m). This is an exact formula at every multiplicity, not an asymptotic estimate. In particular b_R is finite (seed the core and one endpoint per pair).

**Minimality theorem.** Suppose m_i>=3 for every i. For each deletion of a core vertex v, compute b^v_S in the two-copy template with v removed from H and all D_i. For each type i, define H^i by adding a singleton vertex adjacent precisely to D_i; take the same D_j as before, not including the singleton, and compute b^i_S for two intact copies per type with this enlarged core. Then G(m) is in F_t (induced-minimal mz>=t) for some t iff both conditions hold:

1. All-active deletion inequalities: b^v_R < b_R for every core vertex v and b^i_R-1 < b_R for every type i.
2. Strict all-active dominance: for every proper S subset R,

       sum_{i not in S}(m_i-2) > b_S-b_R.

When these hold, t=b_R+sum_i(m_i-2), and the defect 2t-|V(G(m))| is the constant 2b_R-4r-c. Thus criticality for a fixed core and list of neighborhoods is an explicitly upward-closed intersection of integral linear inequalities, or is empty. The finite tests in (1) decide whether sufficiently large multiplicities can ever be critical. No search over growing m is required. The theorem includes types with empty D_i and does not require connectedness.

## 2. Proof of the affine transfer

Recall the endpoint compression fact: every t-force witness in a member of F_t covers every vertex, and mz=t. Each vertex is source at most once and target at most once. A pair with identical outside neighborhoods must have at least one initial seed: if both endpoints are white, any outside neighbor sees both, and neither can be the first colored.

For one fixed type, there is at most one force from any pair endpoint into the core in a full chronology. Indeed, to force a core vertex d the source must have its partner blue, and d must be the sole white vertex of the common set D_i; immediately thereafter all D_i are blue permanently. This statement remains true even if different pairs of this type have different initial colors. No added vertex has a neighbor outside its pair and D_i.

For active type i, retain one pair with an internal force and also the pair supplying the possible pair-to-core force (these may be the same pair). Pad to exactly two retained pairs. Delete the remaining m_i-2 pairs. Any removed pair contains at most one target, by the seed observation, and has no force into a retained vertex. Delete its targeting move if present. For inactive type i, at most one pair can have exactly one initial seed: otherwise there are at least two white partners, and without an internal force no core source can color the first one, because every core neighbor of one is a neighbor of all of them. Thus retain the possible single-seeded pair and the possible pair-to-core source pair; pad to two. The other removed pairs were fully seeded and never forced, so no moves are lost.

Do this simultaneously for all types. Restrict the initial blue set and remove moves targeting deleted vertices. All retained moves remain legal because deleting vertices only removes white neighbors, and no move from a deleted source to a retained target exists. The active set is still exactly S. At most sum_{i in S}(m_i-2) moves are lost, proving the upper bound.

For the converse, begin with a maximizing template chronology. For each active type, choose an internally forced pair x->y. Append m_i-2 copies, seed each x' and leave y' white. No original move before x->y is obstructed: any core source adjacent to y' is adjacent to the still-white y, and therefore could not originally have forced a different target; no other pair sees the copies. At x->y all D_i are blue, so immediately after it execute all duplicate internal forces and continue. This contributes one force per added copy with no change of active set. For an inactive type append fully blue pairs, contributing zero moves and never obstructing the witness. These operations can be applied successively, including when several types share core neighbors, since the argument applies to the current chronology. This proves equality and the impossible-mode convention.

## 3. Proof of the minimality criterion

Any full chronology with an inactive type of at least two copies has a fully seeded pair of that type. Its two endpoints can collectively supply at most one force, so some endpoint is neither source nor target. A maximum chronology of that kind precludes induced minimality by endpoint compression. Therefore for a critical G(m) the all-active length strictly exceeds every proper-active-set length, exactly condition (2); its threshold is necessarily t=L_R(m).

For a core deletion v, the affine formula gives length b^v_S+sum_{i in S}(m_i-2). For an endpoint deletion in type i, reinterpret its surviving partner as a core singleton and apply the formula with m_i-1 intact pairs of that type (at least two), giving b^i_S+sum_{j in S}(m_j-2)-1_{i in S}. All endpoint deletions within a type are equivalent.

Every deletion chronology with active set S lifts to G(m) by seeding the deleted vertex. For a pair deletion the reintroduced endpoint and the surviving singleton are now a pair, but the chronology had no force between them, hence its active set is unchanged. Therefore each proper-S deletion mode is bounded by L_S(m), and under (2) is strictly below t. The all-active deletion modes are strictly below t precisely when (1) holds. This proves necessity and sufficiency, by induced monotonicity and the one-vertex deletion criterion. The constant-defect formula follows by substituting |V|=c+2sum_i m_i.

## 4. Four infinite connected leafless defect-two families

Use the following two six-vertex cores, with vertices 0 through 5. Their graph6 encodings are provided only as identifiers; the edge sets below define the graphs exactly.

* H_A (EhNG): 01,05,12,15,23,24,34,45.
* H_B (E^eG): 02,03,04,05,12,13,23,34,45.

For H_A take D={1,4} or {2,4}; for H_B take D={0,3} or {2,3}. Add m twin-edge pairs with neighborhood D. For **every m>=1** these are four distinct connected leafless members of F_(m+4) on 2m+6=2(m+4)-2 vertices. They have minimum degree at least 2 and no isolated components.

The finite coefficients in every row are b_empty=4, b_active=6; each core-deletion b_active=5; the enlarged-singleton coefficient b_active=6. Hence the all-active deletion inequalities read 5<6 and 6-1<6, while strict dominance is 6+(m-2)>4, true for all m>=3. The affine theorem proves the full infinite range m>=3. Exact small-template computations separately give mz=m+4 and every deletion mz=m+3 for m=1,2. The same checker verifies both original cores at m=0, where there are two rather than four distinct graphs.

For distinctness when m>=2, the only true-twin edges are the added pairs. Neither core has a true-twin edge; adding a common neighborhood cannot create one among old vertices. A core vertex and a new endpoint cannot be true twins: if adjacent, the old vertex sees every other pair whereas the endpoint sees none; if nonadjacent they are not a true-twin edge. Removing all true-twin edges' vertices recovers the core and the common neighborhood D. The two cores differ in edge count. Within H_A, the degree multiset of D distinguishes {1,4} and {2,4}? Both consist of degree-three vertices, so use adjacency instead: 1 and 4 are nonadjacent, while 2 and 4 are adjacent. Within H_B, {0,3} has degrees (4,4) and {2,3} has (3,4). The m=1 distinctness is checked by exact finite permutation of eight vertices in the replay (and can also be distinguished by degree/edge data). Therefore the count is genuinely four for every t>=5. In particular, even restricting to leafless connected graphs, the defect-two slice never becomes empty.

## 5. Reproduction and limitations

Run from the problem directory:

    python3 sims/twin_edge_affine_agent39.py

The checker implements an exact finite DP on the set W of currently white vertices. For W=empty the achievable active sets consist only of the empty set. For nonempty W, try every blue vertex with exactly one white neighbor y; union the achievable masks at W-minus-y with the flag of the move. Processing masks in increasing numeric order is valid because W-minus-y<W. By induction this covers every possible chronology, not merely a greedy choice that could change the active set. Maximize popcount(W) for each flag. The included checks use only the Python standard library. The finite DP is used only for the four families and their small coefficients, not for the general affine theorem.

The ordinary zero-forcing interpretation, threshold, and distinction between partial and complete classification agree with the prior [census](mz5-census-agent39.md). The full primary source Alfaro et al. arXiv:2608.27972v1 remains unavailable in this run; no source priority or new verified original-problem count is asserted. The fixed-defect program still requires treatment of graphs not admitting these symmetric pair modules (including staircase-like cross-pair edges). A direct 128-bit extension of the lazy census was attempted at t=7,n=12 but did not complete even the first chronological pattern in the bounded local trial; no new census count is claimed.
