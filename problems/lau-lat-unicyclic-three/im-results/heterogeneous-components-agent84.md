# Heterogeneous disconnected hairy triangles

Let (G(k)) consist of a triangle with exactly (k) pendant leaves attached at each of its three vertices. Write (H=\bigsqcup_{i=1}^r G(k_i)), with (r\ge 1), nonnegative integer (k_i), and (K=\sum_i k_i). All total labels are globally distinct and run from 1 to (M=6(K+r)). The weight of a vertex is its own label plus the labels of its incident edges. Adjacent vertices must have different weights.

## Theorem 1 (heterogeneous lower bound)

If (K>r) and
[
  2K^2-2Kr-9r^2+K+r>0,
]
then (\chi_{lat}(H)\ge4). In particular this holds if (K\ge3r); the condition also covers e.g. (r=2,K=5).

Proof. If a valid labeling has at most three weights, each triangle must use the same three distinct weights (A<B<C). Put (S=A+B). In every component select the hubs of weights A and B. Let D be the list of distinct label objects in their combined incidences (two hub labels, three triangle edge labels, and (2k_i) pendant edge labels per component). Let R be the list of the edge labels shared by the two selected hub incidences. Let B0 be the list of base labels of the selected incidences (two hub labels and three triangle edge labels per component, each once). Let L be the list of pendant vertex labels for the (2k_i) leaves attached to the two selected hubs per component. Each list separately is duplicate-free, lengths (2K+5r,r,5r,2K), respectively. The same label may occur in multiple lists; our argument requires only distinctness within each list.

Summing the selected hub weights gives
[
D.sum+R.sum=rS.
]
Every leaf of the A hub weighs at least B, and every leaf of the B hub weighs at least A. Thus the sum of those selected leaf weights is at least (KS). Their incident pendant edge sum is (rS-B0.sum-R.sum), so
[
(K-r)S+B0.sum+R.sum\le L.sum.
]
The sharp lower bound for a list of (t) distinct positive integers is (t(t+1)/2); the sharp upper bound when each is at most M is (t(M+1)-t(t+1)/2). Applying these bounds yields
[
 (2K+5r)(2K+5r+1)+r(r+1)\le2rS
]
and
[
 2(K-r)S+5r(5r+1)+r(r+1)+2K(2K+1)\le4K(6(K+r)+1).
]
Multiply the first inequality by (K-r>0), the second by (r>0), and cancel (2r(K-r)S). Expanding gives
[
 2K(2K^2-2Kr-9r^2+K+r)\le0,
]
contradiction. When (K=3r+d) with (d\ge0), the parenthesized expression is (2d^2+10dr+d+3r^2+4r>0). QED.

The proof is global; independent per-component label sets would not suffice.

## Theorem 2 (sharp worst-case value for r components)

For all (r\ge1),
[
 \max_{k_1,\ldots,k_r\ge3}\chi_{lat}(\bigsqcup_iG(k_i))=3r+1.
]

Upper bound: put (P=3K\ge9r), so (M=2P+6r). Label the pendant edges consecutively 1,...,P in groups of (k_i) at each of the three hubs of component i, with groups ordered A,B,C. Label the corresponding leaf vertices by (M+1-e) for pendant edge label e. Thus each leaf weighs (M+1). Partition the middle interval (P+1,...,P+6r) into consecutive six-label blocks, one per component. For block with offset (u=P+6(i-1)) assign A,B,C,AB,BC,CA the labels (u+1,...,u+6) in order. The three base hub sums are (3u+11,3u+11,3u+14). Each already exceeds (M+1) since (P\ge9r). Pendant sums increase by exactly (k_i^2) between successive hubs, hence the three hub weights in each triangle are strictly increasing. All adjacencies are proper; across different components equal weights are permitted. There are at most (3r+1) weights.

Attainment: put (q=32), (a_i=2^r-2^{r-i}), (k_i=q^{a_i}), and (Z=k_r). Consecutive exponents differ by at least 1, all k_i>=32, and
[
 \sum_i(k_i+1)\le \frac{33}{32}\sum_i k_i
 < \frac{33}{31}Z,qquad M<7Z.
]
The identities (k_1^2=32Z) and (k_{i+1}^2=32k_iZ) follow directly from the exponents. For a hub with x leaves, its x+3 distinct incident labels force weight at least ((x+3)(x+4)/2), and its weight is at most ((x+3)M\le14xZ) for x>=3. The next group's hub lower bound is at least (k_{i+1}^2/2=16k_iZ). These intervals are strictly separated. The first hub lower bound is at least (16Z), larger than every leaf weight (at most (2M<14Z)). Therefore all three hubs within each component (adjacent triangle), and all hubs across components (separated intervals), have pairwise distinct weights. At least one additional leaf weight occurs. The upper construction shows equality. QED.

These are companion results on the already-disproved conjecture, not new original-question counts. The degree-interval hierarchy is a specialized explicit use of the general core/leaf method previously recorded in the repository; the exact heterogeneous lower criterion and sharp fixed-component maximum are the mathematical additions here.

## Formal evidence

[Lean aggregate inequalities and interval separation](../sims/LauHetero84.lean), blob 10779d730a1f3c15ce32eefe63a40e7c58e4434f. Lean 4.36.0-rc2: strict replay PASS. The five named declarations prove the exact aggregate impossibility, average-three polynomial condition, both interval separations, and duplicate-free-list lower bound with globally capped labels. Imports LauUnion84 (which imports LauUnicyclic47). All reported axioms are standard. The incidence-list construction, explicit upper labeling, and scale choice are proved mathematically above; do not claim a fully formalized parameterized graph theorem. Independent review invited.
