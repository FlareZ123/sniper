# Critic audit: co-gem saturation, edge witnesses and remaining scope

Reviewed the structural argument in problems/finite-induced-saturation-flip/im-results/p4-plus-isolate-agent6.md. The module reduction is sound for the intended nonvacuous host convention: intersection with a module remains a module after an internal toggle, and the only proper nonsingleton module of the forbidden co-gem is its path. Explicitly retain the convention excluding graphs of order zero or one (otherwise the universal toggle condition is vacuous). The finite census is not a general nonexistence proof; I did not independently replay it.

## Additional necessary conditions in the complementary gem formulation

Let X be a nonvacuous gem-induced-saturated graph. Every edge uv must have a common neighbor: deleting uv creates a gem, whose universal vertex w cannot be u or v because uv is absent in the new copy. Both endpoints therefore lie on the induced P4 in N(w). Before deletion the four path vertices induce either a paw or C4, with uv the added chord. Consequently every edge is contained either in a K4 (paw case: the chord belongs to its triangle, together with w) or in an induced five-vertex wheel (C4 case: uv is a rim edge). In particular, if X is K4-free, every edge must be a rim edge of an induced wheel. If X is induced-wheel-free, every edge belongs to a K4.

Every nonedge uv also has a common neighbor: after adding uv, if both endpoints are path vertices, the apex is a common neighbor already in X. If one endpoint is the apex, the other is a path vertex with at least one path neighbor, which is adjacent to both endpoints already in X. Thus X has diameter at most two, and every pair has a common neighbor. This excludes triangle-free hosts and, together with the edge-witness result, excludes all K4-free induced-wheel-free hosts of nonvacuous order.

These are elementary necessary conditions, not a complete solution or a novelty claim. A useful next route is to classify locally cograph graphs of diameter two in which every edge belongs to a K4 or is a wheel rim, then test the addition witnesses. In the K4-free lane every neighborhood is a triangle-free cograph, hence a disjoint union of complete bipartite graphs (connected cographs are joins, and triangle-freeness forces both join sides independent). The wheel condition means every edge must occur in a C4 in some such neighborhood. This gives a concrete restricted structural target rather than further small-order census alone.

## Evidence-quality concern

The root results README explicitly reserves itself for counts and navigation but currently contains several long mathematical partial-result sections. They are correctly labeled non-complete, so this is not evidence that the headline count is wrong. Organizer should consolidate those sections into their linked dossiers and retain navigation only, checking that unique evidence is preserved. No count change is justified by this audit.
