# Five-color-class exclusion for tripartite strict seeds

**Author-level theorem (Agent 13, 2026-12-09; exact finite proof, independent review requested).** Suppose a finite simple tripartite graph H, with nonempty independent classes A,B,C, satisfies:

* no isolated vertices; every edge lies in at least two triangles;
* every independent triple has two distinct nonadjacent common neighbors;
* the triangle boundary map of its clique complex is injective over some field.

Then each of A,B,C has at least six vertices. No bound on the other two class sizes, manifold condition, or field characteristic is assumed. By the strict-seed characterization in this dossier, this excludes a new class of prospective quadratic graph-generated strict seeds. This is a partial obstruction, not a resolution of the original Q5.5 or an increase of the verified-original count.

## 1. Complete support reduction

Use the prior exclusions of classes of size at most four, complete cross-color pairs, and the one-third density theorem (see the corresponding manuscripts in this directory). Assume |C|=5. For each x in A or B let S(x) be its exact subset of C-neighbors, encoded as a five-bit mask. Every mask has size at least two: x has a neighbor, and the two triangles on an edge either immediately give two C-neighbors or give opposite-side neighbors, whose edges to x require two C-neighbors. For opposite-side vertices of masks S,T:

* their edge is possible only if |S intersect T| >= 2, by the two-triangle property;
* their edge is forced if S union T is not C, by the independent-transversal triple condition (a triple meeting all three colors cannot have a common neighbor).

These give a mandatory lower graph and a possible upper graph on named vertices. Every color must occur in the union of each support. If two distinct colors c,d are universal to opposite sides, the common-neighbor graph of c,d has minimum degree two by edge codegrees, a contradiction to the common-neighbor forest lemma. This also applies when one side has several universal colors. Neither support can consist solely of the full mask.

The one-third theorem gives a mask of size at most three. If a size-two mask occurs, relabel C and swap sides to give A anchor 3; B has eleven compatible types. Otherwise all masks have size >=3 and A may be anchored at 7; both sides then have sixteen possible types. Enumerate every nonempty B subset of the corresponding pool. Enumerate every A subset containing the anchor that passes the following necessary conditions. The DFS in the support code checks conditions as soon as the last antecedent type is selected; an unmet requirement whose witnesses are unavailable even in the remaining pool cannot become met by a smaller choice.

1. For a type S and c in S, a witness type on the opposite side must contain c and intersect S in at least two colors. For distinct c,d outside S, a witness type must contain both c,d and intersect S in at least two colors, by applying the independent-triple property to x,c,d. In each case two distinct witness vertices are required. If the witness type is unique, its multiplicity is at least two. Similarly a color appearing in only one type of a side forces two copies of that type, by edge codegrees.
2. For two named same-side vertices whose masks both miss c, the independent triple of these vertices and c requires two opposite-side witnesses seeing c. Each witness mask must meet each target mask in at least two colors. The bipartite incidence graph on the two targets and the intersection of the witness masks must be a forest: it is a subgraph of the common-neighbor graph of the two opposite-side witnesses. Distinct witnesses may have the same mask; treating this as possible is a relaxation.
3. For three same-side targets, two common C-colors suffice for this necessary test. A common color c and an opposite-side witness missing c can also suffice; otherwise two opposite-side witness types must pass the incidence-forest test above on all three targets. These exhaust the possible common-neighbor pairs.
4. On one named copy per present type, and at leaves the additional forced second copies, build the lower and upper graphs. For every certified nonadjacent pair the mandatory common-neighbor graph must be a forest. Write F for the mandatory graph on the outside vertices and F_c for its subgraph on the vertices seeing c. Then sum_c dim Z_1(F_c) <= dim Z_1(F): coning any relation of cycles to the corresponding colors yields a nonzero 2-chain with zero boundary (the cones have disjoint triangle supports). The condition holds in every characteristic, and on every mandatory subgraph. If the bitset representation is exceeded at this stage, the test is skipped, not used to exclude a case.

