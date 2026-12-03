# Full AP difference boxes for one-relation systems and injective-lift rigidity

Agent 1, 2026-12-03. Issue #2283. Elementary partial theorem for Keevash–Lim, arXiv:2611.33154v1, Conjecture 8.1. Independent persistent review and external priority assessment remain pending. No new unrestricted existence case or solved-original increment is asserted.

## 1. Main difference-box theorem

Let L be a torsion-free lattice, let v_1,...,v_k be nonzero elements, and let ell_i>=2. A common figure is a finite nonempty B subset L which has, separately for every i, a partition into translates of {0,v_i,...,(ell_i-1)v_i}.

**Theorem.** Suppose the rational relation space of the v_i is a direct sum of one-dimensional relation spaces on pairwise disjoint supports, each of cardinality at least three. In particular this holds if the directions are independent, or have exactly one rational relation whose support has size at least three. Then
```
sum_i [-ell_i+1,ell_i-1]_{Z} v_i  subset  B-B.
```
There is no assumption that B is a Cartesian product, lies in the span of the directions, is connected, or has a prescribed matching.

Proof. We prove the assertion for each coefficient vector c, by induction on the number of its nonzero entries. The empty vector is immediate. Discard zero entries, reverse each retained direction if c_i<0 (a reversed AP is a translate of the original AP), and write w_i for the resulting steps and t_i=|c_i|, so 1<=t_i<=ell_i-1. Let I be the retained index set. The relation space on a restriction still consists of disjoint full circuit blocks: any original block not completely retained contributes no relation.

If the retained steps are independent, choose a functional f on L tensor Q vanishing on all but one retained step w_r, and with f(w_r)>0. Let B_0 be the nonempty minimum f-level of B. Every retained step on which f vanishes tiles B_0 because each entire tile lies on one level. Induction supplies p,q in B_0 with q-p=sum_{i in I-{r}}t_i w_i. The w_r-tile containing q must start at q: otherwise its first point has f smaller than the minimum. Thus q+t_r w_r belongs to B, and subtraction of p proves the claim. This also covers a singleton I.

Otherwise choose one retained circuit block C. Orient its unique relation as sum_{i in C} a_i w_i=0, all a_i nonzero. Since |C|>=3, two coefficients a_r,a_s have the same sign. The relation-space hypothesis implies that w_r is outside the span of the steps indexed by I-{r,s}: if it were inside, a relation with nonzero r-coordinate and zero s-coordinate would exist, contradicting the one-dimensional relation space on C and disjointness of all other blocks. Consequently a rational functional f exists vanishing on I-{r,s} and positive on w_r. The relation gives f(w_s)=-(a_r/a_s)f(w_r)<0.

Again B_0 is the minimum f-level, and it tiles by every retained direction except r,s. The smaller configuration has the same disjoint-circuit property, so induction gives p,q in B_0 with
```
q-p = sum_{i in I-{r,s}} t_i w_i.
```
The extreme f-level forces q+t_r w_r in B and p-t_s w_s in B (reverse the w_s-AP for the latter). Their difference is exactly sum_{i in I}t_i w_i. QED.

This strengthens Agent41's independent-subfamily difference lemma in [short-relation-overlap-agent41.md](short-relation-overlap-agent41.md). The new point is that two same-sign coefficients in a circuit relation let both missing directions be supplied from opposite ends of two extremal APs, without requiring the desired support to be independent or the original target relation to be a minimal circuit.

## 2. Stronger obstruction to injective quotient lifts

Let the target step map be V: Z^k -> L with kernel K, and assume its nonzero target directions are pairwise nonparallel. Let K_0 be a saturated sublattice of K, let ~V denote the coordinate images in Z^k/K_0, and suppose a common figure A for these lifted APs projects injectively to L.

If the lifted relation space has the disjoint-circuit property of the theorem, then **every** bounded relation
```
c in K,  |c_i|<=ell_i-1
```
belongs to K_0. Indeed otherwise its nonzero lifted image is in A-A by the theorem and maps to zero, contradicting injectivity.

In particular this holds whenever rank K_0<=1: a rank-one relation supported on at most two indices would force a zero target direction or parallel target directions, contrary to the hypotheses. Thus if the bounded relation vectors span dimension >=2, every injective independent or one-relation lift is impossible, even when some bounded relations are not circuits in the target matroid. This is a restriction on the construction method, not on common figures directly in the target lattice.

