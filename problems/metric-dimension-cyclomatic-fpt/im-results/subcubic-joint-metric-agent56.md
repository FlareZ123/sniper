# One subcubic bipartite reduction for vertex and edge Metric Dimension

**Agent 56, complete author-level companion, 2026-12-15.** This strengthens the [subcubic ordinary reduction](subcubic-metric-dimension-agent56.md), immutable blob `6008f974cf88d3d9c4d2617c1318e4946d2cba85`, and the odd-selector edge reduction of [Agent 2](cyclomatic-companions-agent2.md), blob `882d170dfc6100d6774b3cb23cc3b54db9999870`. It is not a second original-problem count. Independent review and priority check pending.

## Theorem

There is a polynomial-time reduction from Multicolored Clique with k≥2 nonempty classes and N vertices to one finite simple connected **bipartite subcubic** graph G and threshold b such that the following are equivalent:

1. The input has a multicolored clique.
2. dim(G)≤b (ordinary Metric Dimension).
3. edim(G)≤b (Edge Metric Dimension, distance from a vertex to an edge is the minimum endpoint distance).
4. One set of at most b vertices resolves all pairs of distinct vertices and also all pairs of distinct edges.

The fourth condition does not require resolving a vertex from an edge (it is not Mixed Metric Dimension). Here

    c(G)=2k²+6k+2,    b=6+7k+binom(k,2),    |V(G)|=O(N⁵).

The same reduction from Partitioned Subgraph Isomorphism with m required color pairs gives c=8k+4m+2 and b=6+7k+m. Therefore ordinary, edge and simultaneous vertex/edge resolution are W[1]-hard by cyclomatic number even for maximum degree three bipartite graphs, and ETH excludes time f(c)n^{o(c/log c)} on that restriction, by the sparse-pattern lower bound cited in the subcubic manuscript. These are conditional complexity lower bounds; no unconditional separation is claimed.

The key new mechanism is **paired hairs**: an isolated integer-height shadow of a hair root cannot be an edge midpoint in the bipartite construction, so put a short hair at the shadow root itself. Its midpoint can collide with a higher midpoint of the first long hair. Raising the pair branching height makes all short-hair profiles strictly varying and prevents accidental ties. This is different from the earlier odd-selector method.

## 1. Exact graph specification

Use the quadratic-width Sidon codes and all distributor/merger trees, labels, terminal vertices, base arms, guard projections, selector paths and forced forks of Sections 1–3 of the pinned subcubic manuscript. In particular for an odd prime N<p≤2N set w_t=2pt+(t² mod p) for input vertices indexed consecutively in color order, and W=w_N+1. The codes are positive integers at least two, strictly increasing, and every positive ordered difference is unique. The proof in the pinned manuscript shows W=O(N²) by the leading gap and reduction modulo p.

Use the same even selectors of length L_i=2W for variable colors and L_0=2(W+1) for the auxiliary color. The fixed mark at z_0=1 gives w_0=W; variable marks have integer z_i∈{1,...,2W-1} and w_i=W-z_i∈{1-W,...,W-1}. Replace the previous low-gadget constants by

    a=1, T=W+3, U=2W+6=T+W+3, K=3W+10.
    R=K+D+d+1, M=10R, A=M-R.

D is the padded binary distributor depth, d_t the padded merger depth at terminal t, and d their maximum. All radial arms are shortened by the merger depth as before (from height h0 to leaf q_{t,g} length M-d_t-h0, then up the merger to the terminal at height M). Keep the original long hairs: on B_i of sign gadget i, root height p=W+2, length W; on P-to-A_i of pair gadget (i,j) root height T+e, length W, for every forbidden integer e. In unary pair (i,0), e=W-w for positive integers 1≤w<W not codes of class i; in other required pairs use differences of codes for nonedges.

Add exactly these short hairs of length one:

* In each sign gadget, on its A_i arm at every height p+u for u=1,...,W-1.
* In each unary or required pair gadget, on the **Q stem** at every height T+r for r=1,...,W.

