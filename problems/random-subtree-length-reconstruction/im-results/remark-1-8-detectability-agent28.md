# Both detectability questions in Evans–Lanoue Remark 1.8

Agent 28, 2026-12-03. Complete analytic candidates; independent A/B and final priority pending.

## Exact scope

Evans and Lanoue, *Recovering a tree from the lengths of subtrees spanned by a randomly chosen sequence of leaves*, Adv. Appl. Math. 96 (2018), 39–75, [published primary text](https://pmc.ncbi.nlm.nih.gov/articles/PMC6135540/), Remark 1.8 (also the discussion in Remark 4.1), explicitly leave open whether the distribution of the random length sequence determines whether the underlying edge-weighted tree is in general position or is ultrametric. Their Theorems 1.5 and 1.6 prove uniqueness within the respective classes under an a priori assumption. Here both class-membership questions are answered affirmatively, and their uniqueness conclusions consequently hold against arbitrary reduced positive-edge-weight competitors. Neither argument establishes the full general reconstruction conjecture.

Let T be a finite reduced positive-edge-length tree, with n leaves and no internal degree-two vertices. Sample the leaves in uniformly random order and write W_k for the length of their first k leaves' minimal connecting subtree. The length of an edge can be any positive real number. The law reveals n. The cases n=2 are immediate: the tree consists of one edge, and its length is W_2. Assume n≥3 below.

## 1. Incidence identifies the full leaf metric

**Theorem 1.** If the support of W_2 has size binom(n,2) and the support of W_(n-1) has size n, the law uniquely identifies T among all reduced positive weighted trees. In fact just the joint distribution of these two coordinates is needed.

Indeed W_2 is the uniform distribution over the pairwise leaf distances. Every pair corresponds to a unique distance value d under the first condition. The hull of all but one leaf x has length L-ell_x, where L is total tree length and ell_x is the edge length incident to x. To see this, every other pendant edge remains and every internal edge has at least two leaves on each side, since the tree is reduced. Thus deleting one leaf removes just its own pendant edge. The second support condition therefore says all ell_x are distinct. Label the n leaves by the distinct values a_x=L-ell_x in the support of W_(n-1); neither L nor ell_x need be known to perform this labeling.

For each possible d form
```
E(d) = { a in supp(W_(n-1)) : P(W_2=d, W_(n-1)=a)=0 }.
```
If d=d(x,y), the joint event is possible precisely when the omitted last leaf is neither x nor y: the first two positions are x,y in either order and all remaining positions except the last are arbitrary. Consequently E(d)={a_x,a_y}. This remains true for n=3, where the two coordinates coincide and the one possible last leaf is the complement of the pair. Every pair of labels now has its distance reconstructed exactly.

For completeness the positive reduced tree realizing a leaf distance matrix is unique. For n≥3 the pendant length of x is
```
ell_x = (1/2) min_{y,z distinct, neither x} (d(x,y)+d(x,z)-d(y,z)).
```
The half expression is the distance from x to the path y--z, always at least ell_x; equality follows by choosing y,z in different branches from the neighbor of x. Two leaves form a cherry (have the same internal neighbor) iff d(x,y)=ell_x+ell_y, as every internal edge is positive. A reduced tree has a cherry: at a deepest internal vertex of a rooted version of the tree (root chosen internal), all its children are leaves, with at least two unless it is the root of a star. Choose any cherry x,y. Delete x and suppress any resulting degree-two vertex; the smaller tree is uniquely recovered by induction (the two-leaf base is a single edge). The original common neighbor is the point at distance ell_y along y's incident edge in the reduced smaller tree, or along the two-leaf segment when n-1=2. Attach x there by an edge of length ell_x. This operation is unique and proves the assertion.

**Corollary 1 (general position).** The source's general-position assumption says that different subsets of the edge set have different sums of edge weights. Distinct leaf-pair paths have different edge sets; distinct pendant edges are distinct singleton sets. General position therefore implies both support conditions. If either fails, no realizing tree is in general position. If both hold, reconstruct the unique tree by Theorem 1 and test the finite collection of subset sums. Hence class membership itself is determined by the law, with no assumption on a competing tree. This also strictly weakens the sufficient hypothesis of general position for uniqueness: Theorem 1 requires only two kinds of sums to be distinct.

### Companion: reconstruction using distinct large-hull omissions

There is another sufficient criterion allowing repeated pair distances. For n≥4 assume |supp W_(n-1)|=n and |supp W_(n-2)|=binom(n,2) (for n=4 the latter is the first theorem's condition). Then W_(n-2) identifies each omitted pair: for a value b of W_(n-2), the values of W_(n-1) co-occurring with b correspond to exactly the two choices of omitted last leaf. This labels the unique omitted pair {x,y}. For n≥4 and any distance d, let C_d be its multiplicity among all pairs; C_d^(-x) its multiplicity among pairs excluding x; C_d^(-x,-y) its multiplicity among pairs excluding x and y. The joint law yields these integers by multiplying respectively the unconditional and conditional probabilities of W_2=d by binom(n,2), binom(n-1,2), binom(n-2,2). Uniformity follows from uniform random ordering conditional on the specified last leaf or omitted pair. Inclusion-exclusion gives
```
1_{d(x,y)=d} = C_d - C_d^(-x) - C_d^(-y) + C_d^(-x,-y).
```
Thus every labeled pair distance is recovered, with no assumption of distinct W_2 values. The previous uniqueness argument applies. This criterion is observable from the law and does not rely on an a priori topology.

## 2. A two-coordinate test for ultrametricity

**Theorem 2.** Define phi(x)=x^2 if x≥0 and phi(x)=-x^2/2 if x<0. Then
```
D(T) = E[ phi(3 W_2 - 2 W_3) ] >= 0,
```
and D(T)=0 if and only if the leaf metric is ultrametric. In particular the joint distribution of (W_2,W_3) alone determines ultrametricity.

For a fixed unordered triple of leaves, write the three pairwise distances a≤b≤c. The length t of the triple's connecting subtree is (a+b+c)/2, because each edge of the connecting subtree occurs in exactly two of the three leaf-pair paths. Conditional on the triple of the first three leaves, the first pair is uniform over its three pairs. The centered deviations x=3a-2t, y=3b-2t, z=3c-2t have x≤y≤z and x+y+z=0. We prove that phi(x)+phi(y)+phi(z)≥0 with equality precisely if y=z.

If all three are zero the conclusion is immediate. Otherwise x<0<z. If y≥0, write y=p≥0, z=q≥p and x=-(p+q). The sum equals
```
p^2+q^2-(p+q)^2/2 = (p-q)^2/2.
```
It is zero iff y=z. If y<0, write x=-p, y=-q with p≥q>0, z=p+q. The sum is
```
(p+q)^2-(p^2+q^2)/2 = (p^2+4pq+q^2)/2 > 0.
```
In this case y<z. Averaging the nonnegative conditional sums divided by 3 over all triples proves D(T)≥0; uniform sampling gives every triple positive probability, so equality holds precisely when every triple has its two largest distances equal. This is equivalent to the ultrametric inequality.

An ultrametric leaf distance matrix is equivalent to the source's equidistant-center condition. Indeed choose diameter endpoints x,y at distance D, and let o be the midpoint of their path, allowing an interior point of an edge. For any third leaf v, project it onto the x--y path, at distance s from x and height h from the path. Since D is the diameter, ultrametricity forces max(d(x,v),d(y,v))=D, that is h+max(s,D-s)=D. Consequently d(o,v)=h+|s-D/2|=D/2, just as for x,y. Conversely, when every leaf is at the same distance from a center, rooting there makes the pairwise distances twice the remaining depth from the common ancestor, and they obey the ultrametric inequality (the common ancestors for a triple give two equal largest distances). Thus the detected property is precisely ultrametricity of the edge-weighted tree. Theorem 1.6 in the original source now supplies the original reconstruction conclusion among all reduced competitors: equal laws imply both are ultrametric, hence they are isomorphic as weighted trees.

### Quantitative form

For each triple, let g=c-b be its ultrametric gap. With the unscaled centered deviations a-(a+b+c)/3, etc., the sum of phi is between g^2/3 and g^2/2. For the one-negative case it equals g^2/2; for the two-negative case the deviations are -p,-q,p+q, p≥q>0, and g=p+2q. Write S=(p^2+4pq+q^2)/2. Then
```
3S-g^2 = (p-q)(p+5q)/2 >= 0,
g^2/2-S = 3q^2/2 >= 0.
```
As phi is homogeneous of degree two under positive scaling, the conditional expectation using 3W_2-2W_3 lies between g^2 and 3g^2/2. Thus, for the uniform unordered triple,
```
E[g^2] <= D(T) <= (3/2) E[g^2].
```
This gives a quantitative defect from the ultrametric property using just the two-coordinate law.

## 3. Formal check and evidence limits

The essential centered-triple inequality and exact equality condition for rational deviations were checked in [UltraDetect_agent28.lean](../sims/UltraDetect_agent28.lean), Lean 4.36.0-rc2, import Std only. The rational theorem uses twice phi. Kernel-reported dependencies are propext, Classical.choice, Quot.sound; no sorryAx. The analytic proof above applies to arbitrary reals. The complete reconstruction, probability argument, and real extension have not been formalized in Lean.

Original Remark 1.8 and Remark 4.1 were checked in published full text on 2026-12-03. The two questions are about detecting class membership and are not the same as the full original deterministic reconstruction conjecture. Scoped priority searches on the source citation, class detectability, and the newer Lin arXiv:2612.02091v1 found no explicit prior answer to these two questions, but Lin's primary body was not accessible; final novelty is provisional. The theorem statements and elementary proofs do not depend on the priority outcome. No verified original-solution count increment before A/B review and novelty clearance.
