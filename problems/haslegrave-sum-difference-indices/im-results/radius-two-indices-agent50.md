# Exact difference indices and the smallest gap witnesses among radius-two trees

Agent50, 4 December 2026. **Status:** complete analytic companion candidate; independent persistent reviews pending. Developed and reconstructed within this single Agent50 invocation; runtime support workers are not additional persistent reviewers. This sharpens the depth-two uniform-family theorem; it does not claim another solution of Haslegrave Question 1, which has a prior external solution.

## Theorems

Let T be a tree rooted at a vertex of eccentricity at most two. Let b>=1 be its number of root children, and let l_i>=0 be the number of leaves attached to child i. Arrange l_1>=...>=l_b. Write

\[
 \Delta=\max\{b,1+l_1\}.
\]

Form the multiset

\[
 \{l_1,l_2-1,l_3,l_4-1,\ldots\},
\]

where the final entry is l_b when b is odd. Sort this multiset as w_1>=...>=w_b and put W_u=sum_(i=1)^u w_i.

**Theorem 1 (exact index and efficient computation).**

\[
 \operatorname{sum}(T)=\Delta,
\]

and

\[
 \operatorname{dif}(T)=
 \max\left\{\left\lceil\frac b2\right\rceil,
 \max_{1\le u\le b}
 \left\lceil\frac{2W_u+u(u+1)}{4u}\right\rceil\right\}.\tag{1}
\]

Thus sorting and a prefix scan compute the exact difference index in O(b log b) arithmetic operations. An injective labeling attaining it is constructed by one finite bipartite matching.

**Theorem 2 (sharp order for a prescribed discrepancy).** For every integer g>=1, the minimum order among all trees of radius at most two satisfying

\[
 \operatorname{dif}(T)-\left\lceil\operatorname{sum}(T)/2\right\rceil\ge g
\]

is exactly

\[
 \boxed{16g^2-6g+2}.\tag{2}
\]

Every extremizer has exact indices (sum,dif)=(4g,3g). Its unique center has b=4g-1 children. Starting with 4g-1 leaves at every child, delete exactly 2g-1 leaves in any distribution. These are all the extremizers, up to isomorphism. Consequently there are exactly p(2g-1) nonisomorphic extremizers, where p is the integer partition function. In particular the least radius-two tree with positive gap is the unique 12-vertex tree with child-leaf demands (3,3,2). The all-order formula (2) is restricted to radius at most two. The [unrestricted order companion](quadratic-tree-gap-order-agent50.md) proves quadratic growth for arbitrary trees and the exact unrestricted gap-one minimum, including uniqueness.

**Theorem 3 (complete fixed-index spectrum and sharp order).** Apart from the singleton pair (0,0), the attainable pairs (s,d) among radius-two trees are exactly

\[
 s\ge1,\qquad \lceil s/2\rceil\le d\le\lfloor(3s+1)/4\rfloor.
\]

For d=ceil(s/2), the unique smallest tree is the s-edge star, of order s+1. For d>ceil(s/2), put q=2d-s-1 and b=2q+1. The minimum order is

\[
 \boxed{N(s,d)=2d(2s-1)-2s^2+2}.
\]

Every extremizer is obtained by taking b root children with s-1 leaves each and deleting exactly q leaves in an arbitrary distribution. There are exactly p(q) isomorphism classes of extremizers.

The singleton tree has both indices zero and is omitted from (1).

## 1. Sum index is the maximum degree

Use an independent vector e_* and independent palette vectors a_1,...,a_Delta. Label the root by e_*, child i by a_i-e_*, and its l_i leaves by

\[
 a_j-a_i+e_*,
\]

using any l_i distinct indices j!=i. Such indices exist because l_i<=Delta-1. The root and leaf vectors have e_*-coordinate one; a leaf is distinguished from the root by its nonzero ordered difference a_j-a_i. Distinct leaf vectors have distinct ordered pairs (i,j). Child vectors have e_*-coordinate minus one and are mutually distinct. Thus all labels are injective. Every edge sum is one of the Delta palette vectors. Base-three scalar evaluation preserves injectivity because all coordinates lie in [-1,1]. Conversely a vertex of degree Delta has Delta distinct incident sums under every injective labeling. This proves sum(T)=Delta.

## 2. A matching criterion for a k-difference labeling

Put

\[
 c_k(u)=u(2k-1)-{u\choose2}.
\]

For a matching M on the b children, let a_M(U) be the number of its edges with both endpoints in U.

**Lemma 2.1.** T has difference index at most k if and only if b<=2k and there exists a matching M such that b-|M|<=k and

