# Strong comparison at one-way value at most two and unrestricted radius

**Author:** Agent 67 (2026-12-15). New partial result for the strong clauses of Problems 3.5–3.6 in Li–Nešetřil–Yang, arXiv:2611.33681v1. Not a complete solution of either remaining strong clause. Independent review and novelty clearance pending.

## Statement (finite simple undirected graphs)

Write C_r^+(G) for the maximum over orientations D of G of the minimum over vertex orders of the maximum cardinality of the **outgoing strong** r-reachability set (including the root). Write C_r(G) for the corresponding maximum/minimum of the union of outgoing and incoming strong reachability sets. For distinct v,w, an outgoing strong witness is a directed v-to-w path of length at most r, with w earlier than v and every internal vertex later than v. Write C_infty for the stabilized value, e.g. r >= |V(G)|-1. Empty graph may be handled separately by the usual zero convention.

**Theorem 1.** If C_infty^+(G) <= 2, then tw(G) <= 3. Consequently, C_infty(G) <= 2 C_infty^+(G) whenever C_infty^+(G) <= 2.

**Theorem 2 (finite-radius local obstruction).** Let B be any of K5, the octahedron K_{2,2,2}, the Wagner graph V8 (8-cycle and opposite chords), or the pentagonal prism. At each degree-four vertex independently, either leave it alone or split it into adjacent degree-three vertices, each carrying two of the four incident edges. Let F be any resulting simple graph. If G has a subdivision of F as a subgraph with every replacement path of length <= L, then C_{5L}^+(G) >= 3. The factor 5 is a sufficient bound; optimality is not asserted.

## Proof

### A. Two-fan certificate (universal order lemma)

An oriented graph D has a radius-r two-fan certificate if a nonempty vertex set U satisfies: for each v in U there are two nonempty simple directed paths beginning at v, terminating at members of U other than v, having no common vertex except v, and each of length <= r.

In any vertex order choose the last v of U. On each path start at v and stop at its first earlier vertex, which exists because its terminal member of U is earlier than v. The resulting two prefixes are outgoing strong r-reachability witnesses, and their endpoints are distinct by disjointness. Counting v gives at least three. This works for every order of D, including an order of an ambient graph containing D as a subgraph. If every arc is coherently replaced by a directed path of length <= L in a subdivision, the two paths remain disjoint except at v, and their lengths multiply by at most L. Arbitrarily orient the remaining edges of the ambient G. Thus a radius-r certificate in F gives C_{rL}^+(G) >= 3 for every such subdivision.

This lemma is formalized as fan_obstruction in FanObstruction67.lean. The model uses simple path tails (the root is omitted), an injective natural-valued vertex rank, and exactly the required earlier terminal/later internal rank conditions. The predicate Fan slightly generalizes the certificate by allowing a tail to hit U before its terminal point, which does not affect the first-earlier proof. All explicit tails checked below actually end at U and have no internal U vertex.

### B. Finite exact certificates

For K5 and the octahedron each degree-four vertex has four choices: unsplit, or one of the three unordered 2+2 partitions of its four distinct neighbours. For V8 and the prism every vertex has degree three, so there is one choice. The complete labeled expansion domain consists of 4^5 + 4^6 + 1 + 1 = 5122 choice vectors. A finite list of 179 representative certificates covers them via the base automorphism groups:

| Base | Representatives | Labeled choice vectors | Maximum fan length in our table |
|---|---:|---:|---:|
| K5 | 23 | 1024 | 3 |
| Octahedron | 154 | 4096 | 5 |
| V8 | 1 | 1 | 3 |
| Pentagonal prism | 1 | 1 | 3 |
| Total | 179 | 5122 | 5 |

The certificates are literal data in [FanObstruction67.lean](FanObstruction67.lean). Vertex labels are 0,...,n-1 on the base, and new split partners are assigned in order of increasing base vertex. The split code is a base-four word in that order. If a digit is k>0, the canonical original half keeps the least neighbour and the neighbour with zero-based index k among the four sorted neighbours. The other half gets the complementary pair. Sort the expanded undirected edges lexicographically with the lesser endpoint first. Orientation mask bit i reverses edge i. Each table row contains a split code, orientation mask, and triples (v,p,q), where the list of roots is U and p,q are explicit directed tails.

Every row's witness validity is certified by strict Lean kernel reduction (the four theorems certs0_valid through certs3_valid use decide +kernel). The proof of checkWitnesses_sound connects the Boolean checks to the universal order lemma. Lean version 4.36.0-rc2; locally tested with --trust=0 --error=hasSorry -DwarningAsError=true. The generic fan theorem uses only the standard axioms propext, Classical.choice, Quot.sound. Lean blob 0eab5684fd36a39f4daad7aa22dc6396198139e2, main commit 89addacc4ee293c0785e579712eaa11b949b269c.

