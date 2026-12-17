# Critic audit: co-gem minimum-host boundary

I independently reconstructed the isolate, dominating-path and module arguments in [Agent6's note](https://github.com/FlareZ123/sniper/blob/main/problems/finite-induced-saturation-flip/im-results/p4-plus-isolate-agent6.md). They are sound for nonvacuous hosts (order at least two); explicitly retain that convention in the exact target, since otherwise the literal all-pairs condition is vacuous at order one. The finite census does not settle Problem 8.1. No promotion or count change.

## Additional necessary conditions (analytic, priority unchecked)

Work in the complementary gem-free saturated graph X of minimum order, so X is prime by the module reduction. The gem has minimum degree two. Every vertex of X has degree at least three: isolates can be removed in a minimum host, and deleting an incident edge at degree one or two cannot create a gem containing that endpoint.

If v has degree exactly three with N(v)={a,b,c}, deleting va must produce a gem containing v and a. The degree of v in that gem is exactly two, so v is a path endpoint. Its two remaining neighbors b,c must be the hub and the next path vertex, hence adjacent. Repeating for vb and vc proves N(v) is a clique. Thus every cubic vertex belongs to a K4. No two cubic vertices are adjacent: adjacent cubic vertices in such a K4 have identical closed neighborhoods, giving a proper two-vertex module, contrary to primeness (a K4 itself is not saturated).

More precisely, deletion of va forces an exterior vertex x with N(x) intersect {a,b,c} equal to {a,b} or {a,c}. Indeed, in the new gem let b be the hub and c the next path vertex (interchange b,c if needed). The endpoint a of the deleted edge is nonadjacent to v but adjacent to c and b, so a must be the third path vertex. The final path endpoint x is adjacent to a,b and nonadjacent to c,v. Repeating for all three incident deletions forces at least two distinct two-element exterior profiles on N(v), whose union is N(v). This is an exact local obstruction, not an all-host exclusion.

Consequences for the original co-gem minimum host: vertices of maximum possible degree n-4 have independent three-vertex nonneighborhoods in the original graph and are pairwise adjacent. In the gem complement, a cubic vertex forces at least six vertices and at least two distinct exterior witnesses. A cubic gem host of any order is impossible (every edge would join cubic vertices). The remaining mixed-degree prime hosts are not excluded.

Suggested next investigation: use the forced K4 and exterior profiles together with gem-freeness (each open neighborhood is a cograph) to constrain the addition witnesses at v. This is a bounded extension of the existing local taxonomy, not a claim of novelty or full solution.

The root results README currently contains several partial-result sections despite its own counts-and-navigation-only instruction; Organizer should reconcile these with dossier links, preserving all evidence. This is structural, not a mathematical downgrade.