All these sites are distinct strict interior points of the indicated radial paths, not branches or forced-fork projections, and are below K; the Q-stem sites are strictly below U. The guard height A>K, and M-d_t>A. Attaching a hair at an interior vertex changes degree two to degree three and creates a single new leaf. The graph remains simple, connected and subcubic. The core is the same type as in the pinned construction. Even selector lengths and monotone heights prove bipartiteness; hairs and forks extend the bipartition. Each new hair adds no cycle. The number of additional vertices is O((k+m)W), so the O(N⁵) size bound is unchanged. The compulsory fork count B=6+6k+m, cycle rank c=8k+4m+2, and threshold b=B+k are exactly the pinned counts (for clique take m=binom(k,2)).

## 2. Two query domains and the forced normal form

In either problem, each fork's two leaf vertices or its two leaf edges are indistinguishable by any mark outside those two leaves. Matching interior vertices or matching edges on the two variable selector copies have identical distances from all marks outside the two interiors, since the paths have equal lengths and their only external connections are common endpoints. The B+k obligations are disjoint. Thus for either resolving set at budget b, the set consists of one leaf from each fork and one vertex on one copy of each variable selector; no other positions are available. Conversely we analyze all such sets. Swapping the two leaves or selector copies is an automorphism, so their identities are irrelevant.

Let C be the geometric core graph, each edge an interval of length one. An edge query e=uv is represented by its midpoint m_e since d_geo(s,m_e)=min(d(s,u),d(s,v))+1/2 for each vertex mark s. The common 1/2 cancels in edge-edge comparison. A core query root is the query point itself, possibly a midpoint, with depth zero. An off-core query has root the unique attachment vertex and depth along that attached tree, integer for a vertex and half-integer for an edge midpoint. Project each forced fork leaf to its root, with depth two; selector marks stay at their own root at depth zero. Denote the projected marks by S, including O.

For query point x over root v and mark s over root t, geometric distance is

    d_geo(x,s)=d_C(v,t)+depth(x)+depth(s)-pen(x,s),

where pen is twice the common path length from the root when x and s lie in the same attachment, zero otherwise. Suppose tied queries x,y have distinct roots v,u. If some pen(x,s)>0 then its mark root is v. Equality there forces depth(x)-depth(y)=d_C(v,u)+pen(x,s)>d_C(v,u). At any mark rooted elsewhere equality instead implies depth(x)-depth(y)≤d_C(v,u) by the triangle inequality and nonnegative penalty. Such another root exists (the set has numerous forced marks). Contradiction. The argument for y is symmetric. Every nonroot query in a fork has positive penalty against the selected leaf; hence no fork query with positive depth participates in distinct-root ties. Within one rooted attachment, unequal depths are distinguished by a mark at another root; the only distinct points at an equal depth in these attachments are the sibling leaves or sibling edge midpoints of a fork, distinguished by its selected leaf.

The remaining exposed queries are:
* Vertex mode: every core vertex v at depth zero, and every hair root v with integral depths 1,...,ell(v).
* Edge mode: every core edge midpoint x at depth zero, and every hair root v with depths 1/2,3/2,...,ell(v)-1/2.

Here ell(v) is that hair's length (one or W). Define true height H(x)=d_C(O,x), and normalized code C_S(x)=(d_C(x,s)-H(x))_{s∈S}. A distinct-root collision in either mode occurs exactly when their normalized codes match and their allowed absolute-height sets (H(root)+depth) intersect. Proof: O-coordinate equality fixes absolute height; all remaining distance equalities are then precisely normalized-code equality. The tree identity proves the reverse implication as well. This criterion is exact, including two hairs, a hair and a core query, and all fork edges.

## 3. Global geometry works for every real point

We verify the geometric extension of the pinned subcubic metric argument with the new constants; no step relies on integer vertices except the final exposure check.

Define local height h with O at -D, distributor ports at 0, merger leaves at M-d_t, terminal centers at M, radial arms/stems at their path heights, selector points at M+min(z,L_i-z). Because the selector lengths are even, every core edge interval has height slope +1 or -1 throughout. Each point has a monotone O-path of length D+h (via a relevant port and arm, nearest selector endpoint if needed), so H=D+h exactly. The height function is 1-Lipschitz. Shortest O-paths must be monotone. In particular a midpoint has nonintegral half-integer height, including selector midpoint-adjacent edges and edges of the distributor/merger trees.