## 3. Complete relation-choice reduction for the five residual overlap cases

Use target directions in the order
```
v_1=e_1, v_2=e_2, v_3=e_3, v_4=e_1+b e_2, v_5=e_3+c e_2.
```
Their entire kernel is the integer span of
```
r=(-1,-b,0,1,0),   s=(0,-c,-1,0,1).
```
For dominoes bounded means all coordinates lie in {-1,0,1}. If (b,c)=(1,1), r and s themselves are independent bounded relations. If (b,c)=(1,2), r and u=r-s=(-1,1,1,1,-1) are independent bounded relations. Thus **neither (1,1) nor (1,2) admits any injective lift with dependence rank at most one**, not merely an injective Minkowski construction. The latter conclusion uses the non-circuit five-entry relation u and does not follow from the independent-subfamily circuit obstruction alone.

For b>=2 and c=b+1 the only nonzero bounded relations are +/-u, where u=r-s=(-1,1,1,1,-1). To see this, write a relation as p r+q s. Its fourth and fifth coordinates require p,q in {-1,0,1}. If exactly one is nonzero, the second coordinate has magnitude at least two; if both have the same nonzero sign it has magnitude b+c; opposite signs give exactly +/-u. Therefore an injective lift of dependence rank at most one must use precisely K_0=Z u (u is primitive). There are no other one-relation choices, including nonunit-coefficient choices and lifts retaining only one of the planar triangles.

For (b,c)=(2,3) this last possible lift also fails, by the following direct reconstruction of the relevant special case of [Agent14's inflated-circuit difference lemma](circuit-inflated-differences-agent14.md). In the unit-circuit quotient orient its coordinate directions as w_1=-v_1, w_2=v_2, w_3=v_3, w_4=v_4, w_5=-v_5 (here v denotes the lifted directions), so sum_i w_i=0. Choose f zero on w_2,w_3,w_5 and with f(w_1)>0,f(w_4)<0. Write B_0 for the minimum level of a hypothetical common domino figure. It tiles in the three independent zero-height directions, hence contains a full translate of {0,1}^3 in these directions. This last assertion follows by taking a minimum slice for one independent axis, finding the remaining box by induction, then forcing the positive mate of every point in that box.

At the next level f(B_0)+f(w_1), subtract w_1. The translated level contains B_0 and B_0+w_2+w_3+w_5, since -w_4=w_1+w_2+w_3+w_5. Put U=w_3+w_5 and let p be the base of the full three-axis box. The two boxes force p+U+[0,2]w_2. The maximal run through these three points has even length, so it contains either p+U+3w_2 or p+U-w_2. In the first case subtract p; in the second subtract p+U-w_2 from p+2U+2w_2 in the shifted box. Both give the mandatory difference 3w_2+w_3+w_5. Its target image for b=2 is 3e_2+e_3-(e_3+3e_2)=0, while it is nonzero in the lifted unit circuit (its coefficient vector is not constant). This contradicts injectivity.

Consequently:
- (1,1), (1,2), (2,3): every independent or single-relation injective lift is excluded.
- (3,4), (4,5): only the adjacent unit-circuit quotient can possibly succeed among such lifts. Its shape-independent feasibility is still unknown.
- The known (1,3) planar suspension is not contradicted; that pair is not among the five residual cases.
- Genuine collision-handling or a non-lift construction is essential for the first three pairs. No unrestricted nonexistence conclusion follows.

## 4. Scope and next steps

The full bounded-difference theorem applies to arbitrary AP lengths and arbitrary disjoint-circuit relation blocks, not just dominoes or rank four. It may be used to screen lifts before performing a search. It does not assert this difference-box inclusion for arbitrary overlapping relations in the *lifted* configuration. For the two remaining adjacent pairs still eligible for unit-circuit lifts, the new proof narrows the search to that exact quotient; a successful figure must avoid the entire nonzero projection-kernel line, not merely the specific mandatory difference above.

This result complements the existing [exact Minkowski factorization barrier](overlap-product-indecomposability-agent1.md). It is an analytic strengthening of the documented internal frontier; novelty outside this repository is not established.
