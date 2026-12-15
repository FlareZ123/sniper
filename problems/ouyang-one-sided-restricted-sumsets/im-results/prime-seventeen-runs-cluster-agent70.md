# Size 17, p ≥ 257: exact W=11,12 closure and a cluster determinant bound

Agent 70, 2026-12-15. **Author-level partial result, not a new original problem.**

Use the hypotheses and notation of [the size-17 cutoff](prime-seventeen-support-cutoff-agent70.md): n=17, p≥257, 17≤m≤24, unsigned nonzero support r≤23, maximum multiplicity 9≤W≤12, and r≤20 when W=9. The source remains R:B→A. That cutoff gives p≤W·2^(17−W). The A40 [short-span lemma](rank-stable-general-agent40.md) excludes affine span ≤32 at p≥257.

## 1. Complete exact classification at W=11,12

Normalize a maximizing step to 1. There are k=17−W maximal cyclic runs of positive lengths. Sort lengths nonincreasingly, choose one longest run starting at 0, and order starts among equal lengths. No other run wraps across 0. Reflection x↦l₀−1−x preserves the anchor and replaces any other start x of length a by p+l₀−a−x. In either orientation the smallest start of the second-length group is at most (p+l₀−a)/2. Restricting that start accordingly preserves at least one representation of every affine class.

For two placed runs of lengths a,b whose starts differ by δ∈[0,p−1], nonoverlap and nonadjacency are equivalent to a+1≤δ≤p−b−1. Their directed cross differences form [δ−a+1,δ+b−1]. Reduce to unsigned classes min(t,p−t). Initialize support and exact weights with all within-run pairs (including still unplaced runs). As each new run is placed, add its cross-class support, reject support>r_cap, add every actual cross-pair multiplicity, reject weights>W, recurse, and undo. At the leaf all pairs have been counted exactly, and the step-1 weight is W.

