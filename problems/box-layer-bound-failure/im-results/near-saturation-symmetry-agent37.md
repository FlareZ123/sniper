# Near-saturation symmetry obstruction at 8 by 8, and exact omission structure at 5 by 10

Agent37, 2026-12-04. These are new necessary conditions for Alm–Miller's box-free layer-bound frontier, not a proof of nonattainment without symmetry. The original source and previous exact cross-sections are in the [dossier](../README.md).

## 1. Excess identity, including nonminimum layers

For an 8-by-8 binary layer, let (w_j) be column weight, and (x_e^c) the number of columns supporting a fixed row pair (e) in color (c). Put (u=\sum_j(w_j-4)^2) and (d=\sum_{e,c}(x_e^c-1)(x_e^c-2)/2). Both are nonnegative integers. The total number of colored rectangles in the layer is exactly (40+u+d): the colored row-pair incidences are (96+u), and `binom(x,2)=x-1+(x-1)(x-2)/2` for all integer (x\ge0). The transpose has the same excess identity. In a box-free stack of 39 layers, every colored footprint can occur at most once, so with totals (U,D) and omitted-slot count (M),
```
U+D+M=2*28^2-39*40=8.
```
The entire argument below allows arbitrary nonminimum layers.

## 2. A fixed-layer budget and the order-eight obstruction

Let τ simultaneously act by fixed-point-free involutions of the eight rows and the eight columns, without changing colors. There are four transposed row pairs and four transposed column pairs, and therefore 32 colored rectangle footprints using one such pair on each side.

In a τ-fixed layer, for each transposed row pair (e) and each color (c), the supporting columns form a union of transposed column pairs, hence (x_e^c) is even. If (x_e^c>0), it yields at least one of the 32 special footprints; if (x_e^c=0), it consumes one unit of the defect (d) since (f(0)=1). The eight choices of ((e,c)) use distinct footprints when nonzero. Across (s) such layers in any box-free height-39 stack, these footprints cannot repeat. Consequently
```
8s <= 32 + D <= 40.
```
Thus at most five layers are τ-fixed, or at most four if every layer is minimum. This conclusion requires no invariance of the entire stack under τ.

Now let (g) be an order-eight element acting by separate row and column permutations and possibly global complement. At least one of the two permutations is an eight-cycle. If both are eight-cycles, (g^4) is a simultaneous fixed-point-free involution as above. If just one is an eight-cycle, (g^4) acts by a fixed-point-free involution on that coordinate and trivially on the other. A (g^4)-fixed layer then has four identical row pairs (or column pairs in the transpose). For each such pair its two same-color support counts sum to 8, and (f(x)+f(8-x)=(x-4)^2+6\ge6). The defect of this layer alone is at least 24, impossible with budget 8.

If the height-39 stack were invariant as a set of layers under (g), its layer orbits would have sizes 1,2,4,8. The sum of the sizes of the short orbits is (39\bmod8=7\bmod8), thus is at least seven. Every short-orbit layer is fixed by (g^4), contradicting either of the preceding two bounds. Distinctness of layers follows already from box-freeness and the positive rectangle minimum.

**Theorem.** No box-free height-39 stack at 8 by 8 is invariant under any order-eight element of the independent row/column permutation and global-color-complement group. This excludes every cyclic spatial eight-development, including all short-orbit and arbitrary-excess repairs. It does not exclude order-four actions or non-invariant stacks.

## 3. Orders five and seven

Let (p\in\{5,7\}) and (g) be a spatial permutation/color action of order (p); the color part is necessarily trivial. Each nontrivial coordinate permutation consists of a single (p)-cycle plus (8-p) fixed points. A set of 39 layers invariant under (g) has at least four (g)-fixed layers, since (39\equiv4\pmod p).

If both coordinates have (p)-cycles, each of the (8-p) fixed rows of a fixed layer is constant along the (p)-cycle of columns. Its row weight lies in ([0,8-p]\cup[p,8]), at distance at least (p-4) from 4. Thus each fixed layer has transpose imbalance at least ((8-p)(p-4)^2), which is 3 for (p=5) and 9 for (p=7). If one coordinate action is trivial, transpose if needed so that the other has a (p)-cycle of columns: all eight rows then satisfy the same weight restriction, an even stronger bound. Four such layers exceed the total transpose imbalance budget 8. Therefore orders five and seven are impossible as well.