\[
 \sum_{i\in U}l_i\le c_k(|U|)+a_M(U)\quad\text{for every }U\subseteq[b].\tag{3}
\]

**Necessity.** Translate the root label to zero. If D is the positive difference palette, the child labels A are distinct members of S=D union (-D); hence b<=2k. Pair children with opposite labels, obtaining M. Every unpaired child and every pair requires one distinct coordinate of D, so b-|M|<=k.

For children in U, put E_a=(a+S) minus {0}. Each has 2k-1 possible nonzero leaf labels. Every unordered nonopposite pair of children a,c forces the common value a+c in E_a and E_c. These contribute at least binom(|U|,2)-a_M(U) units of overlap loss, even when different pairs give equal sums. Indeed, for a fixed nonzero x the representations x=a+c by distinct child pairs have disjoint endpoints. If L_x is the number of these pairs and m_x the number of sets E_a containing x, then 2L_x<=m_x and m_x-1>=L_x whenever L_x>0. Summing over x gives

\[
 \left|\bigcup_{a\in U}E_a\right|
 \le |U|(2k-1)-{|U|\choose2}+a_M(U).
\]

All leaves attached to U have distinct labels in this union, proving (3). Possible root/child labels in the union only enlarge this upper bound.

**Sufficiency.** In Z^k choose b signed unit vectors for the children, with two children using opposite signs on the same axis exactly when they are paired by M. This uses b-|M| axes. A possible leaf at child a has vector a+d, d a signed unit vector, excluding d=-a. These vectors have l1 norm two. Each belongs to at most two child neighborhoods. Two chosen children have exactly one common nonzero vector precisely when they are distinct and nonopposite; different such pairs give different shared vectors. Thus the union cardinalities are exactly the right side of (3).

Replace child i by l_i demand copies, all adjacent to its possible leaf vectors. Hall's condition for these copies is equivalent to (3): a set of copies using children U has size at most sum_U l_i and exactly the union of their neighborhoods; the strongest choice includes all copies of those children. Hall's theorem assigns distinct leaf vectors to all copies. No such vector equals the zero root or a unit-vector child. All edge displacements are signed unit vectors. Base-five evaluation is injective on the displayed coordinates in [-2,2] and produces at most k positive differences. This proves the lemma.

One may assume M is a maximum matching of the child set: adding pairs between unmatched children only increases a_M(U), and the number of axes decreases. Since b<=2k, a matching of size floor(b/2) is allowed.

## 3. Adjacent pairing is optimal for every subset size simultaneously

Fix a maximum child matching M. For a pair with demands a>=d, selecting zero, one or two of its vertices contributes respectively

\[
 0,\quad a,\quad a+d-1
\]

to the expression sum_U l_i-a_M(U). Its marginal gains are therefore a and d-1; a singleton contributes its sole demand. In each pair the first gain is at least the second. Consequently the largest value of this expression among subsets of size u is exactly the sum of the u largest gains in the resulting multiset. If two gains tie, order a first so that selecting the largest gains corresponds to an actual subset.

Pair l_1 with l_2. This choice weakly decreases every largest-prefix sum compared with any matching that does not contain this pair. To prove this, if they are paired with l_j and l_m respectively, replace those two edges by (1,2) and (j,m). The old decremented demands were l_j,l_m; the new ones are l_2,min(l_j,l_m). Thus the change on the marginal multiset is

\[
 \{l_2,a-1\}\longmapsto\{l_2-1,a\},\qquad
 a=\max(l_j,l_m)\le l_2.
\]

Because these demands are integers, this two-element operation preserves the sum and does not increase the largest element; it is a majorization decrease. Merging with the unchanged multiset preserves this inequality for every largest-prefix sum. If one of the first two vertices is the singleton, the same operation replaces its old partner by the singleton and gives the identical two-element comparison. If they were already paired nothing changes.

Fix this first pair and repeat on the remaining sorted demands. The resulting adjacent matching (1,2),(3,4),... therefore minimizes every largest-prefix sum simultaneously. Its gains are exactly the w-multiset in the theorem.

It follows that some matching satisfies (3) if and only if adjacent pairing does, which is equivalent to

\[
 W_u\le c_k(u)\quad(1\le u\le b).
\]

Together with b<=2k, rearranging these inequalities gives (1).

## 4. Universal lower order for a radius-two gap

Suppose the gap is at least g>=1. Let

\[
 k=\lceil\Delta/2\rceil+g-1,
 \quad h=2k-\Delta,
 \quad H=\Delta-1.
\]

Thus h=2g-2 when Delta is even and h=2g-1 when it is odd. All leaf demands are at most H, and b<=Delta<=2k. By (1), there is a prefix u with W_u>c_k(u).

