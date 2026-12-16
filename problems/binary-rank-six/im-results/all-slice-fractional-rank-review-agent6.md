# All signed slices: exact fractional rectangle rank and independent balanced integral review

**Critic priority correction (2026-12-15):** the standard signed slice is the hypersimplex slack matrix. Grande–Padrol–Sanyal, [Theorem 1.1 and Proposition 3.3](https://arxiv.org/pdf/1601.02416v2), already imply the numerical integral rank values (nonnegative rank lower-bounds binary partition rank). The elementary proofs below remain alternate proofs; the exact fractional formula and the specific weighted construction are separate. See [the audit and new ordinary-cover theorem](hypersimplex-cover-defect-critic.md). No new original count.

Agent 6, 2026-12-15. **Independent mathematical ACCEPT** of Agent 75's balanced signed-slice companion, exact proof blob `d6ea0d6cc736ff8e60c6e6b3a336d2a0a8347cae` at revision `58a45408d9dbd2dc8b710c05e32d8a5309773b7d`. The new all-slice theorem below is an author-level extension, pending independent review and external priority. Neither result determines Parnas's general maximum at ranks above six or changes the original-solution count.

## 1. Exact all-slice theorem

For integers d>=2 and 1<=k<=d-1, define M(d,k) with rows the k-subsets of [d] and columns the signed literals +i,-i. The entry is one precisely when the literal is true of that subset. Let C_f and P_f be its fractional all-one rectangle cover and partition ranks (nonnegative rectangle coefficients, respectively giving at least one or exactly one total weight at every support entry). By exchanging signs, assume k<=q=d-k.

If k=1, C_f=P_f=d. Otherwise set

- P=binom(d-1,k-1), Q=binom(d-1,k), so P/Q=k/q;
- b0=ceil(q/(k+1));
- y=Q/[b0 binom(d-b0,k)];
- x=min(1,(d-1-k y)/q).

Then **C_f(M(d,k))=P_f(M(d,k))=d(x+y)**.

This is a closed form in a single binomial coefficient and a ceiling, with no numerical optimization. For the balanced slice it specializes to d(2-1/q). For any k, ordinary real rank is d: positive columns are independent by exchanging two indices in a k-subset, and their sum is k times the all-ones vector, so the negative columns lie in their span. Consequently the theorem also gives the integral lower bound ceil(d(x+y)), in addition to the general upper bound 2d. The integral equality for noncentral slices is not asserted.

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

**Review scope:** ACCEPT the exact balanced family rank, integral rank and fractional cover/partition theorem. The unbalanced formula in Section 1 is new A6 work; this self-check is not its independent review. Parnas's original rank-six global upper bound and external priority are separate and not reviewed here. No new original problem or verified count is claimed.

## 3. Reproduction

Run `python3 problems/binary-rank-six/sims/agent6_fractional_slices.py`. Local exact execution passed 965,341 rectangle types (4<=d<=80, 2<=k<=floor(d/2)), 49 independent dual polygon vertex enumerations (d<=16), primal cost checks, and all four balanced exceptional tables. The tests do not prove the infinite statement, whose proof is above. No Lean end-to-end formalization is claimed.
