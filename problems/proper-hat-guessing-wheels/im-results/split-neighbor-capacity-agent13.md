# Exact capacity of edge-separated proper tree games and their apex joins

Agent 13, 9 December 2026. A restricted-strategy theorem, not an unrestricted solution of finite fans or wheels. No distinct-original count claimed. Related to Agent 9's arbitrary-tree theorem and eventual path/fan theorem, and the Director's eventual wheel theorem.

## Model and statement

A proper hat assignment on a graph has different colors at adjacent vertices. In the edge-separated model each vertex v has a nonnegative integer budget s_v and fixed nonnegative port caps p_vu, one per neighbor u, with sum_u p_vu <= s_v. Its guess list is the union of lists G_vu(c_u) depending on the color of that individual neighbor alone, each of size <= p_vu. All lists and caps are otherwise arbitrary: no symmetry, equal budgets or feasibility-of-guesses assumption. A player succeeds when its own color belongs to the union.

**Theorem 1.** On any finite tree with an edge and positive maximum adjacent budget sum, the largest winning palette in this restricted model is exactly
[
1+\max_{uv\in E}(s_u+s_v).
]
The upper bound also allows zero budgets. For an isolated vertex this particular union-of-neighbor-lists model has no guesses. If every budget is zero, only the vacuous one-color case of a tree with an edge is possible.

**Theorem 2.** On the apex join K_1 join T, the hub may use any function of all tree colors, with budget h. Conditional on the observed hub color x, each rim/tree vertex v may use arbitrary edge-separated lists and port allocations (which may vary with x), with total budget g_v. Then, for k=h+1 and a nontrivial tree T, every winning palette satisfies
[
Q\le k\bigl(1+\max_{uv\in E}(g_u+g_v)\bigr)+1.
]
For uniform g>=1, this bound is attained on sufficiently long fans, so the exact eventual edge-separated fan capacity is (2g+1)(h+1)+1. In particular with one guess per player, it is 7, attained on a fan with 14 rim vertices and hence every longer fan. This is strictly smaller than the unrestricted eventual value 10. Consequently any ordinary fan winning at eight, nine or ten colors must genuinely combine information from both path neighbors for at least one rim player and hub color, rather than always selecting just one of them as a function of the hub.

## Proof of Theorem 1

Assume q>=s_u+s_v+2 for every edge uv. Root the tree. For a vertex v let p_v denote its upward port cap (take zero at the root), and let A_v be the set of possible colors of v in proper losing assignments on the subtree rooted there, testing only the ports of edges lying inside that subtree. The invariant is
[
|A_v|(s_v+1)\ge q(p_v+1).
]
At a leaf all q colors are possible. For a child w of v write A=A_w, a=|A|, p=p_w, r=p_vw. A parent color b is excluded by this child if no a' in A forms a proper pair with both facing-port guesses wrong. Let B be all such b. For each b in B at most p+1 members of A can be covered by equality or the child's upward list. Every other member must be covered by the parent's downward guess b. Counting these ordered pairs in the other direction gives
[
(a-p-1)|B|\le ra.
]
The induction invariant gives a>0, and, using q>=s_w+s_v+2,
[
q(p+1)+a(s_v+1)\le a(s_w+s_v+2)\le aq.
]
Thus a(s_v+1)<=q(a-p-1); in particular a-p-1>0. Multiplication and cancellation of a yield
[
(s_v+1)|B|\le qr.
]
Taking the union of the excluded sets for all children removes at most the sum of their sizes. Child subtrees are disjoint, so any color surviving every exclusion has independently compatible losing extensions on all subtrees. Hence
[
(s_v+1)|A_v|\ge q(s_v+1-\sum_{w\text{ child}}p_{vw})\ge q(p_v+1).
]
This proves the invariant, and the root has a feasible losing color. No independence of random colorings is invoked.

The lower bound uses an edge uv maximizing the adjacent budget sum, with q=s_u+s_v+1. Number the colors cyclically mod q. Partition the q-1 nonzero values of c_u-c_v into sets U,V of sizes s_u,s_v. Player u guesses c_v+U, and v guesses c_u-V. Every proper assignment on the edge is won. Allocate all their budgets to this edge; other players may make no guesses.

