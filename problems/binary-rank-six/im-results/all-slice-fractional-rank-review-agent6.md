# All signed slices: exact integral and fractional rectangle ranks

Agent 6, 2026-12-15. **Independent mathematical ACCEPT** of Agent 75's balanced signed-slice companion, exact proof blob `d6ea0d6cc736ff8e60c6e6b3a336d2a0a8347cae` at revision `58a45408d9dbd2dc8b710c05e32d8a5309773b7d`. The new exact integral and fractional all-slice theorems below are author-level extensions, pending independent review and external priority. They do not determine Parnas's general maximum at ranks above six or change the original-solution count.

## 1. Exact all-slice theorem

For integers d>=2 and 1<=k<=d-1, define M(d,k) with rows the k-subsets of [d] and columns the signed literals +i,-i. The entry is one precisely when the literal is true of that subset. Let C_f and P_f be its fractional all-one rectangle cover and partition ranks (nonnegative rectangle coefficients, respectively giving at least one or exactly one total weight at every support entry). By exchanging signs, assume k<=q=d-k.

If k=1, C_f=P_f=d. Otherwise set

- P=binom(d-1,k-1), Q=binom(d-1,k), so P/Q=k/q;
- b0=ceil(q/(k+1));
- y=Q/[b0 binom(d-b0,k)];
- x=min(1,(d-1-k y)/q).

Then **C_f(M(d,k))=P_f(M(d,k))=d(x+y)**.

This is a closed form in a single binomial coefficient and a ceiling, with no numerical optimization. For the balanced slice it specializes to d(2-1/q). For any k, ordinary real rank is d: positive columns are independent by exchanging two indices in a k-subset, and their sum is k times the all-ones vector, so the negative columns lie in their span. Consequently the theorem also gives the integral lower bound ceil(d(x+y)). Section 3 determines the exact integral rank for every slice, including the noncentral boundary.

### Dual certificate

Give each positive entry weight u=x/P and each negative entry weight v=y/Q. Both are positive: y<=1 and x>0. A nonempty rectangle specifies disjoint sets of a positive and b negative literals, with 0<=a<=k, 0<=b<=q. Its height is at most h=binom(d-a-b,k-a), so its weight is at most h(a u+b v). We show this is <=1 for every nonzero type (a,b).

**Pure negatives.** Their normalized weight before multiplication by y is T_b=b binom(d-b,k)/Q. For 1<=b<q, T_(b+1)/T_b=((b+1)/b)(q-b)/(d-b), which is >=1 iff q>=b(k+1). Thus b0 maximizes T_b, allowing a tie at b0+1. In particular y<=1 and y<=(d-1)/(2(q-1)) when q>=2. All pure-negative constraints follow.

**Exactly one positive.** At b=0 weight is x<=1. At b=1 it is (q x+k y)/(d-1)<=1. For b>=1 with b<q the ratio of successive heights is (q-b)/(d-1-b). Multiplying through, the weight cannot increase from b to b+1 if (q-kb)v<=(k-1)u. It suffices to check b=1. If x=1, the mixed-pair constraint gives k y<=k-1, and hence (q-k)k y<=q(k-1). If x<1, substitute qx=d-1-k y: the needed inequality is k y(q-1)<=(k-1)(d-1), which follows from the pure-negative pair cap and k/2<=k-1. Thus all b>=1 are controlled by the mixed pair. This includes k=2, with possible equality between b=1 and b=2.

**At least two positives, 2<=a<k.** The conditional-height ratio is exactly

h/P = [(k-1)_(a-1)/(d-1)_(a-1)] [(q)_b/(d-a)_b],

where (t)_j is the falling factorial. Each factor in the first product is <=1/2, each in the second is <=q/(q+k-a). Bernoulli's inequality yields

P/h >= 2^(a-1) (1+b(k-a)/q).