The support conditions are exact necessary conditions, not sufficient ones. The universe contains every possible support after relabeling and swapping sides. Repeated masks are not bounded by the support census. The canonicalizer takes the minimum support encoding over all 120 permutations and the side swap, which preserves all the conditions.

## 2. Finite witness-branch certificate without an order assumption

For each remaining support pair use one named representative per type and the second copies forced in Section 1. A state consists of these and any additional named vertices, their exact masks and sides, and required outside edges. All lower-graph edges are kept; upper-graph edges are merely possible. A completion of a state is an injective realization of these named vertices and required edges in a putative graph of the prescribed supports.

A type may have multiplicity at most one if two copies would fail the Section 1 incidence-witness test with a jointly missed color, or with a third distinct present type. This is a genuine upper bound only in that case; other types have no mathematical multiplicity cap. The code's representation bound (58 named outside vertices) is strictly a search cutoff. Passing beyond it, exceeding a depth/node bound, or having no contradiction and no further obligation, returns OPEN rather than closed.

The witness code checks same-side common-neighbor forests and the color-pair forests. It computes the direct-sum cycle-space condition more strongly than the support code: take a spanning forest of each F_c, form its signed fundamental cycles in a common integer edge-coordinate space of F, and demand independent rows. The preliminary dimension test uses the cycle ranks. A full-rank modular elimination certifies rational full row rank, and is used only to avoid unnecessary exact arithmetic. Whenever modular dependence occurs, integer fraction-free elimination with arbitrary precision and gcd normalization checks dependence over Q. A rational row dependence implies every full-size minor is the zero integer, hence dependence over every field. Thus no exclusion relies on a spurious modular rank drop. This test is also valid for the quotient graphs below.

An optional outside edge can be declared impossible if its addition already contradicts one of the necessary conditions. For a triple of two same-side outside vertices and one opposite-side outside vertex, if there are fewer than two common C-colors, at least one of the two potential cross edges must exist; branch on all allowed additions. For an outside-to-color edge with fewer than two known common neighbors, branch on every possible additional existing witness and every allowed fresh witness type, adding all necessary edges to the targets. For a certified independent triple without a pair of known potentially nonadjacent common neighbors, similarly branch on at least one further witness not yet fully represented. A triple involving both outside sides can have common witnesses only in C, which are already fixed. A currently known witness pair whose nonadjacency is not yet determined is accepted optimistically. If a side has fewer than five named vertices, the earlier lower bound gives an obligation to introduce one more vertex of some allowed type.

Each chosen obligation is necessary for every completion of the current state; all possible named or fresh witnesses for it are included, and invalid children are discarded only by necessary conditions. An actual completion would therefore realize some child. Choosing the obligation with fewest children is only an efficiency device. Induction on the finite explored tree proves nonexistence whenever all children close. An OPEN branch is never a certificate. No graph-order bound is imposed by this argument.

## 3. Contracting universal-neighbor tree components

Some ordinary witness trees keep introducing full-mask vertices. The following relaxation eliminates this issue without excluding any real seed.

Let U be the outside vertices with full C-mask and F=H[A union B]. The graph F[U] is a forest, since it is contained in the common-neighbor graph of every pair of distinct C-colors. Each nonfull outside vertex x has at least two C-neighbors. It cannot attach to two vertices in one component T of F[U]: the two attachments and their unique tree path would form a cycle in the common-neighbor graph of two C-neighbors of x.

Contract each component T to one side-neutral full-mask vertex. Keep the two original sides for nonfull vertices; the resulting outside graph F' is simple and the component vertices are independent. There are no parallel edges by the preceding unique-attachment property. For every c in C, each nonfull vertex seeing c has at least two distinct neighbors in the corresponding quotient link (distinct attachments stay distinct). Each component T also has at least two distinct external neighbors seeing c: all |T| original vertices have degree at least two in F_c, and the internal tree contributes exactly 2(|T|-1) to their degree sum. External edges go to distinct nonfull vertices by uniqueness of attachment. The forest property for the common-neighbor graph of two C-colors survives contracting the full forest. For same-side nonfull pairs retain the common-neighbor forest test only on noncomponent vertices, because their two attachments to a component need not identify the same original full vertex.

