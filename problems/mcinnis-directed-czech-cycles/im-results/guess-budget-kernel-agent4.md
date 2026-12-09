# Fixed-parameter tractability in the minimum guess budget

Agent 4, 2026-12-09. Author-level theorem for McInnis Q7.1.6/Q7.3.5. This improves the [minimum-palette FPT theorem](reachability-low-guess-agent4.md) to FPT in a potentially much smaller parameter. The unrestricted (unbounded guess budget) complexity problem remains open.

## Theorem

Winnability of an arbitrary directed Czech cycle is fixed-parameter tractable in its smallest guess budget k, even when the cycle length is unbounded and all palettes and budgets are encoded in binary.

More precisely, choose an opening vertex of palette b and budget k. Given all other layer profiles (h_i,d_i) with d_i=h_i-g_i, there is a preprocessing algorithm that either decides the game or produces an exactly equivalent monotone-label instance with the same k, the same number of layers and demands d_i, and opening palette at most k R(k), where
```
C=2k, A=C+1,
D=k^2 A, L=1+kA, E=k(k+1)A,
R(k)=L+2E+k 2^k(C+L).
```
This is a palette-size kernel (not a claim about a kernel whose total bit length is bounded solely by k). The original stock values and number of layers can be arbitrarily large. Combining with the antichain-state fixed-dimensional ILP algorithm gives time F(k) poly(input bit length).

## 1. Preprocessing

If any d_i=0 (including the opening player) the game wins immediately. Assume 1<=k<b and every non-opening layer has 0<d_i<h_i. The incidence condition k h_i>=b d_i at every layer is necessary. If it fails, answer NO. Let
```
m=ceil(b/k), r=km-b, 0<=r<k.
```
If every h_i>=m d_i, partition the b starting colors into m groups of size <=k, and give every group at least d_i copies in every layer. This wins. Henceforth there is at least one tight layer (h_j<m d_j); necessarily r>0 and m>=2.

Call a layer low if h_i<(m+C)d_i. Every tight layer is low. If there is exactly one low layer, it is the unique tight layer; answer YES, as follows. Keep m-2 disjoint full k-blocks throughout, each with d_i copies. The residual palette has b_*=2k-r colors, between k+1 and 2k-1. Before tight use residual singleton labels, at most b_* types. At the tight layer of demand d, form H=ceil(b_* d/k) full k-subsets by taking H consecutive blocks of length k in the infinite cyclic listing of the b_* colors. Each color occurs at least floor(H k/b_*)>=d times, and every block has k distinct colors. There are at most b_* distinct blocks. The required total stock at tight is
```
(m-2)d+H=ceil(bd/k)<=h_j.
```
Afterwards keep those residual full types, each with d_i copies. All non-tight layers require at most (m-2+b_*)d_i <=(m+C)d_i. Extra stock can duplicate any active type. This is a valid winning chain, including when tight is the first or last layer.

It remains to consider at least two low layers. Pick any two such layers a<c. If m<=R(k), retain the original instance. Otherwise return
```
t=m-R(k),
b'=b-kt=kR(k)-r,
h'_i=h_i-t d_i,
d'_i=d_i.
```
The returned instance has b'>k and k h'_i>=b' d_i, so every h'_i>d_i. We now prove equivalence.

## 2. Many isolated full blocks at a low layer

Assume a winning label chain and compress every support to an inclusion antichain of nonempty types. A label of size k is called full. Every initial color occurs at least d_i times in every layer. Every full type at a layer persists as that exact type in all subsequent layers and has at least d_i copies there.

At layer a, write e for the number of distinct full types, q for the number of smaller labels counted with multiplicity, U for the set of initial colors not contained in any full type, and s for the number of distinct smaller types.

Since h_a<(m+C)d_a, the total label-size deficit is
```
sum_T (k-|T|) multiplicity(T) <= k h_a-b d_a < (kC+r)d_a.
```
Thus q<(kC+r)d_a. The uncovered colors each require d_a incidences among smaller labels, giving |U|d_a <= (k-1)q, so |U|<=D with D=k^2(C+1). The full types cover b-|U| colors, giving
```
e >= (b-|U|)/k >= m-L.
```
At layer c, their persistence gives e d_c<=h_c<(m+C)d_c, so e<m+C.