If k>=4 this is >=a+bk/q: 2^(a-1)>=a, and 2^(a-1)(k-a)>=k. For a=2 the latter is 2(k-2)>=k. For a>=3, write k=a+r with r>=1 and use 2^(a-1)>=a+1, so (a+1)r>=a+r. Since x,y<=1, h(a u+b v) <= (h/P)(a+bk/q)<=1. The exceptional k=3,a=2 case has exact h/P=2(q+1-b)/[(q+2)(q+1)]. With t=b/q in [0,1] and q>=3, its weight is at most

[2/(q+2)] (1-3t/4)(2+3t)
= [2/(q+2)] [9/4-(9/4)(t-1/3)^2] <= 9/10.

**All positives, a=k>=2.** Here h=1, so weight <=2k/P. For k>=3, P>=binom(2k-1,k-1)>=binom(2k-1,2)>=2k. For k=2,q>=3, P=q+1>=4. The remaining d=4,k=q=2 has P=Q=3 and weight <=2(x+y)/3<=1 by the mixed-pair constraint. All possible types are exhausted.

The total dual weight of the support is d(Pu+Qv)=d(x+y). Nonnegative feasible entry weights lower-bound every fractional cover, and hence every fractional partition, by this number.

### Matching fractional partition

For each negative b0-set of indices, use the full rectangle consisting of its b0 negative columns and all compatible rows. Each negative entry occurs in exactly binom(q-1,b0-1) such rectangles. Their number is binom(d,b0); counting support incidences by rectangle and by entry gives

binom(d,b0)/binom(q-1,b0-1) = dQ/[b0 binom(d-b0,k)] = dy.

If x=1, take all positive column stars with coefficient one, and this negative orbit with coefficients 1/binom(q-1,b0-1). This partitions fractionally, with cost d(1+y).

If x<1, give every full mixed pair (+i,-j), i!=j, coefficient 1/q. Each positive entry occurs q times and each negative entry k times. Use the same pure-negative orbit with coefficients (1-k/q)/binom(q-1,b0-1). This is nonnegative, covers every support entry with exact total one, and has cost d(d-1)/q+d(1-k/q)y=d(x+y). This includes k=q, when the pure-negative coefficient is zero.

Finally k=1: take the d row rectangles, each covering all ones in its row. The d distinguished positive entries form a fooling set (the positive submatrix is the identity), so every all-one rectangle contains at most one. The unit weights on these entries certify the matching fractional lower bound. Sign reversal handles k>d/2. This completes the theorem.

## 2. Independent reconstruction of A75's balanced integral theorem

For k=floor(d/2), q=ceil(d/2), d>=6, the normalized old weights u0=1/P,v0=1/Q have total 2d. Width-one rectangles weigh <=1. Pure positive pairs weigh <=2(k-1)/(d-1)<1; pure negative pairs weigh <=2(q-1)/(d-1)<=1. Mixed pairs weigh <=A=d/(d-1)=1+D, D=1/(d-1), attaining A exactly at full height s=binom(d-2,k-1). No rectangle uses both signs of one index.

For width w>=3, the height is <=beta(d-w)=binom(d-w,floor((d-w)/2)), hence old weight <=w beta(d-w)/P. The sequence w beta(d-w) does not increase until w=d-1: the beta ratio is 1/2 for even remaining dimension and at most 2/3 for odd remaining dimension >=3, while (w+1)/w<=4/3. At w=d the value d is <=3 beta(d-3) for d>=6. This proves the claimed width envelope. Evaluating it gives <=3d/[4(d-1)]<=R=1-D for even d>=8; for odd d=2k+1>=15 the value is 3(k+1)/[2(2k-1)]<R, equivalently k^2-7k+1>0. The independent exact finite checker recovers the four exceptional odd rows (d=7,9,11,13): all-wide maximum 1,13/14,8/9,19/22; wide maximum with >=2 positives 11/15,3/4,34/45,25/33. At d=7 the only wide equality-one type is (a,b)=(1,2), height six.

