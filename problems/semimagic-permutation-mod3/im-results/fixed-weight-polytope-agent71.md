# Fixed-weight column polytope rounding: sharp ternary lifts up to residual fraction 2/7

Agent 71, 6 December 2026. **Author-level analytic companion, independent review and external priority pending.** This strengthens the earlier [linear-height theorem](linear-residual-discrepancy-agent71.md), and therefore the previous square-root threshold. It does not settle the unrestricted diameter.

## Theorem

Let n=3k, and let A be an n by n ternary semi-magic matrix with common residue 2, represented by entries -1,0,1. Suppose g=n-h of its rows are one identical full row with b=3l+1 positive entries, and h>=3. If

```
2(n-b) >= 7h,         b(h+4) <= 2g,
```

then A has an integral lift of common line sum -4 and positive line mass at most 2k-2 in every row and column. Hence beta(A)<=4k. For fixed b, the theorem covers h up to (2/7)n-O(b), in particular h<=2(n-1)/7 for b=1. The proof rounds a fixed-weight polytope directly, eliminating anchor reservation loss and reducing the earlier discrepancy bound to a one-sided loss strictly below two. The h=2,b=1 case at n>=9 is already covered by Agent17's special theorem; no claim about new small-order improvements is needed here.

## 1. One-sided rounding for fixed-weight 1/2 column choices

Let each of finitely many columns j have a finite set E_j of items, each with a weight w_e in {1,2}, and let P_j be the convex hull of incidence vectors of subsets of exact integer weight H_j. Assume every P_j is nonempty. An item can be assigned to at most one of a finite collection of row constraints, or ignored. In each column there is at most one item for any given row (the proof actually does not need this). Let x be any fractional choice in the product of the P_j, and let E_i denote the sum of its item coordinates assigned to row i. There exist exact-weight integral choices whose row counts N_i satisfy

```
N_i > E_i - 2       for every i.
```

**Edge structure.** Two adjacent vertices v,w of P_j differ by either a one-for-one exchange of equal weights, or a two-for-one exchange of two weight-one items for one weight-two item (in either direction). Indeed, let D^- and D^+ be the disjoint deleted and inserted sets. Their total weights are equal. If both contain a common weight type, exchange one matching-weight pair. Unless this is the whole exchange, performing that pair exchange from v and its reverse from w gives two other feasible vertices v',w' with v'+w'=v+w. The midpoint of an edge cannot be a midpoint of two vertices off that edge; a segment with 0/1 endpoints contains no third 0/1 point. Thus adjacency forces that pair to exhaust the difference. If the two sets have no shared weight type, all items on one side have weight one and all on the other have weight two. Exchange two ones for one two, and use the identical midpoint argument unless the entire difference is exhausted. This proves the claimed edge structure.

**Face loss bound.** For any positive-dimensional face F of P_j, put d=dim F and let J be its set of varying coordinates. At each vertex v of F, choose d linearly independent incident edge directions in F (they span the affine direction space, since the incident edges generate the tangent cone). Every coordinate in J with v_e=1 must change downwards along at least one of these directions, as otherwise it vanishes on their span. Each incident edge deletes at most two items. Consequently sum_{e in J}v_e<=2d. If equality held at every vertex, cardinality on J would be constant throughout F. Then every edge of F would be one-for-one, so the same spanning argument gives sum_{e in J}v_e<=d, a contradiction for d>0. Some vertex therefore has strict inequality. For any relative-interior point y of F, which is a strictly positive convex combination of all its vertices,

```
sum_{e in J} y_e < 2 dim F.                 (1)
```

At a vertex the set of varying coordinates is empty. A coordinate constant on any face is either 0 or 1, since its vertices are 0/1.

**Iterative rounding.** Keep all row totals active initially, as equalities at their original values. At the current product point y take its minimal face F_j in each column, and D=sum_j dim F_j. If D exceeds the number of active equalities, there is a nonzero direction in the product affine direction space annihilating the active row equations. Move along that direction to the boundary of the product face; at least one minimal face dimension strictly drops. This preserves all previously fixed coordinates. If 0<D<=number of active rows, sum the potential downward losses of active rows, counting only coordinates varying in their current faces. Every item is counted at most once, so by (1) the sum is strictly below 2D. Some active row has potential loss strictly below two. Drop its equality. The row's total at that moment is its original E_i, and its future loss is at most the sum of its currently varying coordinates: all other coordinates are fixed forever, and varying coordinates cannot go below zero. Thus its eventual count exceeds E_i-2. Repeat, always staying in the current product faces. Each boundary move decreases D; each dropped equation decreases the active count. Termination yields integral choices. Rows never dropped keep their original totals. This proves the lemma; it uses only finite-dimensional polytope geometry, not an algorithmic numerical assumption.

