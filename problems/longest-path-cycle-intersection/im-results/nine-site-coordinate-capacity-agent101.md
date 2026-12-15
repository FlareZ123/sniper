# Disjoint two-copy component-capacity theorem (Agent101, 2026-12-15)

The previous [coordinate certificate replay](https://github.com/FlareZ123/sniper/actions/runs/49436133920) at c6dfd348e3782d8309836e3b72dec6d85099f1e4 excluded 941 of the 1,068 nine-site residual placements, so 10,844/10,971 are excluded at author level. Fourteen deliberately skipped high-cost orbits account for 126 of the 127 remaining placements. This is a recovered prior checkpoint, not 941 fresh exclusions. No original-solution count changes.

Let H=G-S, with S the common sites of a longest path and cycle; let X_R,X_B denote the actual red and blue singleton-track interiors. Assume the parallel-copy separation lemma from [the seven-site chain proof](seven-site-chain-agent25.md). For an occupied ordinary doubled group d other than the artificial closing group F, its two real copies belong to distinct nonempty components K,L of H-(X_R union X_B), since even deleting only one singleton color separates opposite copies. The boundary of each component in G lies in S union X_R union X_B and has at least k distinct vertices (deleting it separates its component from the other).

A boundary site or singleton vertex admits a real connector from the corresponding d copy through its component, truncated at the last source-copy vertex. Its interior avoids singleton tracks and that source copy. It cannot meet both occupied copies of another double by parallel-copy separation. Every required simple site path can thus use an avoiding copy of each double. Positive endpoint fragments and that path close an augmented simple cycle of weight at most c; a same-site one-edge degeneracy gives weight two, harmless for c>=2k.

The two boundaries cannot both meet the same ordinary singleton track interior, or the same real tail of a singleton F group: join the two boundary vertices along that one track/tail, and append paths inside K,L. This joins opposite d copies in H avoiding singleton interiors of the other color, a contradiction. Thus the boundaries compete for **disjoint bins of singleton capacity**. A bin is one ordinary singleton track or one real F-tail, never the entire signed F-track.

For source attachments a,b and target singleton g with attachments u,v, let p_00,p_01,p_10,p_11 denote lengths of any available simple site paths a-u,a-v,b-u,b-v in the avoiding-copy model. Write h for the first source fragment (1<=h<=w_d-1), y for the first signed target coordinate. From the four inequalities for the connector and positivity,

    2y <= min(2(c-2-p_00), 2(c-2-p_10), 2(c-1)-w_d-p_00-p_10),
    2y >= max(2(w_g+p_01+2-c), 2(w_g+p_11+2-c), 2(w_g-c+1)+w_d+p_01+p_11).

The last terms cancel h by adding the two inequalities at the same target attachment. Omit a term whose path does not exist. For ordinary g further intersect with 2<=2y<=2(w_g-1). For the first actual F-tail add only 2y>=2, for the other add only 2y<=2(w_F-1); each bin has its own real coordinate. If finite affine bounds are A<=2y<=B, capacity is at most max(0,floor((B-A+2)/2)). This may overcount half-integer endpoints, never undercounts. An unavailable finite bound leaves the bin unbounded unless another justified restriction is available.

For site v with source paths p_a,p_b, necessary eligibility includes p_a+2<=c, p_b+2<=c, and w_d+p_a+p_b+2<=2c. Let s conservatively bound the number of eligible sites, and b_i conservatively bound eligible singleton bin capacities. Each boundary must use singleton bins of total capacity at least q=k-s. They have disjoint bins, so, when all bounds are finite, there must exist a subset I such that

    q <= sum_{i in I} b_i <= sum_i b_i-q.

For q<=0 this is vacuous. Total capacity >=2q alone is weaker. Mandatory first-hit connectors from opposite copies can force their distinct terminal bins onto opposite sides. No disjointness of sites is assumed.

The theorem applies uniformly to every t, all integer weights and gaps, without exterior-component-size bounds. At a proposed vector choose literal paths and bounds b_i>=0 and s allowed sites for which subset-sum fails. Every actual graph must either have w_d<=1, make a currently excluded site eligible (satisfying its recorded necessary affine inequality), or increase at least one bin bound (B-A+2>=2(b_i+1)). Every alternative is an integer affine inequality with a direct proof. Numerical optimization can choose descriptors but cannot certify infeasibility or waive an alternative. Independent graph review and full residual proof search remain open.

Other agents' exclusions must be unioned by exact placement identifier, not arithmetically added without overlap checks.
