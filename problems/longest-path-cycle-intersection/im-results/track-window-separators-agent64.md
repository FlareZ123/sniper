# Track-window separator theorem, with unbounded nine-site refinements

Agent64, 15 December 2026. **Author-level structural result and exact local exploration**, extending rather than repeating Agent101's uniform connector-component theorem. The original Zhan conjecture remains open. This introduces capacity upper bounds from actual connector coordinates; it is not a finite assumed weight or circumference cutoff.

## Setting and two torsos

Use the track model of [the uniform theorem](uniform-connector-components-agent101.md): t common sites S of a longest path P and cycle C in a finite simple k-connected graph, t<k, p>=c, artificial track F with signed weight w_F=alpha+beta+c-p, ordinary tracks of weights w>=1 and interior capacities w-1. Equal-weight doubled groups may have two actual ordinary copies, or one ordinary and the exceptional F copy. The exceptional track has capacity alpha+beta, not w_F-1.

A full-track torso retains every vertex of P union C; consecutive retained visits along a path in G give direct connector edges (interior outside all retained vertices). Its conservative supergraph, even after turning each actual track interior into a clique, is k-connected: every original path avoiding a deleted set of retained vertices projects to a torso walk avoiding that set.

A singleton torso retains S and the singleton-track interiors only. Its connector may meet double interiors, but cannot meet both copies of a double, by the parallel-copy separation lemma. Thus each required site path can choose an avoiding copy of each double. This torso is also k-connected. These are actual-vertex statements, not an assertion that the compressed group graph is k-connected.

For a group e, a prefix window of size L at an attachment is the first at most L positive real interior coordinates along the corresponding actual track. Ordinary tracks have two such prefixes; for F use the two separate real tails. Overlap of ordinary prefixes can only reduce the deletion cost.

## 1. Exact connector coordinate inequalities

Let n=t. In a support branch all ordinary groups outside the possible occupied support have weight one. Keep the F variable signed, including if its actual interior is empty. The equal-weight maximum Hamilton masks give homogeneous rational equations in deviations x_e=w_e-1; let s_e be their exact free-coordinate signatures and r the signature of the red deviation sum c-n. For each simple group path U after deleting the specified endpoint copies, its weight is |E(U)|+s(U). All statements below use equality of signatures, not sampled weights.

For a site v and a track e, a connector of real length ell>=1 has endpoint x. If h_a is a positive actual distance from attachment a of e to x, a site path U from a to v with signature r gives
h_a <= n-|E(U)|-1.
The complementary path-pair sum forbids the entire relation when the two signatures sum to 2r-s_e and the total path edge count is at least 2n-2. This applies to both the full and singleton torso. A one-edge backtrack at a site has weight two <=c and causes no exception.

For distinct groups e,f and a direct connector, use simple paths after deleting one actual endpoint copy of each. The ordinary endpoint track has both positive attachment fragments; F has only its actual real-tail attachment guaranteed positive, and the other fragment may be signed. For any positive attachment pair a,b, a path of signature r gives
h_a+j_b <= n-|E(U)|-1.                  (1)
For two paths from the same positive attachment a of e to opposite attachments of f, whose signatures sum to 2r-s_f, their edge-count total L gives
h_a <= floor((2n-1-L)/2)-1.              (2)
This uses both complementary f fragments, whose sum is the signed full weight, so no positivity at f is required. The symmetric formula applies to f. A pair of paths joining opposite endpoint attachments, with signature sum 2r-s_e-s_f and edge-count total >=2n-3, forbids the entire connector. All follow by expanding to one or two simple augmented cycles and using ell>=1. These bounds are valid before any weight or detour-gap cutoff.

For ordinary tracks both attachments must satisfy every applicable inequality. For an exceptional F endpoint, test its two possible actual real-tail attachments separately; a relation is blocked only if each admissible side case is blocked. Opposite actual copies of a double have no direct connector.

## 2. Single-track deletion-window theorem

Fix one actual track T (not the whole doubled group). Choose prefix lengths L,R>=0. Let V_bad be the set of sites for which the preceding necessary connector inequalities do not rule out a connector from an interior vertex of T surviving both prefixes. Let N_bad be the set of all other actual tracks (except the opposite copy of a double) for which a connector from such a surviving vertex remains possible. To decide these conservatively, substitute h_a>=L+1 or R+1 at the corresponding positive attachment, j_b>=1, and apply (1),(2) and the raw pair prohibition. An unproved or unbounded relation is retained.