The lemma is one-sided: no upper discrepancy claim is used. It also permits ignoring some items without changing the exact-weight feasibility of a column. This latter feature is essential below.

## 2. Fractional availability in the residual block

Partition columns into B (the b positive template positions) and C (the n-b negative template positions). Work first with the h residual rows. In B, declare every positive item available, no zero available, and do not allow negative changes. A residual B column with p positives, q negatives, z zeros has q+2z congruent to 2 mod 3, since its full column sum is 2. Hence its starting weighted mass 2P+N=2p+q<=2h-2. Flipping any of its +1 entries to -2 preserves this quantity.

In C, a residual column has p+2z congruent to 1 mod 3. Assign weight one to each positive position and weight two to each zero, and set H=(p+2z+2)/3. We choose availability sets of exact weight H. Every negative position can freely change from -1 to +2. From the available positive/zero positions we may use an arbitrary subset: positive changes +1->-2, zero changes 0->-3 or 0->+3. For any such choices the residual weighted mass is bounded by

```
P+2N <= p+2q+3H = 2h+2,                   (2)
```

because a positive flip increases that weighted mass by 3, a zero flip by at most 6, and a negative flip preserves it.

We use a symmetric fractional availability with expected positive count p/3+2/3 if p>0, and expected zero count at least z/3. Here is an explicit probability distribution on exact-weight choices. Write z=3t+r.

* r=0: p=3s+1. Select s+1 positives and t zeros uniformly within their types.
* r=1: p=3s+2. With probabilities 2/3 and 1/3 select respectively (s+2,t) or (s,t+1) positives and zeros, uniformly.
* r=2,p>0: p=3s, s>=1. With probabilities 1/3 and 2/3 select respectively (s+2,t) or (s,t+1), uniformly.
* r=2,p=0: select t+1 zeros uniformly.

These counts are all feasible and of weight H. Every positive marginal is at least 1/3+2/(3h); every zero marginal at least 1/3. In B every positive marginal is one, also at least 1/3+2/(3h).

## 3. One row constraint suffices: truncate zero eligibility

For each residual row let p,q,z be its total positive, negative and zero counts (now over all n columns), and write z_C, q_C for counts in C and z_B,q_B for counts in B. Set

```
d=(p-q+4)/3,        L=(q+2z-2)/3.
```

Both are integers, and L>=0 by the residue equation q+2z congruent to 2 mod 3.

If d>0, designate exactly min(z_C,L) of its C zero positions as *eligible* for its rounding row constraint, arbitrarily, and designate all its positive positions. If d<=0, designate only its C zero positions. These are disjoint row constraints on the item coordinates, with each item designated to at most one constraint. Apply the lemma to the C column polytopes, ignoring all undesignated items. B positive positions are fixed, and their contribution to the row totals can simply be added. In particular every d>0 row has available designated count strictly greater than

```
E - 2,    where E >= (p+2p/h+min(z_C,L))/3.       (3)
```

For d<=0, the available C zero count is strictly greater than z_C/3-2. We check that (3) guarantees at least d designated positions whenever d>0. Since h>=3, n=p+q+z, and z_C>=max(0,z-b),

```
2p/h+q+max(0,z-b)
 = 2n/h +(1-2/h)q+max(0,z-b)-2z/h
 >= 2(n-b)/h.                              (4)
```

The last inequality follows by minimizing the z-expression at z=b, as its slope is -2/h before b and 1-2/h after b. For the other branch of the minimum,

```
2p/h+q+L = 2n/h +(4/3-2/h)q+(2/3-2/h)z-2/3.
```

If z>=1, the final three terms are at least -2/h because both coefficients are nonnegative. If z=0, then q>=2 (q congruent to 2 mod 3), and they are at least 2-4/h>=0. As b>=1, in either case this expression is at least 2(n-b)/h. Combining both branches and the theorem's first hypothesis gives

```
2p/h+q+min(z_C,L) >= 2(n-b)/h >= 7.
```

Thus E-d>=1 in (3). The available designated count is an integer strictly above d-1, hence at least d. Choose any d such available positions, with a positives and v zeros, a+v=d. Change a positives down and v zeros down. Since there are at most L designated zeros in the row, v<=L. The row sum becomes -4, and its positive mass is