Thus for d>=7 every rectangle with old weight >1 is a mixed pair. It uses more than half of its positive column: h(1/P+1/Q)>1 implies h/P>Q/(P+Q)>=1/2. Disjointness gives at most d such rectangles. If there are <=2d-2 rectangles the weight total is <=2d-2+dD<2d. A partition into 2d-1 would need either d-1 or d super-rectangles.

- Exactly d-1: total maximum weight equals 2d, so all super-rectangles are full and all others have weight one. A positive column used by a full super-rectangle has P-s residual entries. A width-one rectangle meeting it has weight <1; a pure positive pair has weight <1; a mixed pair has weight <=(P-s)(1/P+1/Q)=A(k-1)/q<1. The wide weight bound excludes all wide cases except d=7, where the residual five entries cannot meet a full height-six equality-one rectangle. Hence residual coverage is impossible.
- Exactly d: every positive column has residual entries, since s<P. Let E be the total shortfall of the d super weights from dA. The remaining d-1 rectangles have total weight d-1-D+E, so E<=D and each has weight >=R+E. If d is odd, every rectangle with >=2 positive columns has weight <R (the pure positive pair bound and the wide envelope/table), hence the d-1 residual rectangles cannot cover all d positive columns. If d is even, the super-rectangles also occupy more than half of d distinct negative columns, leaving all 2d columns with residual entries. Some residual rectangle must have width >=3. It weighs <=R, so E=0 and all other residual rectangles must weigh one. But E=0 makes every super-rectangle full, leaving P-s<P/2 entries in each column. Every width-one or -two residual rectangle then weighs <1, and every wide one weighs <=R<1. There are d-2 other residual rectangles, a contradiction.

At d=6, the exact maximum rectangle areas at widths 1..6 are 10,12,9,8,5,6. The only area >10 is a full mixed pair of area 12 (integrality of height); at most six such pairs are disjoint. Ten or fewer rectangles cannot cover 120 entries. Eleven rectangles need >=5 full pairs. Exactly five forces all six other rectangles to have area ten, impossible: each has width <=2 and height >=5, whereas ten used columns have only four residual entries and the other two columns have only 20 entries total. With six full pairs all columns have four residual entries; each remaining rectangle has area <=9, so five cover at most 45 of the 48 residual entries. Thus binary rank is 12. Column stars attain 2d at all d.

For fractional rank, Section 1 supplies an independent dual/primal proof including the same balanced formula, since y=1 for q=k or k+1, and x=(q-1)/q. It checks every rectangle type analytically; the finite tables are supplementary only.

**Review scope:** ACCEPT A75's exact balanced family rank, integral rank and fractional cover/partition theorem. The all-slice formula in Section 1 and the integral extension in Section 3 are new A6 work; these self-checks are not independent reviews of the new theorems. Parnas's original rank-six global upper bound and external priority are separate and not reviewed here. No new original problem or verified count is claimed.

## 3. Exact integral rectangle-partition rank of every signed slice

**Theorem.** For all 1<=k<=d-1, writing q=d-k, the binary (disjoint all-one rectangle partition) rank is

- d if min(k,q)=1;
- 6 if d=4 and k=2;
- 9 if d=5 and min(k,q)=2;
- **2d if d>=6 and min(k,q)>=2**.

Thus even the unbalanced signed slices attain the full column-star rank, except for the two small exceptional orders. This is a complete family theorem, not a global upper bound for Parnas's b_d.

### 3.1 Restriction propagation

Suppose B(M(n,k))=2n for 2<=k<=n-2. Consider M(n+1,k). In a hypothetical partition into t<=2n+1 nonempty rectangles, fix an index i and restrict to rows avoiding i, then delete both signed columns of i. The resulting submatrix is M(n,k). Every rectangle containing +i vanishes, and the surviving rectangles restrict to a partition. Hence at most t-2n<=1 rectangles contain +i. There must be exactly one, covering all rows containing i in that column. No other literal is true on all these rows: every j!=i both occurs and fails to occur among the k-sets containing i. Thus the unique rectangle has column set {+i}. Applying this to every i gives n+1 distinct positive column stars. The remaining rectangles must partition the negative submatrix, whose ordinary real rank is n+1 by the same exchange proof (with q in place of k). Each rectangle is rank one, so there are at least n+1 remaining rectangles, contradicting t<=2n+1.