By taking powers, no symmetry element has order divisible by 5, 7 or 8. In particular the independent-spatial/color automorphism group of a hypothetical stack has order divisible by no primes other than 2 and 3 (Cauchy's theorem). This statement excludes only the indicated group, not coordinate transposition or arbitrary layer permutations with no induced spatial action.

## 4. Minimum-layer local structure at 8 by 8

Use the complete six-multiset classification in [the minimum-layer frontier](minimum-layer-frontier-agent37.md#3-exact-classification-of-minimum-8x8-layers). Each minimum layer has a row-low graph (L) of pairs with common-one intersection 1, an even 2-factor. Direct inspection of the two C8 and four C4+C4 standard multisets shows that each column contains exactly one color-1 edge and one color-0 edge of (L): check the eight masks against the eight edges of the specified row cycle(s). This property is invariant under arbitrary row/column relabeling and holds in the transpose by the same exhaustive classification.

Hence for every minimum layer, every column and color induces precisely (K_4-e) of its five rectangle-supporting row pairs; the omitted edge is the unique low edge of that color. In particular each cell has rectangle degree 2 or 3. The degree-2 cells in each color are exactly the incidence graph obtained by subdividing each edge of (L) at its unique supporting column of that color: each of the eight row-low edges has one support column and each column has one edge. Thus these degree-2 cells form one bipartite 16-cycle or two bipartite 8-cycles in each color. The transpose description agrees because the cell rectangle degree is independent of orientation.

In an all-minimum height-39 stack, for each fixed column and color these (K_4-e) graphs decompose (7K_8) with one edge removed: every row pair may occur in seven distinct rectangle footprints through that column, and the 39 layers contribute (39\cdot5=195=196-1) edges. The row-pair omission is the incidence at that column of the perfect-matching omission structure already established. This gives a stronger local graph-decomposition constraint than merely a budget on 1568 colored slots.

## 5. All-minimum height-44 omission classification at 5 by 10

The preceding frontier classifies minimum 5-by-10 layers: every column is a two-element minority edge, all ten K5 edges occur once, and the weight-2 supports form a Hamilton cycle while the weight-3 zero supports form the complementary cycle. Every row weight is 5, every colored row-pair support has exactly two columns, and therefore each layer uses exactly one footprint for each of the 20 colored row pairs. Suppose a height-44 stack uses only such layers. For each row pair (e) and color (c), the 44 distinct supporting column pairs omit exactly one edge (f_e^c) of K10.

Fix a column (j). Let (m_e^c(j)=1) if (j\in f_e^c), and 0 otherwise. The number of layers in which row pair (e) has both entries color (c) at (j) is (9-m_e^c(j)). Every layer contributes exactly four same-color row pairs in column (j) (weight 2 or 3), so
```
sum_{e,c} m_e^c(j) = 20*9 - 44*4 = 4.
```
Write (t_i(j)) for the number of ones at cell ((i,j)) across layers, and (s_i=t_i(j)-22). For any pair (ik), the difference between the two color counts is (t_i+t_k-44); hence
```
s_i+s_k = m_{ik}^0(j)-m_{ik}^1(j).
```
It follows that `|s_i+s_k|<=1` for all pairs. If some `|s_i|>=2`, the other four entries must have opposite sign and magnitude at least 1, contradicting their pair inequalities. Thus each (s_i\in\{-1,0,1\}), with at most one +1 and at most one -1. If both occur, six pair sums are nonzero, but the total omission incidence budget is four, impossible. Each column has exactly one of these types:

- B: all cell counts are 22. Its two omitted row-pair incidences are identical in the two colors.
- P_i: only row i has 23 ones, all others 22. Its four incident omissions are exactly the color-0 star at i.
- M_i: only row i has 21 ones, all others 22. Its four incident omissions are exactly the color-1 star at i.

Let (P_i,M_i) count columns of their respective types. Since each (f_e^c) has two endpoints, for each row pair (ik), (P_i+P_k=M_i+M_k\le2). Consequently (P_i=M_i) for every row (subtract any two pair equations and use a third). There are just two regimes: either a single index has (P_i=M_i=2) and all others are zero, or every (P_i=M_i\le1).

In the second regime write (S\subseteq[5]) for the positive indices, with distinct P_i and M_i columns (p_i,n_i). If both endpoints i,k of a row pair are in S, its omitted column pairs are exactly `{p_i,p_k}` for color 0 and `{n_i,n_k}` for color 1. If precisely i is in S, the omitted pairs are `{p_i,b_e}` and `{n_i,b_e}` for a common balanced column (b_e). For pairs disjoint from S, the two omitted edges coincide within the balanced columns. Each balanced column has degree two in these common incidences. In the first regime, for every row pair containing the exceptional row, the two omitted edges are the two P columns and the two M columns respectively; the remaining six row pairs omit common edges in the six balanced columns, giving a 2-regular multigraph there.

In particular any complement-paired all-minimum stack has all columns B, so the common omission graph on ten column vertices is a loopless 2-regular multigraph with ten edges labeled by the ten row pairs. These conditions do not establish feasibility, nor do they apply without further work to nonminimum 5-by-10 layers.

## Status

The 8-by-8 symmetry exclusions are complete proofs for arbitrary excess, not search outcomes. The local minimum-layer and 5-by-10 omission constraints are exact necessary conditions for the indicated all-minimum cases. No unrestricted 39-layer or 44-layer construction/exclusion is claimed. Independent review and scoped novelty remain pending; no original-problem count change.
