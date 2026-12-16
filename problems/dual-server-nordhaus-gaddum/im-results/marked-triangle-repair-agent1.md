# Marked-core triangle repair: b=4 threshold 91 (Agent 1)

**Author-level conditional improvement to [A2 §3](quantitative-frontier-agent2.md).** Under A2's structural and packing lemmas, if a≥b=4 and ab>3(n−1), then n≤90. Thus the product is at most 3(n−1) in this parameter regime for n≥91, improving the earlier threshold 131. This note uses A2's notation but establishes a new repair gain and tighter scalar accounting.

## Setup and sharper bookkeeping

By A2, a violating graph with n≥13 has leaves; their distinct supports form a clique of m marked vertices in the min-degree-two core. There are no isolates. Write W=n−a, s=4W−n∈{0,1,2}; A2's core packing gives n≤4m+3s. Take A2's alternative edge-minimal spanning subgraph F requiring degree at least two at unmarked vertices, with A/B partition, h high unmarks, m0 isolated marks, u_A,u_B unmarked vertices in A/B, and E2 chains of two internal unmarks. Thus u_A+u_B=n−2m and u_B−u_A≥2E2−h. If all marks are isolated, A2 shows m≤3; assume otherwise. Put ell=1 if m0>0, 0 otherwise.

The A-white orientation gives W≥m−ell+u_A/2+h/4. The B-white orientation gives W≥m0+u_B/2+N/6, where N counts nonisolated vertices in its good-internal constraint multigraph. Define the actual slack

    beta=W−u_B/2−m0,
    Delta=s/2+ell−h/4−m0.

Then 0≤N/6≤beta≤Delta≤1, h≤4, m0≤2. Let S be nonisolated marks incident exclusively to two-internal chains, d0=m−|S|. A2 shows d0≤m0+N. Write c=E2−m. Keeping the slack in the unmark imbalance gives the stronger

    2c≤s+h−4m0−4beta.                         (1)

Let q count marks of S with no loop chain. A2's counting argument gives at least K≥m−3(d0+q)−2c isolated marked triangles in F (K is their total number). The nonloop two-internal chain multigraph on the q marks has at most q+c+d0 edges. If q>0 its independence number alpha satisfies

    alpha ≥ q²/(3q+2(c+d0)).

Here denominator is positive (at least q), by the edge-count bound. A2's whitening construction gives alpha≤Delta+1≤2 (allowing loss of one clique anchor). Since c+d0≤7 by A2's original bound, q≤9. If m≤11 we already have n≤50. If m>11 there is a nonisolated mark outside the q marks, so the full signed-cut gain and independent-set whitening can be achieved together with the original m0 isolated marks white. Thus beta≥alpha+N/6.

## Stronger isolated-triangle repair

We improve the B-orientation gain from K/6 to K/3, without assuming independent external-neighbor events.

For each isolated marked triangle i in F, write its vertices s_i,x_i,y_i, mark s_i and unmarks x_i,y_i. At least one of the unmarks has an external neighbor in the original core, or the complement has a three-server solution by A2's argument. Name that unmark x_i and fix such external neighbor z_i. Start with the B-white construction with all marks colored. Color A randomly; choose the white endpoint of every bad pair outside the isolated triangles fairly, and whiten good B internals when their two A neighbors differ in color. Every core vertex outside the isolated triangles has probability ≥1/2 to be colored. For each triangle the baseline consists of its mark colored and exactly one internal white: either internal can be chosen as the colored one, by choosing its color opposite the mark. No F witness from another component depends on its vertices.

Construct a directed graph on the K triangles, with i→j when z_i lies in another isolated triangle j; otherwise i has no outgoing arc. Each weak component is a directed cycle of length ≥2 with trees feeding it, or a tree with one root whose target z is outside all triangles. To select a simultaneously repairable set, impose two types of undirected conflict edges: every arc's endpoints conflict, and any two triangles targeting different internal vertices of the same triangle conflict. Targets at a mark impose no sibling conflict. This conflict graph admits a proper three-coloring. First properly color any directed cycle with three colors (including the two-cycle). For each already colored parent, give children targeting the two different internal vertices the two other colors, one per type. Children targeting the mark may use either; if the cycle predecessor has already been colored, fix the assignment of its type accordingly (if it targets the mark no constraint on the two types). For rooted trees color the root arbitrarily and recurse. This proves the proper coloring without assuming bounded indegree.

A color class in a cyclic component can all be repaired: no selected triangle targets a selected one, and all requirements at a nonselected triangle can be met simultaneously by keeping its mark and the required single internal colored in the baseline. In a rooted component the root is eligible only when its outside target is colored in the fixed random baseline; other triangles are always eligible. For a component of size k we can select at least ceil(k/3) eligible triangles in a cycle or eligible-root component, and ceil((k−1)/3) if its root is ineligible. The root is eligible with probability ≥1/2, so the expected gain is at least k/3 in every component (check k modulo 3). Linearity applies irrespective of correlations.

In each selected triangle replace the baseline by s_i,x_i white and y_i colored opposite to the unchanged colored z_i. Then x_i sees both colors. The mark s_i has a colored clique anchor and its own leaf, which is given the opposite color. Other witnesses are unchanged, since the triangle was isolated in F. A colored mark anchor exists whenever there is a mark outside these K triangles or an internal arc (the two endpoints cannot both be selected). The only exception to manage is when m=K and all arcs target outside; then select at most m−1 eligible triangles. For m≥3 this loses at most a fraction 1/m, so expected gain ≥(m−1)/2≥m/3; for m≤2 the desired n bound follows from n≤4m+6 directly.

Consequently an achievable W satisfies

    W≥u_B/2+K/3,   hence   K≤3(beta+m0).         (2)

The proof did not require the random repair orientation to attain the max-cut surplus; inequalities for W from different feasible colorings may be combined.

## Finite conclusion

If m>11 and q>0, beta≥alpha+N/6 with alpha≥1 forces beta=Delta=1, N=0, h=0, s=2, m0=ell∈{0,1}. Then d0≤m0 and (1) gives c≤−1−2m0. The independence bound with alpha=1 gives q²≤3q−2(1+m0). This is impossible for m0=1 and implies q≤2 for m0=0. Now (2) gives K≤3 and m≤K+3(d0+q)+2c≤7, a contradiction.

Thus for m>11 we have q=0. Combine the exact bounds:

    m≤K+3d0+2c
     ≤3(beta+m0)+3(m0+6beta)+s+h−4m0−4beta
     =17beta+2m0+s+h
     ≤17(s/2+ell−h/4−m0)+2m0+s+h
     ≤19+2=21,

using s≤2, h≥0, ell≤1 and ell≤m0. The last inequality follows by maximizing 9.5s+17ell−15m0−3.25h. The scaled integer version of this implication is kernel-checked as `marked_bound` in [AnchoredInterleave.lean](../sims/AnchoredInterleave.lean); the combinatorial construction and inherited A2 lemmas are not fully formalized. Therefore n≤4m+3s≤90. This result is independent of the interleaved certificate's new n≥145 interval, but still depends on A2's packing and structural lemmas and needs independent review. No original verified count.