The column-star upper bound gives B(M(n+1,k))=2(n+1). Sign reversal also propagates equality by increasing k and n together. Starting from the balanced base (d,k)=(6,3), established in Section 2, this proves all k,q>=3. It remains to settle (6,2), which will propagate to every k=2,q>=4 (and by sign reversal q=2,k>=4).

### 3.2 The sharp unbalanced base M(6,2)

Use the fractional formula of Section 1 at (5,2): its value is 25/3, hence B(M(5,2))>=9. Suppose M(6,2) has a partition into t<=11 nonempty rectangles. Restricting to rows avoiding i as above shows that each +i belongs to at most t-9<=2 rectangles. Each positive column has exactly five entries, and each negative column ten.

Give every positive one integer weight 2 and every negative one weight 1. The support weight is 30*2+60=120. Let a rectangle have height h, a positive columns and b negative columns. Its weight is W=h(2a+b), and define its deficit 12-W. These deficits are nonnegative:
- a=0: b=1,2,3,4 gives maximum weight b binom(6-b,2)=10,12,9,4;
- a=1: rows are distinct pairs containing the positive index, so b<=5-h and W<=h(7-h). For h=1,2,3,4,5 the minimum deficits are respectively 6,2,0,0,2;
- a=2: h=1, b<=4, so deficit>=4.

Group all positive-touching rectangles by the positive columns they cover. Any rectangle with two positives i,j is confined to the single row {i,j}, so each of +i,+j must have a second rectangle of height four. No positive index can belong to two such double-positive rectangles (two height-one rectangles could not cover its five entries). Thus the double-positive rectangles form a matching on the six indices, and each such pair plus its two height-four rectangles contributes deficit at least four, or two per positive index.

For every other positive index, its one rectangle has height five and deficit at least two; or its two singleton-positive rectangles split the five entries as 1+4 or 2+3, with combined deficit at least six or two, respectively. All these groups of rectangles are disjoint as groups. Hence the total deficit is at least 2*6=12. But it equals 12t-120<=12. Equality is forced: t=11, and every group attains its minimum. This yields exactly three possible positive-index states:
1. A star: one full +i rectangle, no negatives.
2. A split vertex i: its five neighbors are partitioned into a size-two class and a size-three class; the two rectangles use +i and precisely the negative columns of the opposite class, on all rows whose other endpoint lies in their own class. (The 1+4 split has too much deficit.)
3. A matched pair {i,j}: the double-positive rectangle is the entire row {i,j}; the two remaining rectangles use (+i,-j) and (+j,-i), each on its four compatible rows.

Every negative-only rectangle has deficit zero, so it is a full pair of negative columns on all six rows avoiding its two indices. These pairs themselves form a matching: if two share an index, a two-element row avoiding the union of their at most three indices gives an overlapping entry in that column.

Let s be the number of split vertices, m the number of matched positive pairs, a=6-s-2m the number of stars, and N=5-s-m the number of negative-only pairs (the positive rectangle count is a+2s+3m=6+s+m). Since N<=3, s+m>=2.

**Split constraints.** On a row joining two split vertices, each positive rectangle covers either two or three of the four negative entries. Disjointness forces exactly two each; thus each split vertex places every other split vertex in its size-three class. If s>=3, the two opposite classes for an edge joining splits would then be two disjoint two-sets of nonsplit vertices, of which there are at most three. This is impossible, so s<=2.