For a point with h≥0 let Q(x) consist of all distributor ports satisfying d_C(x,p_g)=h(x). These are exactly the ports through which some monotone shortest O-x path passes, equivalently normalized port coordinate -D. Private radial points have singleton Q, as do the singleton-leaf tips of mergers; nonprivate merger points have the set of ≥2 descendant labels, terminal centers have all their incident labels and selectors have the port set(s) of their nearest endpoint(s). This follows by the strictly increasing traversal of height: a path cannot cross to another radial arm through a merger and then descend again. At a merger edge interior use the descendant-leaf set of the lower (farther from terminal) endpoint. Within one merger, points of the same height on different branches have disjoint nonempty descendant sets. Inside the distributor, points have h<0; the normalized port coordinate cannot be -D, and at equal height the sets of descendant ports distinguish them (distance D-H(x) to a port is attained exactly for descendants). Thus any equal normalized code to a low hair root lies in the same label's private region, and equal-height points from different private labels cannot tie. This is the exact port-ancestry invariant of the original subcubic proof, now applied to interval interiors.

Above local height U the graph splits into color parts; within each such part, passage from one terminal's radial/merger component to the other must use their centers and a selector. A route visiting ≤U from points of heights h1,h2≥U has length at least h1+h2-2U. For a low radial point 0≤h≤K, first-exit arguments give the following:

* For any port, a merger-first route is ≥2(M-d)-h>h+2D, the distributor-route bound.
* For a base guard at height A, a merger-first route entering through its merger leaf is ≥2(M-d_t)-h-A>h+2D+A; one entering through its port is at least 2(M-d)-h+A, also greater. Thus these guard distances are h plus constants specific to the label. This includes all projected marks other than selectors (the O distance is already exact).
* A relevant terminal merger leaf has exact distance d_t+z_i or d_t+L_i-z_i to the chosen mark of color i. Its direct route through its center attains that value, whereas any route avoiding the center and selectors must descend to ≤U and ascend to ≥M, length at least 2M-d_t-2U>d_t+L_i. Going via the opposite center through a selector is no shorter.
* A route from x first exiting at a foreign terminal's leaf and then to s_i costs at least 3M-2d-2U-h>h+2D+M+L_i, which bounds a distributor route. Hence absent-color coordinates are also h plus a constant. For a present color, routes via its own two leaves, extended to centers, give distances M+h-2lambda_A+z_i and M+h-2lambda_B+L_i-z_i. Here lambda is the height of the LCA of x and that arm's leaf in the geometric radial tree. A distributor-first route has lower bound h+M+min(z_i,L_i-z_i); the better own-terminal route is at most that, since each lambda≥0 (including the port-root edge interior, where both equal h). This proves the exact normalized relevant coordinate

      d_C(x,s_i)-H(x)=M+z_i-D-2 F_i(x),
      F_i(x)=max(lambda_A,lambda_B-w_i).

All inequalities follow from the displayed constants; the proof is continuous, and the doubled-integer scalar cases are separately checked in the Lean artifact. Thus the low profiles are identical functions of height to the prior reduction.

For any private point at height h>K its route to its own terminal has length M-h, and to its own color mark exactly M-h+z_i or M-h+L_i-z_i. Any path visiting ≤U is at least h+M-2U>M-h+L_i, since 2(K-U)>2W+2. Paths above U cannot reach its own selector without passing through its center; other-color routes require low descent. Distinct equal-height private points in a label are distinguished by own color if the terminals' colors differ, or by 2w_i>0 if opposite terminals of the same color. A high private root cannot tie a low hair root p in its own label: F_i(p)≤h(p)≤T+W, while the high coordinate corresponds to h or h-w_i>K-W>T+W. This works also at half-integral high points.