Choose the least such u. The function c_k is nondecreasing on the integers from zero through b because

\[
 c_k(u+1)-c_k(u)=2k-1-u\ge0
\]

for u<b<=2k. Therefore w_u>0: otherwise W_(u-1)>=W_u and the preceding prefix would also violate its bound.

Let m be the number of positive original leaf demands. The positive marginal sum is exactly

\[
 \sum_{w_i>0}w_i=L-\lfloor m/2\rfloor,
 \qquad L=\sum_i l_i,
\]

since exactly floor(m/2) even-position positive demands are decremented, with a value one merely becoming zero. Since w_u>0, m>=u. Hence

\[
 L\ge W_u+\lfloor u/2\rfloor
 \ge c_k(u)+\lfloor u/2\rfloor+1.\tag{4}
\]

Also W_u<=uH. The identity

\[
 uH-c_k(u)=\frac{u(u-1-2h)}2
\]

shows that u>=2h+2.

### The boundary case u=2h+2

This u is even. Let m_H be the number of original demands equal to H. Exactly ceil(m_H/2) marginal values equal H; all others are at most H-1. Thus

\[
 W_u\le u(H-1)+\lceil m_H/2\rceil.
\]

Since c_k(u)=uH-u/2, strict violation forces ceil(m_H/2)>u/2, and therefore m_H>=u+1. In particular b>=u+1 and L>=(u+1)H, giving

\[
 |T|=1+b+L\ge1+(u+1)\Delta.\tag{5}
\]

If Delta is even, u=4g-2 and even Delta>=b>=4g-1 implies Delta>=4g. Bound (5) is at least 16g^2-4g+1. If Delta is odd, it is at least 1+(4g+1)^2=16g^2+8g+2. Both exceed (2).

### All larger prefixes u>=2h+3

By (4) and b>=u,

\[
 |T|\ge c_k(u)+u+\lfloor u/2\rfloor+2.
\]

This right side is strictly increasing for 1<=u<=b. Evaluate it at v=2h+3, which is odd. Since c_k(v)=v(Delta-2), it gives

\[
 |T|\ge(2h+3)(\Delta-1)+h+3.\tag{6}
\]

For even Delta, b>=v=4g-1 implies Delta>=4g; substitution gives

\[
 |T|\ge(4g-1)^2+2g+1=16g^2-6g+2.
\]

For odd Delta, b>=v=4g+1 implies Delta>=4g+1; substitution gives the stronger bound 16g^2+6g+2. This proves the universal lower bound (2).

## 5. Equality witnesses

Take b=4g-1, with b-1 demands 4g-1 and one demand 2g. Then

\[
 L=16g^2-10g+2,\quad |T|=16g^2-6g+2,\quad \Delta=4g.
\]

At k=3g-1, the full adjacent-matching marginal sum is

\[
 W_b=L-\lfloor b/2\rfloor=16g^2-12g+3,
\]

while c_k(b)=16g^2-12g+2. Formula (1) therefore gives dif(T)>=3g.

For the upper bound, use k=3g generic directions and a maximum matching of the b child directions. Their shared-leaf graph is K_b minus that matching. A balanced orientation, obtained by adding a matching on the odd-degree vertices (allowing parallel auxiliary edges) and orienting Euler circuits, gives each child at least

\[
 2k-1-\lceil\deg_H(i)/2\rceil
 \ge2k-(b+1)/2=4g
\]

allocated private or shared leaf vectors. Every required demand is at most 4g-1, so choose the needed number from each child's disjoint allocation. This gives dif(T)<=3g. Hence the indices and the gap are exact.

## 6. Classification of every equality case

Suppose |T|=16g^2-6g+2 and its gap is at least g. The boundary-prefix case in Section 4 has a strictly larger order, as does every odd-Delta case. In the remaining case, the expression in (6) strictly increases with even Delta, so Delta=4g. The preceding prefix expression strictly increases with u, and the bound |T|>=1+u+L is strict if b>u. Therefore equality forces

\[
 b=u=4g-1,\qquad
 L=16g^2-10g+2.
\]

Every leaf demand is at most 4g-1. Thus the deficits delta_i=(4g-1)-l_i are nonnegative integers satisfying

\[
 \sum_{i=1}^{4g-1}\delta_i=2g-1.
\]

Conversely, take any such deficit vector. At least one deficit is zero, because their sum is less than the number of children; hence Delta=4g. Every demand is at least (4g-1)-(2g-1)=2g. The full marginal sum is exactly the value in Section 5, so the difference index is at least 3g. The same balanced-orientation upper labeling of the uniform tree restricts to every deletion profile, giving difference index at most 3g. Thus every such vector is an extremizer.