```
P=p-a=p-d+v<=p-d+L=2k-2.                   (5)
```

If d<=0, choose f=min(q_C,-d) negative flips up and u=-d-f zero flips up. For u>0, the formula u=(q_B-p-2q_C-4)/3 holds. There are enough available C zeros: using 2q_B+z_B<=2b,

```
z_C/3-u = (n-2q_B+q_C-z_B+4)/3 >= (n-2b+4)/3 >= 1.
```

The second hypothesis implies b<=n/3 for h>=3, so the last bound holds. Since the integer available zero count is strictly above z_C/3-2, it is at least u. This row's sum is -4 and positive mass P=p+2f+3u=(p+2q-8)/3+u. If u=0 this is at most 2k-2; if u>0 then u<=(b-4)/3 and p+q<=2b-4, hence z>=n-2b+4>=b+4. In particular u<=(p+2z+2)/3, again giving P<=2k-2.

All chosen corrections are among the allowed subsets, so the column bounds established in Section 2 remain valid. No joint row discrepancy on two different counts is needed: the cap L was imposed by eligibility, not by an additional rounding equality.

## 4. Fill the repeated full rows

Let R_j be the integer sum of the residual entries after these corrections. In B choose exactly a_j=(g+R_j+4)/3 of the g template positives to flip down; in C choose exactly f_j=(g-4-R_j)/3 of the template negatives to flip up. The counts are integers by column residues. We verify their ranges without the previous assumption g>=3h+4.

The first hypothesis yields g>=5h/2+b. On B, -2h<=R_j<=h, so 0<=a_j<=g. On C, (2) gives -(h+1)<=R_j<=2h+2, which implies f_j<=g. For the lower bound f_j>=0, if b<=4 then u=0 in every residual row, so no residual entry exceeds 2 and R_j<=2h. Since g>=5h/2+b and h>=3, g-1>2h. If b>=7 then g-1>2h+2. In either case R_j<g-1; as R_j congruent to g-4 modulo 3, this gives R_j<=g-4. Thus both families of counts are in [0,g].

The completed column sum is -4. On B, its negative mass N satisfies 3N=2g+2P_res+N_res+8<=2n+6, by the B weighted bound, hence P=N-4<=2k-2. On C, its positive mass satisfies 3P=2g+P_res+2N_res-8<=2n-6, by (2), again giving P<=2k-2.

The total B flips satisfy sum_B a_j<=b(g+h+4)/3<=g(l+1), using the second hypothesis. Since every residual row and every completed column has sum -4, the required template totals satisfy sum_C f_j-sum_B a_j=g(k-2l-2). Within each block, allocate the requested column flips to cyclic consecutive slots of the g row indices, continuing from the previous column's ending slot. Every column count is respected and all row degrees differ by at most one. Sort the two degree lists and identify their row indices. Because the totals differ by an integer multiple of g, paired degrees satisfy f_i-a_i=k-2l-2. Therefore every template row sums to -4 and has positive mass b-a_i+2f_i=2k-l-3+a_i<=2k-2, using a_i<=l+1.

This completes the integral lift. Its negative masses are exactly four more than positive masses. Add the same nonnegative integer transportation matrix to the positive and negative parts, filling row and column deficits to regular degrees 2k-2 and 2k+2. The deficits agree on the two parts and have equal total over rows and columns. By integral bipartite regular decomposition each part is a sum of the respective number of permutation matrices. Reducing the signed decomposition modulo 3 yields at most 4k terms. This proves the theorem.

## 5. Scope and reproducibility

This proof advances only the remaining exact nonzero diameter companion. The original Myerson upper-bound candidate and its two mathematical reviews are unaffected. The unrestricted gap at n=3k>=12 remains open, including templates outside the new inequalities. No verified-original-count increment is claimed. The fixed-weight rounding lemma above is proved here; no exhaustive external novelty claim is made.

[Constructive diagnostic](../sims/fixed_weight_polytope_agent71.py) enumerates all exact-weight configurations in each column, solves LPs with random objectives in the original coordinate space, fixes integral coordinates and drops active row totals with potential loss <2. The LP is only an aid to find a rounding, not a proof premise. Each final exact-weight choice, congruence, line sum and positive mass is checked with integer arithmetic. Local runs: 100 cases at seed 711207 and 400 at seed 711208, both max h=12, all 500 outside the previous linear-height sufficient condition. Largest n=75, max h/n=5/18, at most three rounding rounds. A larger-height stress run timed out during configuration enumeration; this does not bear on the analytic proof.