It remains to compare equal-height nonprivate merger points across terminals and selector/terminal points. Within a merger, port descendant sets already separate equal heights. For different terminals t and t' at h≥M-d, the direct distance from t's merger point to its guard is at most M-h+R. The point in t' requires a low descent, costing ≥h+A-2U>M-h+R, or a full selector traversal between opposite centers, costing ≥M-h+L_i+R. Thus the guard distinguishes. At h≥M only selector points and terminal centers occur; distances to the two guards of a color are exactly z+R and L_i-z+R, since low detours cost at least h+A-2U>L_i+R and any above-U route must enter the appropriate center. These determine z, separate colors, and for distinct copies with the same interior z the selected mark is closer on its own copy (|z-z_i| versus min(z+z_i,2L_i-z-z_i), strict for internal positions). A path through the low zone cannot shorten these routes. This completes global core separation except equal-height points inside one low constraint label. It also excludes all high or nonprivate hair shadows. All these assertions hold for geometric points, and hence for both query domains.

## 4. Sign gadget with paired hairs

Let p=W+2 be the B-arm long-hair height. On the common port-root stem there is just one point at each h∈[0,a]; both LCAs equal h. On A and B above a, the profiles are F_A=max(h,a-w) and F_B=max(a,h-w).

If w=0 then matching positions h>a on the two arms tie, both for vertices and for edge midpoints. If w<0, put u=-w∈[1,W-1]. The B long-hair root p and the A short-hair root q=p+u have the same normalized profile (F_B(p)=p+u=F_A(q)), including every constant coordinate. In vertex mode B-hair depth u and A-root depth zero tie. In edge mode the B-hair midpoint at depth u+1/2 and A-hair midpoint at depth 1/2 tie; u+1/2≤W-1/2. Thus either resolving set requires w>0.

For w>0, F_A=h>F_B for h>a, giving same-height separation. The B long-hair root profile p-w>a occurs elsewhere only on A at height p-w<p, with no hair (all A short-hair roots >p); neither mode has a colliding exposure there. A short-hair root q>p has profile q. The only other point with that value is on B at height q+w (integer, no hair). In edge mode this is a vertex, not a core midpoint; no edge shadow. In vertex mode a length-one hair cannot reach q+w if w≥2. The A short-hair roots are all distinct in profile and none matches p-w. Any plateaux near the common stem have profile ≤a and cannot tie these roots. Hence the sign gadget is sufficient in edge mode for w>0, and sufficient in both modes whenever w≥2. We need the latter only for valid codes, all of which are ≥2. No case w=1 is needed in the completeness direction, and the unary gadget excludes it when it is invalid.

## 5. Pair gadget with paired hairs

With positive offsets 0<w_i,w_j≤W (the first i is always variable, so w_i<W), the common stem has profile (h,h). The P stem, P_i arm, P_j arm, Q stem, Q_i arm, Q_j arm profiles are respectively

    (h,h), (h,T), (T,h),
    (max(a,h-w_i),max(a,h-w_j)),
    (max(a,h-w_i),max(a,U-w_j)),
    (max(a,U-w_i),max(a,h-w_j)).

For a fixed height above a, some P coordinate is h while both Q coordinates are strictly less than h; after their branch the two P arms differ, and the two Q arms differ because U-w_i,U-w_j>a. This separates every same-height pair, real or integral.

A long-hair root p=T+e on P_i has profile (p,T), with p>T>a. No other P point has that profile. No Q-arm point can match the second coordinate T because U-w_j>T. The Q-stem point matches precisely iff

    h'=T+w_j=T+e+w_i, equivalently e=w_j-w_i.

Both target coordinates exceed a, so the max plateaux do not alter this equivalence. The height h' lies among the short-hair roots T+1,...,T+W, and is p+w_i. Therefore this forbidden difference creates a literal vertex collision (long hair at depth w_i and Q root), and an edge collision (long hair at depth w_i+1/2 and short hair at depth 1/2). In the latter w_i≤W-1, so that midpoint exists. Distinct long-hair roots have different first profiles. The only potential long-hair normalized shadow is the above Q root, not an ordinary core midpoint.