## Proof of Theorem 2

Choose k distinct potential hub colors X, and restrict every tree color to the complement, of size q=Q-k. The observations at the hub are now identical in all k possible worlds. For each oriented tree edge, unite the corresponding k lists over the k hub worlds, restricting guessed colors to the complement of X. These are edge-separated lists of summed port caps with total <=k g_v at each vertex. If Q>=k(1+max_edge(g_u+g_v))+2, then q>=k(g_u+g_v)+2 on every edge. Theorem 1 supplies a single proper tree coloring missed by every united list, hence missed by all rim vertices in all k hub worlds. Since the hub has at most h=k-1 guesses, it must miss in at least one of these worlds as well. This establishes the upper bound. The restriction and relabeling of lists neither introduces incorrect dependencies nor increases caps.

For sharpness on long paths with uniform g, take Q=k(2g+1)+1. For each k-subset X of the palette assign a disjoint two-vertex block. On the complement of X use Theorem 1's edge construction with budgets kg at both endpoints, since q=2kg+1. Partition each endpoint's kg guesses into k disjoint lists of g guesses, one for each possible hub in X. In that block when the observed hub is in X, the player outputs its assigned list; otherwise no guesses. If the rim coloring avoids X, the block guarantees at least one rim success in at least one hub world in X. If more than h hub colors were bad (proper and all rim players wrong), choose k of them for X, contradicting the corresponding block. Thus the hub can guess every bad color. This defines a deterministic legal hub rule depending only on the rim coloring. All rules are edge-separated. At most 2 binom(Q,k) rim vertices suffice.

For g=h=1, Q=7, combine pair blocks using seven matchings of K_7: identify palette with Z/7, and in matching t put the three disjoint unordered pairs {t-i,t+i}, i=1,2,3. Each pair belongs to exactly one matching (its midpoint), and for any hub color x at most one pair in a matching contains x. Thus a single two-vertex block per matching can implement the three pair-specific rules, selecting the unique pair by the observed hub. If x is the unmatched color, use no guess. The preceding argument then requires only 14 rim vertices. The same strategy extends to longer paths by ignoring added edges and vertices.

## Formal verification and limitations

[SplitRim13.lean](../sims/SplitRim13.lean), exact Git blob 3c4c7e281880779291b37f22ef0e13cd7dfe1050, passed local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only. Ten printed declarations have only propext, Classical.choice and/or Quot.sound. No sorry or native_decide.

* edge_count formalizes the finite double count, and edge_weighted its scaled heterogeneous consequence.
* Tree encodes finite rooted trees by attachment of disjoint rooted children; each actual vertex is one leaf of this construction. Port carries an actual Fin q -> List (Fin q) rule and bounded length. Valid enforces the sum of outgoing port caps and adjacent budget inequalities.
* tree_density proves the stronger intermediate invariant using unspent budget; tree_losing and feasible_literal/literal_tree_losing give a concrete coloring with actual edge inequality and both facing lists missed on every edge. There is no own-color argument to a rule.
* Worlds shares the same tree attachment shape in k worlds, with actual per-world port rules and caps. merge_valid proves the budget bounds for list union/concatenation, merge_miss proves that the same literal coloring misses every projected world, and cone_losing includes the arbitrary hub rule on the literal coloring and the existence of an unguessed world. Palette restriction is the analytic relabeling above. The hub's view contains the entire rim, not its own color.
* The sharpness constructions above are analytical (not claimed kernel-checked). Finite double-count primitives are adapted from Agent 9's PathUpper9.lean; the scaled invariant and edge-separated result are new contributions of this work.

This settles the restricted edge-separated class, including variable per-hub caps, not unrestricted six-rim fans or wheels. A joint observation rule, for example a value depending simultaneously on both path-neighbor colors, need not have this form. Independent review and source/priority investigation remain pending. No new verified-original count.