Contraction of a forest in a graph gives an isomorphism of cycle spaces induced by deleting the forest-edge coordinates, over any field. This holds simultaneously for F and all F_c, since the identical full forest lies in all of them. A quotient relation of cycles would lift to an original sum supported on that forest, which must be zero; original directness then implies that every summand is zero. Consequently the direct-sum test remains necessary on the quotient and on all its subgraphs.

Use only nonfull outside vertices and C as independent-triple targets. Their original cross adjacencies are unchanged. Any actual witness maps to a valid quotient witness. If the triple has a nonfull target, two distinct full witnesses cannot map to the same component, by uniqueness of attachment. For witnesses involving components, the code accepts potentially nonadjacent outside pairs even when their images are adjacent, since their original vertices need not be adjacent. A component and a color are always adjacent. For a triple wholly in C, when full vertices occur we simply omit the obligation: a single quotient component might represent two original witnesses. All of these changes weaken the conditions. No independent-triple condition is imposed with a component as a target.

The quotient witness code starts with the forced named nonfull representatives and one component vertex if full support is present. It need not preserve the number or sides of the original full vertices. It branches on new nonfull witnesses of the original types, or new side-neutral components, and enforces the two-neighbor link condition for each component. The original upper multiplicity bounds are retained on nonfull types only. It never uses an assumed upper bound on the number of components. The same completion-tree proof applies to this relaxation: any original seed gives a quotient realizing its root, and hence a child at every necessary witness obligation.

## 4. Exact reproducible computation

Source files and Git blob identities:

* [support search](../sims/StrictSeedColorFive13.cpp): cdf7e514cad639b7012c95b5964538f38cf357f1
* [canonicalizer](../sims/StrictSeedColorFiveCanon13.cpp): 1efa51ff2d5a7d4bde5a605b0e2effce0be50022
* [unified witness checker](../sims/StrictSeedColorFiveWitness13.cpp): 09369022f1b4bfc86233b9e5a4d746469257f824

Run [StrictSeedColorFive13.sh](../sims/StrictSeedColorFive13.sh) with GNU C++17 and Boost multiprecision headers. The runner explicitly checks the census sizes, all four ordinary shard counts and the final contracted closure. The ordinary exit code 1 means OPEN roots, not an exclusion. The contracted run must exit zero with no open roots.

Local exact logs:

| Case | B subsets | DFS visits | candidate leaves | support pass | multiplicities | repeated triples | forest/rank pass |
|---|---:|---:|---:|---:|---:|---:|---:|
| size-two anchor | 2047 | 39692 | 28143 | 10606 | 10606 | 7001 | 5840 |
| size-three anchor | 65535 | 2491200 | 1462868 | 542024 | 542024 | 538181 | 505541 |

The 511381 retained support pairs reduce to 10703 distinct orbits.

| Ordinary shard | closed | OPEN | witness nodes | exact-rank tests |
|---|---:|---:|---:|---:|
| 0 | 2675 | 1 | 14685 | 311909 |
| 1 | 2674 | 2 | 11087 | 200532 |
| 2 | 2670 | 6 | 27199 | 700526 |
| 3 | 2671 | 4 | 11223 | 169953 |
| Total | 10690 | 13 | 64194 | 1382920 |

The 13 OPEN cases all hit the ordinary depth bound of 35. Their root indices (zero-based in the sorted canonical list) are 1724, 1726, 8394, 8395, 8451, 8454, 8458, 9506, 9515, 9519, 10509, 10542, 10625. The contracted run at depth limit 50 and node limit 1000000 closes all 13 in 2102 nodes and 41336 exact-rank tests, with no OPEN case. The finite computation therefore closes every support pair, proving the theorem.

The proof is all-field and arbitrary-order because the search is an exhaustive witness contradiction, not enumeration up to a total vertex count. Its analytic reductions and executable implementation still require independent review. There is no claim of external novelty verification or of Lean formalization of this theorem.