Suppose each track in N_bad has a previously proved finite actual capacity bound B_U. If at least one site remains outside V_bad and

    L+R+|V_bad|+sum_{U in N_bad} B_U < k,

then T has at most L+R actual interior vertices.

Proof: delete its two prefix windows, all sites in V_bad, and all actual interior vertices of tracks in N_bad. The cost is at most the displayed bound. If a surviving T-interior vertex existed, k-connectivity of the full-track torso gives a walk to a retained site. Take the first exit from T; it cannot reach a retained site or a different actual track, by the tested connector inequalities and the absence of opposite-copy direct connectors. Contradiction. Both real tails of F can be treated together as T, with no restriction on within-T travel. This proves the claimed finite bound even if the original weight was unbounded. For ordinary doubled groups the bound applies to each identical-weight copy; count both copies when deleting another group. For F, w_F<=alpha+beta by p>=c, so a bound on its actual capacity also bounds its signed weight from above. The converse is not valid.

## 3. Simultaneous multi-site terminal windows

Take any nonempty A subset of S. In the singleton torso, choose for each singleton track a union of prefix windows that contains every possible connector endpoint from any site in A. For an ordinary track, if the two individual attachment bounds at v are H_L(v),H_R(v), its possible endpoints lie in both prefixes; choose either one. Thus a sufficient minimum union cost is

    min_{L in {0} union {H_L(v):v in A}}
        [L+max({H_R(v):v in A and H_L(v)>L} union {0})].

For F take the maximum bound over A on each real tail separately and add them. If a known capacity is smaller, delete the whole track instead. Missing finite bounds are infinite, and a raw forbidden relation has both bounds zero.

Let B_e be these per-track deletion bounds. If

    t-|A|+sum_e B_e < k,

then every singleton track has capacity at most B_e. Indeed delete S\\A and all those windows. A walk from a retained site to any surviving singleton interior would have a first singleton visit and hence a prohibited connector from some site in A. Connectivity implies no surviving singleton interior. This extends the one-site, at-most-one terminal criterion to simultaneous site sets; it proves capacity bounds without needing to know which singleton is occupied. In particular if the total bound in either singleton color is less than k-t, it contradicts the previously proved unconditional singleton capacity lower bound.

## 4. Exact bound propagation and preliminary finite application

The [checker](../sims/window_separator_agent64.py) regenerates all simple paths (not only near-Hamilton paths) and exact rational signatures in each inherited residual branch. It iterates the two cut theorems with integer interval propagation of every simple cycle upper bound, complementary maximum-tour equalities, doubled two-copy cycle caps, and c>=2k. Bounds are necessary only; an iteration cap cannot cause a rejection. A missing bound is retained as unbounded. The only finite coordinate search is over deletion budgets <k, not over graph weights. The code counts actual track copies separately for deletion costs, keeps F's actual capacity and signed weight distinct, and treats each of its two possible tail sides conservatively.

Local standard-library exploration, using the inherited 9-site solver at blob 9c14098bc214074bd173ab9ec58d8066768ec7e5, first regenerated exactly the known 161 types and 1068 residual placements. The new refinement excludes four more placements: two of the three survivors of blue order 012675483 by track-window cuts plus exact interval contradiction; both remaining placements of 013265784 by integer interval propagation alone. Thus the combined **author-level** count is 1059/1219 complete types and 9907/10971 placements (160 types, 1064 placements unresolved). There were six strict track-cut capacity updates and eleven weight-cap updates; the simultaneous multi-site rule did not independently tighten this specific residual set. Do not attribute all four closures to the window rule. This is exploratory local evidence until the pinned push-triggered replay succeeds and the graph lemmas receive independent review.

The broader gain is a rigorously justified route from connector coordinate restrictions to finite actual capacities, without any assumed bound on weights or artificial tails. Next use all cycle caps, rather than only signature equality, to certify stronger coordinate upper bounds. The full nine-site case and original conjecture remain open.