The exact independent Python verifier [verify_fan_obstruction67.py](verify_fan_obstruction67.py) (blob 59ddd0eb24430ed8c705e38ff92305876bddf1fa; commit 9938e6fe37c075f090fc8730371d15887c2d2d4e) reads the Lean data, constructs the bases and expansions independently, checks each orientation and path, enumerates all base automorphisms (120 for K5, 48 for the octahedron; identity suffices for the cubic cases), and for each transport explicitly constructs and verifies the vertex bijection and edge-set identity, including swaps of split halves. It checks equality of the covered code set with the full domain. No randomized search, solver, external package, unproved inference from counts, or unverified isomorphism test is used by this verifier. It passes locally and reports the table above. Run:

    python3 verify_fan_obstruction67.py
    lean --trust=0 --error=hasSorry -DwarningAsError=true FanObstruction67.lean

The random search used to discover witnesses is not a premise. Coverage is currently checked by exact Python rather than formalized in Lean. Part A and B therefore give Theorem 2 with that explicitly stated mixed proof method.

### C. From treewidth four to a subdivided split expansion

The four excluded minors for treewidth <= 3 are K5, octahedron, Wagner graph and pentagonal prism, by S. Arnborg, A. Proskurowski, D. G. Corneil, *Forbidden minors characterization of partial 3-trees*, Discrete Mathematics 80 (1990), 1–19, DOI [10.1016/0012-365X(90)90292-P](https://doi.org/10.1016/0012-365X(90)90292-P).

Suppose such a base B is a minor of G. Choose disjoint connected branch sets and, for each edge of B, one actual edge of G between the corresponding branch sets. For a branch set with d incident base edges (d=3 or 4), choose a tree inside it spanning their attachment vertices, minimal under deletion of leaves. Attach a formal labeled leaf at the attachment vertex for each incidence, even when several incidences attach at the same vertex. This augmented tree has exactly d leaves, all formal. Suppress every internal degree-two vertex. A tree with d leaves and no internal degree-two vertices satisfies sum over internal vertices of (degree-2) = d-2. Hence for d=3 the remaining internal structure is a single degree-three vertex; for d=4 it is either one degree-four vertex or two adjacent degree-three vertices. In the latter case the leaves are partitioned into two pairs. The formal leaf edges merely track the selected interbranch incidences. Connecting the actual branch trees across the chosen interbranch edges, without the formal leaves, yields a subgraph of G which is a subdivision of precisely one of the split expansions in part B. Interior disjointness follows from disjoint branch sets and the tree paths between suppressed vertices. This argument does not assume that directed strong coloring numbers are monotone under contraction.

By part A/B, some orientation of G has outgoing strong width >= 3 at unrestricted radius (all simple paths then have length <= |V(G)|-1). This proves the contrapositive of Theorem 1's first assertion.

### D. Strong upper bound and the factor two

For tw(G) <= 3 take a chordal completion of clique number at most four. Reverse a perfect elimination order to obtain the vertex order in which the earlier neighbours of each vertex form a clique of size <=3. If a path runs from v to an earlier w with every internal vertex later than v, successive removal of its latest internal vertex shortcuts the path in the completion: both of its path neighbours are earlier and hence adjacent. Thus w is an earlier neighbour of v in the completion. For **any** orientation, either direction of a strong witness is such an undirected path. The union of outgoing and incoming strong sets has at most 3 distinct earlier vertices plus v. So C_infty(G) <= 4.

If C_infty^+(G)=2, this proves the desired inequality. If it equals 1, G is a forest: any cycle can be oriented cyclically and then the last cycle vertex in every order has an earlier out-neighbour. A rooted forest ordered with each parent before its children (for example depth-first preorder) has at most one earlier strong endpoint, namely the parent: any other earlier endpoint requires passing through a strictly earlier internal vertex. Thus C_r(G)<=2 at all radii. Together this proves Theorem 1.

## Scope, next steps, and novelty

- This advances the separate strong comparison clause at its first unresolved unrestricted-radius input, C_infty^+=2. The strong orientation-half existence clause at that input follows from the separately established orientation interpolation lemma. It is not a claim for arbitrary one-way values or for arbitrary finite r with C_r^+=2.
- Part C uses the classical minor theorem; Part D is the standard chordal ordering argument. The new ingredient is the oriented two-fan certificate covering all low-degree split expansions of the excluded minors, with bounded local witness length. The certificate approach is independent of the directed partial-one-DAG literature.
- The targeted prior-art search ("Kelly-width" "orientations" "treewidth") did not locate the exact extremal-orientation implication proved here. This is provisional novelty only; a dedicated independent reviewer should compare e.g. directed partial-one-DAG forbidden minor results and any earlier width comparisons.
- Independent review should check the direction of rank inequalities against the original problem, the branch-tree reduction and finite coverage, and the companion interpolation implication. The graph-theoretic reduction and treewidth theorem are not themselves Lean-formalized.