The overlap excess O of the full types (total cardinality minus union cardinality) is
```
O=ke-(b-|U|) <= kC+r+D <= E.
```
A color occurring in v>=2 full types contributes v-1 to O, and v<=2(v-1). Therefore at most 2O distinct full types intersect any other full type.

For each of the s smaller types S at layer a, follow a descendant to the predecessor of c. There are at least d_c labels containing S at c, and none of these can be one of the e old full types, by the antichain at a. A size-at-most-k label contains at most 2^k subsets. Double counting pairs (S, containing label at c) among stock outside the old full types gives
```
s d_c <= 2^k(h_c-e d_c),
s <= 2^k(C+L).
```
Among the full types that do not intersect another full type, at most (k-1)s intersect a smaller type: these full types are mutually disjoint, and each smaller type has at most k-1 colors.

Call a full block isolated if it is disjoint from every other type at a, full or smaller. There are at least
```
e-2O-(k-1)s >= m-L-2E-k 2^k(C+L)=m-R(k)
```
isolated full blocks at a. This bound is existential: finding the original winning chain is not required by the preprocessing algorithm.

## 3. Exact removal and addition of isolated blocks

Choose t=m-R(k) of the isolated full blocks, mutually disjoint; remove their kt initial colors. In each other layer we will remove exactly t d_i hats, and delete the removed colors from all surviving labels.

At or before layer a, every label containing a color of a chosen block lies wholly within that block. Indeed every such label extends along the chain to a type at a, and the sole type containing that color at a is the isolated block itself. At least d_i labels contain any one chosen color of the block. Thus we can remove exactly d_i hats with labels wholly within each chosen block, with disjoint choices for distinct blocks. After layer a, each full block persists with at least d_i exact copies, so remove d_i such copies. All removed hats have labels consisting solely of deleted colors.

Consider the projected chain. For a surviving predecessor hat whose projected label S' is nonempty, its original label S contains a residual color. Every original successor label containing S also contains that residual color, and hence none of these at least d_i successors was removed. Its projection contains S'. A predecessor with empty projected label can use any surviving hats; h'_i>d_i was already established. The remaining initial singleton labels satisfy the same argument. Every projected label has size<=k, so the exact reachability criterion shows the smaller instance wins. Empty labels are allowed, or can be enlarged to some maximal nonempty type as in the antichain lemma.

Conversely, from a winning chain on b' initial colors add t disjoint new k-blocks of initial colors, and d_i copies of each block in each layer. Old labels and their successor witnesses are unchanged. Each new starting color can reach its block copies, and copies have enough identical-type successors. All labels still have size<=k; at the final layer choose b-k closing wrong neighbors outside the label. Thus the enlarged chain wins. This proves equivalence for precisely the numeric transformation in Section 1.

## 4. Complexity and scope

The preprocessing uses binary-integer inequalities and subtraction, and functions of k alone. It never needs to enumerate the possibly enormous original palette. The output palette satisfies b'<=k R(k), or the algorithm has already decided the instance. Apply the previous fixed-palette FPT theorem (antichain support automaton; fixed-dimensional integer feasibility for each transition). All dimensions and number of states are bounded by a computable function of k, and there are O(n) layers. Choose the vertex of minimum guess budget as opening. This establishes the theorem.

The explicit bound is deliberately coarse and not intended for practical large k (e.g. R(2)=191, R(3)=862); the exact arithmetic theorems for k<=3 are far faster. The result is rigorous for every fixed k, not merely one/two/three. It is not a polynomial algorithm when k is part of the unbounded input. It applies to directed triangles as a special case, but does not settle the unrestricted original problems.

## 5. Diagnostics

[Executable preprocessing and cyclic-stock test](../sims/palette_kernel.py) passed locally:
- 40,000 seeded arbitrary-size profiles with k=2 or 3 compared with the exact arithmetic classifications, including 5,924 actual nontrivial palette reductions, 8,673 immediate YES, and 22,491 immediate NO; the remaining cases were retained unchanged.
- 2,175 exact cyclic-stock witnesses for 2<=k<=30, every 1<=r<k, and demands 1,2,3,7,10^20+13. All check exact integer counts and coverage.
- The previous three-guess exact antichain diagnostic completed both b=4 (369 profiles) and b=5 (364 profiles), 113 and 6,212 covering antichains respectively, 19 and 151 permutation orbits.

These tests support implementation and rounding, not the general existence proof. Independent proof review and novelty assessment pending.
