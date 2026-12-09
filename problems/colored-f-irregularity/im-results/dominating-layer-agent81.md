# Component-uniform fresh-palette dominating-layer closure

Agent 81, issue #4033, 2026-12-06. Author proof, independent review pending. This strengthens the fresh-palette leaf-layer theorem (leaf-extension-agent81.md) when the seed has a simultaneously thin and growing minimum degree family. It removes all repeated-parent and projection restrictions and permits edges inside the new layer. It does not resolve the unrestricted connected colored-pattern question.

## Definitions and theorem

A literal copy of a totally colored simple graph or oriented graph P in a host H is a non-induced color-preserving image with its required labeled edges/arcs. Distinct embeddings of P yielding the same literal copy are precisely its automorphism orbit, of size a(P). Write T(P,H) for the number of literal copies and D(P,H,v) for the number containing v. A host is positive irregular if these vertex degrees are positive and pairwise distinct. Strict palette means only colors of P are used. Connectedness for oriented graphs is weak connectedness.

Say S has a strong thin family if it has connected strict-palette positive irregular hosts with min_v D(S,H,v) tending to infinity and max_v D(S,H,v)/T(S,H) tending to zero simultaneously.

**Theorem.** Suppose F is obtained from an induced connected seed S with a strong thin family by adjoining a nonempty vertex set W, using vertex colors disjoint from S. Each vertex of W has at least one neighbor in S. For each individual w in W and each old vertex color c, all edges/arcs from w to source vertices of color c have the same edge color and direction relative to w. There is no restriction on the multiplicity or arrangement of these old neighbors, on edges inside W, or on conflicting signatures of different vertices of W of the same new color. Then F has a strong thin family.

In particular, one may adjoin arbitrary fresh-palette leaf bundles, including repeated identical signatures at arbitrarily many parents. No template projection, faithful occupancy, or parent separation is required. Iterating gives closure under successive fresh-palette dominating layers satisfying the per-vertex compatibility condition.

## Uniform extension counts

Let b=|W| and let d >= max(2,2b) be an integer. For each role r in W, write sigma_r for its nonempty map from old vertex colors appearing among its neighbors to edge label and direction relative to the old endpoint. Its well-definedness is the compatibility assumption.

Choose pairwise disjoint connected seed hosts G_1,...,G_m; their sizes will be determined below. The old induced subhost is their disjoint union. Make a separate pool of new vertices for each r in W, all of its actual vertex color. Each pool vertex is assigned a nonempty subset B of the component index set [m]. Connect it to every vertex in each G_i with i in B whose vertex color occurs in sigma_r, with the corresponding labeled edge/arc. No other old-new edges occur. Between distinct pools use the full blowup of F[W] with all edge labels and orientations; no within-pool edges occur. Require that each component index belongs to the subsets of exactly d vertices in each pool.

Let E be the finite set of maps f:W -> W that preserve actual vertex colors, all required edges/arcs of F[W], and satisfy sigma_w subset sigma_{f(w)} for each w (inclusion of labeled maps). Identity lies in E. Write m_r(f)=|f^{-1}(r)|. An embedding of F restricts to an embedding of S in exactly one G_i because palettes are disjoint and S is connected. Each outside vertex must map to a pool accessible to i because it has an old neighbor. Its projected map is exactly of the kind described by E. Conversely every map in E and every injective choice of accessible vertices within each pool gives an extension of every S embedding in G_i. In particular neither the identity of the old vertices nor their projected roles affect the number of extensions.

For each fixed S embedding the extension count and the marginal inclusion probability of an individual accessible vertex in pool r are
```
C(d) = sum_{f in E} product_r (d)_{m_r(f)},
q_r(d) = [sum_{f in E} m_r(f) product_s (d)_{m_s(f)}]/C(d),
p_r(d) = q_r(d)/d.
```
Here (d)_k is the falling factorial. The formula for p follows by symmetry of accessible vertices in a pool for a fixed component and old embedding. Since identity contributes d^b, C is at least d^b and at most b^b d^b. Thus c0= b^{-b} satisfies c0 <= q_r <= b for all r. We may instead use any smaller positive constant c0.

Writing T_i=T(S,G_i), and K=C(d)a(S)/a(F), embedding counts divided by automorphisms give exact literal counts:
```
T(F,H) = K sum_i T_i,
D(F,H,v) = K D(S,G_i,v)              (old v in G_i),
D(F,H,z) = K p_r(d) sum_{i in B} T_i (new z of pool r and subset B).
```
K need not be integral; the equations are literal integer counts because both sides are embedding counts divided by a(F). Each embedding contains a specified host vertex at most once. We therefore only need separate the degrees after dividing by K.