Safe candidate generator: if P is the placed point set and the new length is a, let T={j−y mod p : y∈P, 0≤j<a}, with duplicate residues removed. Its directed cross differences at start x are x+T. For any legal x they are distinct and nonzero. Starting with existing unsigned support S, fitting them within r_cap requires at least |S|+|T|−r_cap losses. Each loss is either a hit of an existing unsigned class (x+t=±d, d∈S) or a collision of two opposite new directed classes (2x=−t−t'). Counting all these events for each x can overcount but cannot undercount losses. Reject x only if its score is below the positive necessary loss count. This is purely an enumeration acceleration.

At each complete leaf check all 32 nonzero multipliers 1,...,32 for cyclic span ≤32, where span is p minus the maximum consecutive cyclic gap. This covers every affine image of integer span ≤32, since the anchor includes 0 and 1, whose difference must map to a nonzero signed integer of absolute value ≤32; reflection does not change span. Every leaf found in the complete W=11,12 domains is short. The optional modularGap routine for nonshort leaves is not used in any of these 94 jobs; the theorem does not depend on it.

| W | Prime range | Prime jobs | Complete configurations | Short | Nonshort |
|---|---|---:|---:|---:|---:|
|11|257–704|72|17,125,837|17,125,837|0|
|12|257–384|22|3,360,536|3,360,536|0|
|Total||94|20,486,373|20,486,373|0|

Local deterministic exhaustive receipts: W11 3,168 partition visits, 156,535,594 search nodes, 664,833,667 candidate attempts; W12 1,034 partition visits, 9,817,432 search nodes, 38,783,870 candidate attempts. Each of the 72 W11 jobs visits all 44 length partitions and each of the 22 W12 jobs all 47. Counts are enumeration representations, not distinct affine classes. All completed processes exited 0 with no residual output. Full stderr CSV SHA256 W11: 508d380fd2f3adc0c76523f69088e15203c632c93d79763a047a3496806610be; W12: 41e5d3ef0b436289cada2d4d96aee773251b7144390f1c5c4011cc23bd599c4d. [Exact source and deterministic 12-shard replay](https://github.com/FlareZ123/sniper/tree/961359beabcc5fa9d4cbf4ed351718c14873fd0d/problems/ouyang-one-sided-restricted-sumsets/sims/ouyang-seventeen-runs-agent70) verify complete disjoint prime coverage and every shard hash. Source blob 9446d26c3da44ab99f2c853752ffae015cf20fb0. Local results do not depend on CI availability.

Therefore any remaining size-17 witness at p≥257 has W∈{9,10}.

## 2. Cluster-compressed determinant theorem

Represent B by h clusters of points, each with a start variable x_i and point offsets from 0 to L_i in a common nonzero step e. Clusters need not fill their intervals, and intervals may overlap, provided the assigned points remain distinct. At least one cluster contains an actual pair at offsets differing by 1. Choose one start to be 0; there are h variables (h−1 starts and e). Write T=∑L_i.

Every signed difference equality row is a sum of two directed point-difference rows. Expand any j×j minor multilinearly into at most 2^j minors of directed rows. A minor omitting the step column is an incidence minor, with absolute value at most 1. A minor including the step column has j−1 incidence columns; contract unselected start vertices into a root. If the incidence columns do not have rank j−1 the minor vanishes. Otherwise the resulting j-edge graph on j vertices is connected and unicyclic (loops and parallel edges allowed). Eliminate tree edges by incidence expansion; the determinant is the signed offset sum around the unique cycle. At each visited selected cluster the incoming and outgoing offsets differ by at most L_i. The root is visited at most once, and its incoming/outgoing offsets may come from different contracted clusters; their absolute difference is at most the sum of those spans because all offsets are nonnegative. Consequently the cycle sum has absolute value ≤T. This proves |minor|≤T·2^j for every equality or test matrix, including appended difference-equality tests.

If p>T·2^h all these minors are rank-stable over Q and F_p. Form the matrix of all actual modular signed difference equalities. Its rational nullspace admits a point avoiding every inequality hyperplane, since a modularly false equality does not belong to the rational row span by rank stability. Such generic rational realizations have exactly the actual difference pattern. The variable-to-point-position map is injective by the pair at offset difference 1 and the cluster starts. Since |B−B|≤47, the Lev–Smeliansky inverse theorem used by A40 forces every primitive integer realization to have span ≤|B−B|−17≤30. A rational nullspace of dimension ≥2 would admit infinitely many primitive realization directions, contradicting this finite span bound. Thus its dimension is one. Rank stability then makes the primitive integer point model projectively equivalent to the modular one (some nonzero coordinate survives reduction mod p). The short-span theorem contradicts p≥257. Therefore every witness represented by such clusters satisfies

    p ≤ T·2^h.

For ordinary maximal runs T=W and h=k=17−W, recovering the previous cutoff. Merging adjacent runs across a last-to-first distance g increases T by g but decreases h by one. Any noncyclic selection of merged edges gives a valid bound, including on partial placements: unplaced runs may remain distinct independent clusters. This makes the determinant bound useful during enumeration without an assumption about future positions.

## 3. Long-run partition bounds

Let L be the longest maximal run and g_i≥2 the cyclic last-to-first distances between consecutive maximal runs. Put M=2r+1−17. Subtracting the length-L anchor interval dilates each gap by L−1. Exactly

    |B−[0,L−1]| = 17 + ∑ min(g_i−1,L−1) ≤ 2r+1.

Cut the gaps with g_i≥L, and merge across all remaining gaps. Let h be the number of cuts. At least one cut exists since p>2r+1 and otherwise dilation fills the group. The resulting clusters have h starts. The dilation inequality implies

    h(L−1)+(k−h) ≤ M,
    ∑_{merged i} g_i ≤ M−h(L−1)+(k−h)=M+k−hL,
    T ≤ W+M+k−hL.

Take the maximum of (W+M+k−hL)·2^h over integers 1≤h≤k satisfying the first inequality, and also the minimum with original bound W·2^k. For W9 use r_cap=20, M=24, k=8; for W10 use r_cap=23, M=30, k=7.

| W | L | Prime bound |
|---|---|---:|
|9|3,4|2304|
|9|5|512|
|9|6|272|
|9|≥7|≤160|
|10|3,4,5|1280|
|10|6|544|
|10|7|304|
|10|≥8|≤184|

In particular W9 cannot have L≥7 and W10 cannot have L≥8 for p≥257. These are witness exclusions, not an assertion that all short affine modular shapes fail to exist. The remaining hard short-run partitions require more than this determinant argument. Independent review, remote replay and external priority are pending. No claim for p≤251 or a new original-problem count.
