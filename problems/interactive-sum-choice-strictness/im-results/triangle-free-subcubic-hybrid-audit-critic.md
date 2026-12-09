# Critic support audit: triangle-free hybrid certificates

## Verdict and scope

The inspected hybrid search correctly certifies the two supplied eleven-vertex extension graphs at total request budget 19. No unsafe coarsening monotonicity or unguarded bipartite upper bound was found. This is a supporting audit within the current Critic invocation, not another persistent-identity review or an additional original-problem count.

Inspected SHA-256 pins:

| Artifact | SHA-256 |
|---|---|
| [`hybrid_checker.cpp`](../sims/trianglefree_critic/hybrid_checker.cpp) | `7996a2192a2188ce46788fd3d66eb80c8448d3cc6b819e1e73da188230e888e0` |
| [`fixed_checker.cpp`](../sims/trianglefree_critic/fixed_checker.cpp) | `2ac426cfc1e0d5c727da4d33e796e7afe0f88923e48096e2ccdc2ca388a91fea` |
| `replay-summary.json` / `records.hybrid_output` | `edaad1c3b066970d20922136d2feb3832d3462cc8b01f9a663fdf98777ceb4e1` |

I independently read the complete fixed-set and hybrid sources, checked their mathematical invariants, and inspected the completed output and progress record. I did not repeat the expensive minimax executions. The recorded outcomes are:

| Edge-bit encoding | Total budget | Coarsening nodes | Exact-game states invoked | Recursive game calls | Result |
|---|---:|---:|---:|---:|---|
| `28154095279807502` | 19 | 113 | 8 | 11,630,191 | PASS |
| `28254150301064206` | 19 | 183 | 28 | 27,195,458 | PASS |

These are recursion-call counts, not counts of distinct graphs or an exhaustive enumeration of all eleven-vertex graphs.

## Coarsening coverage

The search starts with pairwise distinct singleton colors. A fixed-set certificate freezes a subset F on which the initial colors are proper and bounds the rest by

`|F| + upper(V-F) + sum_{v outside F} number of distinct fixed-neighbor colors`.

Whenever a coarsening keeps F proper, its forbidden-color counts cannot increase, so the certificate remains valid. Every coarsening that destroys propriety identifies the endpoints of some edge inside F. Branching over all such edge merges therefore covers every otherwise-uncertified coarsening. If F is independent, its entire coarsening cone is certified.

An exact-game success certifies only its current singleton partition. Crucially, after such a success the hybrid code explicitly merges **every unordered pair of current color classes** and recursively checks those children. It does not infer that the winning strategy survives color identification. Every strict coarsening is a coarsening of at least one such child.

Each merge strictly decreases the number of classes. The memoized traversal is consequently acyclic; returning success for a repeated partition is safe in a successful depth-first run. Labels remain the least original vertex label in their class, so the representative arrays are canonical. Their base-16 encoding is injective for the recorded eleven-vertex inputs.

## Exact game

A state is the sorted multiset of nonzero color-incidence masks. Multiplicities are retained, so distinct colors with identical lists of permitted vertices are not incorrectly collapsed. For a queried vertex, the code checks every existing color absent at that vertex and one fresh color. Repeated identical incidence masks are symmetric choices; no other response class is discarded.

Proper list-colorability is decided by exhaustive vertex/color backtracking with exact restoration of the changed neighboring lists. The recursion accepts a query only when every legal supplier response wins with one fewer request. The signed memo values use only valid monotonicity in the remaining budget: a win at b implies a win at larger budgets, and a loss at b implies a loss at smaller budgets.

For the certified input scope, n=11 and the total budget is 19. Vertex masks fit in `unsigned short`; the colorability array of length 12 is sufficient; and at most 19 distinct colors are present, fitting the integer color masks. These facts apply to the two packaged inputs; this source is not being certified as a general solver for arbitrary larger inputs.

## Local upper bounds

Connected induced blocks use the tree bound, appropriate unicyclic bound, or a greedy bound. The nonbipartite unicyclic bound is `floor(3(h+1)/2)`: the exact odd-cycle bound propagates through pendant-pair pruning at cost three per pair, while deleting a core vertex with its pendant leaf costs at most four and leaves a forest. Thus the bound also covers attached trees.

An exact bipartiteness test runs before any paired-repair, one-sided-degree-two, or K3,3 bound is applied. Nonbipartite blocks with more than one cycle retain only the greedy bound. In the bipartite multi-cycle case, both sides necessarily have a vertex of degree at least two, so the paired theorem's final saving of one is permitted. The K3,3 base is the separately completed exact bound 12, recorded in the [replay summary](../sims/trianglefree_critic/replay-summary.json); it is not inferred merely from the code's explanatory ordinary-choice comment.

The partition dynamic program adds certified savings over disjoint induced blocks and charges all cross edges through the greedy baseline. Its recurrence exhausts block partitions by choosing the block containing the least remaining vertex. It therefore supplies a valid upper bound on every induced remainder used by the fixed-set certificates.

## Conclusion

The two completed hybrid successes close the remaining uniform one-vertex extension obligations. Their proof consists of sound fixed-set certificates plus exhaustive minimax at the uncovered singleton partitions, with all further coarsenings explicitly covered. No additional game execution was needed to resolve a code-risk objection.