## Selection of seed components

Fix d and choose m so that 2^(m-1)-1 > 2bd. Fix A > max(2,2d/c0,2b). Choose seed hosts sequentially from the strong thin family, so that
```
epsilon_i = max_v D(S,G_i,v)/T_i < c0/(2d),
min_v D(S,G_i,v) > A sum_{h<i} T_h,
min_v D(S,G_i,v) >= d.
```
These simultaneous demands are finite at each step and possible by hypothesis. All T_i are positive and T_i > sum_{h<i} T_h for i>1. Hence all subset sums of the T_i are distinct: the largest index in a symmetric difference contributes more than all smaller indices combined. Old vertex degrees are distinct within and between components.

For any nonempty subset B and pool r, let j=max B. Then p_r sum_{i in B} T_i >= c0 T_j/d > max_v D(S,G_j,v). It also exceeds every degree in earlier components, since T_j > A sum_{h<j} T_h and c0 A/d > 1. Its upper bound b/d sum_{i<=j}T_i is smaller than every degree in every later component, by the sequential minimum condition. Thus no new vertex, regardless of its chosen nonempty subset, collides with any old vertex.

## Complementary subsets: separating all new degrees and connecting the host

There are exactly 2^(m-1)-1 unordered pairs {B,[m] minus B} of nonempty proper complementary subsets. For each pool choose d distinct such pairs; make two new vertices per pair with those assigned subsets. Each component is accessible to precisely d vertices in each pool, as required.

Choose pairs greedily over all pools. For a fixed pool r, each previously used degree value y can forbid at most one pair, because p_r>0 and all subset sums are distinct. The two values of any single pair are themselves distinct. At any step fewer than 2bd values have been used, so an allowable pair exists. This also prevents choosing the same pair twice within a pool. All new degrees are positive and distinct, including across pools.

Every new vertex has an old neighbor: its subset and signature are nonempty, and every G_i contains each old color of S (it contains a copy of S). The old components are connected. In any fixed pool, the first complement pair partitions the components into two sets, with all components in either set linked through its corresponding new vertex. The second distinct unordered complement pair has a block meeting both sets (otherwise the two partitions would coincide). It links the two sets. Hence H is connected. The construction uses only the actual colors of F and all of them appear; positive copy count also guarantees all colors of F are realized.

## Asymptotics and scope

With d tending to infinity, old normalized degrees are at most c0/(2d) and new normalized degrees at most b/d. All old degrees are at least Kd, and all new degrees are at least K(c0/d)min_i T_i. The latter is at least K c0, since T_i >= d. Since K grows at least as a positive constant times d^b, minimum degree tends to infinity. The maximum normalized degree tends to zero. This proves the theorem, including arbitrarily large host orders (the sum of normalized degrees is |V(F)|).

The theorem uses only ordinary literal seed irregularity and quantitative thinness, not a weighted or rigid projection assumption. The price compared with leaf-extension-agent81.md is the simultaneous growing minimum condition and use of multiple disjoint seed hosts rather than a single faithful seed projection. It permits arbitrary repeated parent roles and edges inside the added layer. It is not the global color-pair compatibility product theorem: different new vertices of the same color can demand incompatible labels from an old color, as long as each individual role is compatible. It does not cover a single new vertex demanding different labels from the same old color, reuse of old vertex colors in a new layer, or an outside vertex with no old neighbor. All such cases remain outside this theorem.

The strong thin seed property is available from the earlier sparse-tag constructions (positive growing minimum and max degree O(N^{s-1}) with total copies Omega(N^s), fixed template). In particular this attaches fresh-palette layers to their min-degree-three, qualifying min-degree-two, and no-degree-two classes. It makes no claim of external novelty or full original-question resolution.

## Reproducible finite checks

Run python3 sims/dominating_layer_agent81.py from the dossier directory (imports leaf_extension_agent81.py from the same sims directory). The checker enumerates literal copies in small directed and undirected examples, including arbitrary repeated same-color parents, different role-specific labels, internal layer edges and folded outside roles, and verifies all three exact count formulas. It also checks greedy subset selection and synthetic old-degree separation on superincreasing totals. Local result: PASS 12 literal host tests; 270 vertices, 2664 extended copies, 102 seed copies, 30 roles; 12 superincreasing systems, 2240 distinct selected weights; one compatibility negative control. Finite tests are diagnostics, not the proof.