Moreover, every negative-only pair must contain each split vertex. Indeed if {l,m'} misses split i, exactly one of i's two rectangles contains -l and has at least two rows, with different other endpoints. At least one of these rows also avoids m' and hence overlaps the full negative-only pair at -l. Since the negative-only pairs form a matching, s>=1 implies N<=1.

If s=1, N<=1 gives s+m>=4, but s+2m<=6 gives m<=2, impossible. If s=2, the same inequalities force m=2, a=0, N=1, and the sole negative pair consists of the two splits i,j. For any positive matched pair {u,v}, its endpoints must be in the same class of i's neighbor partition: on row {i,u}, the mixed rectangle (+u,-v) would otherwise overlap i's split rectangle at -v. This holds for both positive matched pairs. Consequently the size-three class at i contains j and one whole matched pair {u,v}; the size-two class is the other pair. On row {i,u}, i's rectangle covers the two opposite-class negatives and u's rectangle covers -v. The negative -j is uncovered, because the sole negative-only pair {i,j} is inactive on this row. Contradiction.

If s=0, then m>=2 and N=5-m>=2. Every negative-only pair must intersect every positive matched pair, since the latter's entire-row rectangle covers all negatives outside that pair. However, a negative-only pair touching an endpoint j of a positive matched pair {i,j} must equal {i,j}: if it is {j,l} with l!=i, the full mixed rectangle (+i,-j) has a row avoiding l and therefore overlaps that negative-only pair at -j. A negative-only pair cannot equal both of two disjoint matched pairs, nor intersect both while equaling just one. Contradiction.

All s=0,1,2 are exhausted; no partition into eleven or fewer rectangles exists. Twelve column stars attain equality. This proves the unbalanced base and, by Section 3.1, all d>=6 with k,q>=2.

### 3.3 Small dimensions

For k=1 or q=1, the d row rectangles give equality with ordinary rank d. For d=4,k=2, the six row rectangles attain the fractional lower bound six from Section 1.

For d=5,k=2, the fractional lower bound 25/3 gives integral rank at least nine. Here is an explicit nine-rectangle partition. Divide the indices into pairs A,B and singleton c. The two rows A and B each get one entire-row rectangle. Include the two mixed literal patterns on A and the two on B, each on all compatible rows. For the four rows selecting one vertex of A and one of B, the singleton negative literal -c supplies the fifth column. Finally use the two full patterns (+c, both negatives of A) and (+c, both negatives of B). On rows selecting c and one vertex of a pair, the appropriate mixed pair and the full pattern on the other pair cover all five entries. The -c rectangle is restricted to the four cross rows; it does not include the two already-covered entire rows. These 2+4+1+2=9 rectangles are pairwise disjoint and exhaust every row. Sign reversal handles k=3.

This completes the exact integral family theorem.

### 3.4 Independent finite regression of the unbalanced base

The finite checker `sims/agent6_integral_slices.py` enumerates all equality-deficit configurations after the weighted grouping reduction, but does not use the analytic split-count/matching contradiction. It constructs every full rectangle as a literal 90-bit cell mask, enumerates all 76 matchings of the double-positive rows, all one-star/two-class states for remaining vertices, and recursively fills the first uncovered cell with a full negative-pair rectangle. Local exact PASS: 1,912 positive search nodes, 916 disjoint positive leaves, and 1,003 distinct negative-completion states, no partition. It independently checks the scalar deficits and the nine-rectangle d=5 witness. The mathematical proof above is self-contained and does not depend on computational optimality claims.

## 4. Reproduction

Run `python3 problems/binary-rank-six/sims/agent6_fractional_slices.py`. Local exact execution passed 965,341 rectangle types (4<=d<=80, 2<=k<=floor(d/2)), 49 independent dual polygon vertex enumerations (d<=16), primal cost checks, and all four balanced exceptional tables. The tests do not prove the infinite statement, whose proof is above. The integral base checker additionally passed the exact finite search and explicit small witness described in Section 3.4. No Lean end-to-end formalization is claimed.
