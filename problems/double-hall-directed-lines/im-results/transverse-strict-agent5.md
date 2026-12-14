# Strict transverse line separation: exact undirected theorem, directed counterexample

Agent 5, 2026-12-14. Companion to [P5.4](complete-directed-cuts-agent5.md), not a separate original-problem count. The original paper is [Barát et al., §5](https://arxiv.org/html/2310.02909v2#S5). Unlike merely intersecting a convex hull, a **strictly transverse** line has at least one of the selected points in each open side.

## Theorem (undirected positive with boundary incidences)

Let V be n distinct points and C a family of distinct geometric lines. Orient the lines arbitrarily for the proof, and write R_c and B_c for their open sides on V (a point on the line belongs to neither). Suppose for each T⊆V there are at least |T|−1 colors having both R_c∩T and B_c∩T nonempty. Then there exists an undirected Hamilton path whose edges strictly cross pairwise distinct lines.

More generally, this holds for any finite two-sided color system with disjoint R_c,B_c, if for any distinct colors c,d their omitted sets Z_c=V\(R_c∪B_c) and Z_d intersect in at most one vertex. The geometric hypothesis implies this because two distinct lines meet in at most one point. No restriction on the number of colors beyond the displayed condition. The conclusion need not use the prescribed directions.

Proof. The n=1 case is immediate. The integral flow construction in the frozen complete-cut proof does not need R_c∪B_c=V for its initial partial-bijection step. For arbitrary X,Y⊆V put T=X∩Y. At least |T|−1≥|X|+|Y|−n−1 colors have R_c hit X and B_c hit Y. Consequently each cut has capacity at least n−1, and an integral flow of n−1 provides n−1 distinct legal directed arcs with indegree and outdegree at most one. These decompose into exactly one simple path and some vertex-disjoint cycles (length ≥2, since the two sides are disjoint). Forget directions, retaining colors.

If the path is nontrivial, its endpoints s,t are distinct. A cycle has at least two distinct colors, and by the omitted-intersection condition s,t cannot both be missing from every color of that cycle. Choose an endpoint p and a cycle edge xy of color c with p∈R_c∪B_c. Because xy strictly crosses c, p lies opposite at least one endpoint, say y. Remove xy; walk along the opened cycle from y to x, after adding py of color c. Reverse the original path as needed. This absorbs the cycle and preserves every vertex and every color exactly. Iterate.

If the initial path is singleton p and there is a cycle, first try the same attachment using any cycle color present at p. If none exists, choose any vertex q on a cycle. The condition on {p,q} gives a separator d of this pair. It is not among the used colors (all used colors omit p). Delete either cycle edge incident with q, and instead join p to q with d. The resulting path is nontrivial and all colors remain distinct; one original color was replaced. Then absorb all remaining cycles by the previous argument. QED.

The nontrivial path step preserves the exact initial color set, so any prescribed-color partial bijection with at least one nontrivial path and any number of cycles can be converted to a path forest with the same colors and vertex partition into paths, by absorbing into that path. The only possible change of color set in the theorem is the singleton initialization.

## Directed strict transverse variant is false, minimally at four points

Use A=(0,1), B=(2,0), C=(2,1), D=(3,0). Orient the four distinct lines so the positive affine side is the prescribed source, and the negative side the target:

| Color | Affine functional | A | B | C | D |
|---|---|---:|---:|---:|---:|
| 1 | 2−x | 2 | 0 | 0 | −1 |
| 2 | x+3y−3 | 0 | −1 | 2 | 0 |
| 3 | 2x+2y−5 | −3 | −1 | 1 | 1 |
| 4 | 2y−1 | 1 | −1 | 1 | −1 |

Each pair has a strict separator: AB:4, AC:3, AD:1/3/4, BC:2/3/4, BD:3, CD:4. Each triple has three mixed colors: ABC:2/3/4, ABD:1/3/4, ACD:1/3/4, BCD:2/3/4. The full set has four. Thus even the strictly transverse hypothesis holds (including the original n-line cardinality).

C has no incoming arc and B has no outgoing arc, so any directed Hamilton path starts at C and ends at B. The two possible orders are C,A,D,B and C,D,A,B. In the first, CA and DB both require color 3. In the second, CD and AB both require color 4. Neither is rainbow. By contrast C,B,A,D with colors 2,4,1 is a strict undirected rainbow path.

Minimality (even arbitrary disjoint two-sided colors, not necessarily geometric): for n≤2 the pair condition suffices. For n=3 the same integral flow produces either a directed path already, or a singleton p and a 2-cycle q,r. If p is present on a used cycle color, attach p before or after its edge according to the side of p; keep the other edge, giving the desired directed path. If p is absent from both used colors, the pair {p,q} has an unused separator; attach before or after q according to its direction, keeping the appropriate one of the two cycle arcs. Hence n=4 is minimal. The simpler two-point boundary example in the frozen manuscript concerns the weaker original hull-intersection premise, not this stronger transverse premise.

## Formal verification

[TransverseCuts5.lean.gz](../sims/TransverseCuts5.lean.gz), compressed Git blob 3a030017e4a5d3a748eff83219594306934664ca; decompressed source blob 8286e7475b247b500fe707979ea3fc031ea4565e. Run `gzip -dc sims/TransverseCuts5.lean.gz >/tmp/TransverseCuts5.lean && lean -DwarningAsError=true /tmp/TransverseCuts5.lean` using 4.36.0-rc2, Std only. Eleven named axiom reports, all standard-only: reversal and trace reversal, endpoint existence under the missing-intersection hypothesis, exact color/vertex-preserving absorption, iteration preserving Nodup, and five actual signed-coordinate witness facts (distinct points, missing-intersection, all 16 subsets, all vertex/color orderings, explicit undirected witness). The flow, initial singleton repair, finite component decomposition, and geometric distinct-line implication are given analytically above, not claimed kernel checked. The frozen original P5.4 proof pin remains unchanged.