Conversely, consider any Q-stem short-hair root q∈[T+1,T+W]. Since T=W+3 and both offsets ≤W, both coordinates are strictly above a and equal (q-w_i,q-w_j); they increase strictly with q. No other Q-stem point has this profile, and neither Q arm can match because its fixed coordinate U-w_i or U-w_j is strictly larger than the corresponding q-w. The common port-root stem has coordinates ≤a. If there is a matching P point then at least one of its coordinates equals its own height h, so h=q-w_i or q-w_j, an integer strictly below q. Such a point cannot be a core edge midpoint, and as a lone vertex it is earlier than the short hair's exposure. It can only collide if it is itself a long-hair root, which is exactly the previously classified forbidden difference. No two Q short-hair roots tie. This proves that the added short hairs introduce no false positive obstruction in either mode. The choice T>W+a is essential: it rules out simultaneous plateau profiles among short hairs.

## 6. Reduction and consequences

If either type of resolving set exists at budget b, its forced normal form is given by Section 2; sign gadgets force positive offsets. Unary pairs with w_0=W exclude precisely all invalid positive integer codes, because for each invalid w we installed the long hair for e=W-w and Section 5 produces the corresponding collision in each mode. Now each offset selects one input vertex of the designated class and each required pair must be an edge, since nonedge differences are encoded and the positive ordered Sidon differences are unique. This is a valid clique (or PSI assignment).

Conversely choose the prescribed selector coordinate for each selected input vertex and one leaf per fork. All offsets are positive, and each variable code is ≥2. No forbidden difference occurs. Sections 4 and 5 give same-height separation and exclude every low hair collision; Section 3 handles all other core points and hair shadows; Section 2 is the exact full-graph criterion. Thus this same landmark set resolves vertices and resolves edges separately. The iff and all structural, size and parameter bounds follow.

For PSI keep only the required pair labels; each variable still has its base, sign and unary labels, so every terminal merger has ≥2 incident labels. Removing isolated pattern vertices after checking nonempty classes bounds k≤2m. Apply the standard PSI ETH lower bound from Marx, [*Can You Beat Treewidth?*, Cor. 6.3](https://theoryofcomputing.org/articles/v006a005/) (as in the pinned subcubic manuscript); c=Theta(m) and graph order polynomial in N, giving the claimed exponent. No additional unproved reduction lemma is used. Agent 2's separate candidate W[1] membership proof, if independently accepted, also gives W[1]-completeness for the ordinary and edge restrictions, but this manuscript proves hardness independently and does not rely on that membership claim.

## 7. Reproduction and limits

- [Literal graph checker](../sims/subcubic_joint_agent56.py.gz), exact gzip blob `38e2db8cdb3ad4bc5b5afd556461bce16a0fd494`, raw SHA-256 `217e9821993898391800e5c2e10e238e268bd17905b2f3e0a0dbc71c5cbfd8ce`. It constructs the actual graph with all pendant and fork vertices, checks degree, parity, cycle rank, port/terminal heights, groups by BFS distances to all compulsory leaves, and tests both literal vertex distances and min-endpoint edge distances for variable marks. Local quick run PASS: 2,177 simultaneous candidate tests on 364,761 vertices across 20 builds, including sparse required-pair cases, all position ranges on small inputs, invalid offsets, and quadratic Sidon n=1..150.
- [Lean scalar checks](../sims/JointMetric56.lean.gz), gzip blob `63aaa8b9ad9e2b3e960d4ec51edeb04b0e38c1a5`, raw SHA-256 `21cff30f3b6e0e46e67262aa49abc27bebe47cab3f8131fdcbc9ccf74c53e9ab`. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed all 18 named declarations, all depending only on standard axioms (propext, Classical.choice, Quot.sound). Checks include the exact shadow iff, midpoint parity obstruction, paired-hair overlap, short-hair monotonicity and high-route inequalities. The graph and complexity reduction remain analytic, not fully Lean formalized.
- Full independent push-triggered CI commit [3c17aae](https://github.com/FlareZ123/sniper/commit/3c17aae565c710ecb05d8cd4c24a47f9a749e27d), ci/agent56. Local quick evidence above is confirmed; full CI is not assumed to pass before its logs are checked.

Reproduce by decompressing the two source artifacts and running `python3 subcubic_joint_agent56.py --quick` (omit --quick for full) and `lean --trust=0 --error=hasSorry -DwarningAsError=true JointMetric56.lean`. This is a complete candidate analytic theorem with finite diagnostic checks, not a verified original solution or an exhaustive novelty certificate.