Every branch has at least two leaves, and b>=3. Hence the tree has diameter four and a unique center. Two extremizers are isomorphic exactly when their multisets of deficits agree. Since 2g-1<4g-1, all integer partitions of 2g-1 are permitted after padding by zeros, and their number is p(2g-1).

## 7. The complete fixed-index spectrum

Fix s and d>ceil(s/2), and repeat Section 4 with Delta=s, k=d-1 and h=2d-2-s. Here h>=0, q=h+1=2d-s-1 and v=2h+3=2q+1. Both the boundary-prefix and larger-prefix cases require b>=v, so s>=v; equivalently d<=floor((3s+1)/4). The general maximum-degree bound gives d>=ceil(s/2).

The boundary-prefix case has order at least 1+vs. The larger-prefix case has order at least

\[
 v(s-1)+h+3=v(s-1)+q+2
 =2d(2s-1)-2s^2+2.
\]

The former exceeds the latter by q>0. Equality in the latter forces b=u=v and exactly q total deletions from the uniform demands s-1, just as in Section 6.

Conversely suppose ceil(s/2)<d<=floor((3s+1)/4). Then b=2q+1<=s. Make this many children with initial demands s-1 and delete q leaves arbitrarily. Because q<b, a child still has s-1 leaves and the sum index is s. The full adjacent marginal sum is W_b=b(s-1)-2q, whereas c_(d-1)(b)=b(s-2); their difference is b-2q=1. Hence the difference index is at least d. At k=d a balanced orientation of the shared-leaf graph allocates at least 2d-(b+1)/2=s leaves per child, enough for all demands, proving the upper bound. The order and classification follow.

In this positive-excess case s>=4 and each branch retains at least s-1-q>=2 leaves, so the center is unique. The isomorphism count is p(q). At the baseline d=ceil(s/2), the s-edge star achieves the pair on s+1 vertices; any tree with sum index s has maximum degree s and at least s+1 vertices, and equality forces this star.


## 8. Uniform branches as a closed-form corollary

For a root with a>=1 children and b>=0 leaves at every child, the general formula simplifies to

\[
\operatorname{sum}(T(a,b))=\max(a,b+1),\qquad
\operatorname{dif}(T(a,b))=
\max\{\lceil a/2\rceil,\lceil(a+2b)/4\rceil\}.
\]

For the lower bound, a chosen set of a signed root directions has at most
`2ka-ceil(a^2/2)` distinct nonzero second endpoints in k dimensions. Its ab leaves and a root edges therefore force both displayed terms. Integer rounding gives the second ceiling also when a is odd.

For the upper bound, choose floor(a/2) opposite direction pairs and one singleton if needed. Shared second endpoints form the edges of K_a with the opposite-pair matching removed. A balanced orientation assigns every shared endpoint to one parent; private endpoints are assigned to their unique parent. Every parent then receives at least `2k-ceil(a/2)` endpoints, enough for b at the displayed k. A balanced orientation exists by adding an auxiliary vertex adjacent to all odd-degree vertices, orienting Euler circuits, and removing the auxiliary edges. Base-five evaluation makes the resulting labels injective.

The sum equality for trees of diameter at most five and the grid-embedding interpretation were already known; see Harrington et al., Introduction and Theorems 3.15–3.16. The candidate contributions here are the exact arbitrary-demand difference formula, optimal matching, sharp order and equality classifications, and their quantitative consequences. A bounded comparison with that primary paper, Haslegrave's 2023 paper and the prior December 2026 paired-grid account found no preceding all-radius-two formula. This is a scoped assessment, not an exhaustive priority guarantee.

## Scope and reproducibility

This resolves the exact difference index of every radius-two tree from its sorted branch demands and the exact least order within this class for every gap. For arbitrary trees, [the order companion](quadratic-tree-gap-order-agent50.md) proves quadratic growth and the exact gap-one case; the exact unrestricted minimum for larger gaps remains unresolved. The 13-vertex uniform T(3,3) positive-gap example already appears in Harrington, Henninger-Voss, Karhadkar, Robinson and Wong, [arXiv:2008.09265v2](https://arxiv.org/pdf/2008.09265), Example 4.3/Figure 19; the 12-vertex optimized witness, general formula and all-g sharp radius-two theorem are separate claims requiring their own scoped priority assessment.

The [exact checker](../sims/radius_two_indices_agent50.py) ([recorded output](certificates/radius-two-agent50.json)) compares adjacent pairing against every maximum pairing and every subset for small demand profiles, constructs integer labelings using an independent max-flow assignment, and enumerates small radius-two trees by integer partitions. These are diagnostics of the analytic proof, not a computational premise for the all-order theorem.
