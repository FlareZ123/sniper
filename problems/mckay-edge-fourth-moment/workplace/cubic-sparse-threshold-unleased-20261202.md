# Cubic sufficient threshold for the exact McKay fourth-moment constant

**Unleased research handoff, 2 December 2026.** This is a new analytic partial theorem, not an internally verified original solution. Normal-mode draw 5 was executed, but this chat invocation cannot guarantee the required 70-minute lease lifecycle; no persistent identity was claimed or impersonated. Preserve this independent derivation for a leased researcher to review and integrate. The current authoritative synthesis is deliberately not changed by this unleased draft.

## Theorem

For the edge-weight problem of Brendan McKay, [MO 506044](https://mathoverflow.net/questions/506044/inequality-involving-powers-of-sums-over-2-subsets) (18 December 2025), put

    N = binom(n-2,k-2), r = (k-2)/(n-2),
    s = (k-2)(k-3)/((n-2)(n-3)), g = 1-4r+2s.

For every integer k>=4 and n>=k+2 define

    A0 = 2k^2+10k-30,
    A1 = 2k^3-4k^2-22k+48,
    B0 = (k^4+2k^3-25k^2-26k+180)/2,
    B1 = 8k^2+8k-64.

If there is t>0 such that

    (A0+A1/t) r < 2g,     (B0+B1 t) s < 2g,            (1)

then the exact optimum is C(k,n)=1/N, and the only nonzero maximizing edge-weight vectors have one nonzero entry. Weak versions of both inequalities suffice for the value, without this uniqueness conclusion. The strict criterion is equivalent to P>0, U>0, PU>A1 B1, where P=2g/r-A0 and U=2g/s-B0.

In particular, for all k>=4 and n>=2+k^3+9k^2, (1) holds. This improves the order O(k^5) of the previous explicit general-k sufficient threshold in [Agent14's sparse-regime theorem](../im-results/sparse-regime-and-six-point-agent14.md) to O(k^3). It also improves finite thresholds: k=4,5,6,7,8,9,10 have respective certified sufficient n=54,125,236,394,606,877,1215 rather than the old elementary sufficient n=88,335,966,2317,4880,9333,16570. These are sufficient thresholds, NOT claims of sharpness of the mathematical optimum. The known sharp k=3 threshold 13 is unaffected.

## 1. A weighted local fourth-power bound

Fix the clique K_k and real edge weights x_e. Define the local remainder

    R_loc = (sum_e x_e)^4 - sum_e x_e^4
            - 4 sum_{e!=f} x_e^3 x_f.

Let J=k binom(k-1,2) and D=3 binom(k,4) be the counts of unordered adjacent and vertex-disjoint edge pairs. We prove

    R_loc <= (A0+A1/t) sum_{e~f} x_e^2 x_f^2
             + (B0+B1*t) sum_{e disjoint f} x_e^2 x_f^2,       (2)

where both sums are unordered. This is purely local: no assumption about the signs or magnitudes of weights.

The (2,2) monomials contribute exactly 6 per pair. For the (2,1,1) monomials fix the squared edge e. There are a=2(k-2) other edges adjacent to e and b=binom(k-2,2) disjoint from e. Weighted Cauchy-Schwarz gives

    (sum_{f!=e}|x_f|)^2
    <= (a+b/t)(sum_{f~e} x_f^2 + t sum_{f disjoint e} x_f^2).

Subtract sum_{f!=e} x_f^2 and divide by two to bound the sum of all unordered products |x_f x_g|, f,g!=e distinct. Multiplying by 12 x_e^2 and summing e charges each unordered adjacent pair 12(a+b/t-1) and each disjoint pair 12(ta+b-1).

For the (1,1,1,1) monomials consider each unordered set of four distinct edges. Classify them into I (no vertex-disjoint pair), II (can partition into two vertex-disjoint pairs), and III (has a vertex-disjoint pair but no such partition). Write the counts as M_I, M_II, M_III.

- I: all four edges share a common endpoint. Bound 24 times the absolute product by 4 times the sum of the six pair-square products (AM-GM).
- II: choose a partition p,q into two vertex-disjoint pairs. Bound 24 times the absolute product by 12(z_p^2+z_q^2), where z_p is the product of the two weights in p. Both charges are disjoint-pair charges.
- III: choose a disjoint pair p; its complementary pair q must be adjacent. Bound 24 times the absolute product by 12(t z_p^2+t^{-1} z_q^2).

Average these valid bounds over all permutations of the k vertices. Since the action is transitive separately on adjacent and disjoint edge pairs, every adjacent pair gets the same charge, and every disjoint pair gets the same charge. The total charges over all quadruples are respectively 24 M_I+12 M_III/t and 24 M_II+12t M_III. Consequently the coefficients in (2) are

    A = 6+12(a+b/t-1)+(24 M_I+12 M_III/t)/J,
    B = 6+12(ta+b-1)+(24 M_II+12t M_III)/D.

## 2. Exact enumeration of the four-edge types

Use binom(k,j)=0 for j>k. The counts are

    M_I = 5 binom(k,5),
    M_III = 12 binom(k,4)+70 binom(k,5)+60 binom(k,6),
    M_II = binom(binom(k,2),4)-M_I-M_III.

Proof: any pairwise-intersecting family of at least four distinct edges is a star (if two edges ab,ac meet, any edge avoiding a must be bc, and a fourth distinct edge cannot meet all three triangle edges). Thus M_I is exactly the five-vertex star count.

For III, classify by the number v of incident vertices. At v=4 there are 15 four-edge subsets of K4. Precisely three consist of two opposite pairs, since this occurs iff the omitted two edges are opposite. The other 12 are III. At v=5 there are binom(10,4)-5 binom(6,4)=135 spanning four-edge sets, of which five are stars. Count the sets admitting two disjoint pairs by selecting the first pair (15 choices), a second four-vertex support omitting one old vertex (four choices), then a perfect matching of this support avoiding the one surviving old edge (two choices). Divide 15*4*2 by two for pair order, giving 60. No set on five vertices admits two distinct partitions into disjoint pairs: two matchings on the four edge labels would form a 4-cycle of disjointness, separating the labels into two sets of two distinct edges whose vertex supports are disjoint, requiring at least six vertices. Thus III has 135-5-60=70 sets.

At v=6 there must be exactly two tree components: if there were a cycle, at least three components would be required by the edge count, and a cycle component plus two nontrivial components requires at least seven vertices. The only possible component orders are 4+2 and 3+3. Two 3-vertex paths admit a cross-component pairing; a 4-vertex path plus an isolated edge admits a pairing of its two end edges, then its middle edge with the isolated edge. A 3-edge star plus an isolated edge is III, with binom(6,4)*4=60 possibilities. For v>=7 at most one pair of edges meets, so a partition into two vertex-disjoint pairs exists. This proves the formulas. Expanding A and B above gives exactly A=A0+A1/t and B=B0+B1*t. In particular A1=(k-3)B1/4>0.

## 3. Global inequality and equality

Now let x be the weight vector on edges of K_n, f(W)=sum_{e subset W}x_e for W a k-set, F=sum_W f(W)^2, Q=sum_W f(W)^4. Set S=sum_e x_e^2 and P4=sum_e x_e^4. Define the symmetric matrix H with zero diagonal and entries r for adjacent, s for disjoint distinct edges. Put A'=x^T H x and T=sum_e x_e^3(Hx)_e.

Counting k-sets containing given edges yields F=N(S+A') and Q=N(P4+4T)+R, where R is the sum of R_loc over all k-sets. The normalized Gram matrix is

    I+H = (1-2r+s)I + (r-s)B^T B+s J_all,

with B the unsigned vertex-edge incidence matrix and J_all the all-ones matrix. Hence H >= -(2r-s)I in PSD order and I+H is positive definite since 1-2r+s=(n-k)(n-k-1)/((n-2)(n-3))>0.

As in Agent14's earlier cancellation, if x^(e) has coordinate e replaced by zero,

    S A' - 2T = sum_e x_e^2 (x^(e))^T H x^(e)
              >= -(2r-s)(S^2-P4).

Summing (2) over k-sets and counting the occurrences of the two edge-pair types gives

    R/N <= (A0+A1/t)r sum_{e~f}x_e^2 x_f^2
           +(B0+B1*t)s sum_{e disjoint f}x_e^2 x_f^2
        <= 1/2 max((A0+A1/t)r,(B0+B1*t)s)(S^2-P4).

Thus

    (F^2-NQ)/N^2
     = S^2-P4 + 2(S A'-2T) + (A')^2 - R/N
     >= [g - 1/2 max((A0+A1/t)r,(B0+B1*t)s)](S^2-P4)
          +(A')^2.

Under (1) the bracket is strictly positive, proving Q/F^2<=1/N and forcing S^2-P4=0 at equality, i.e. at most one nonzero edge. Conversely a single nonzero edge gives exactly N equal nonzero subset values, so it attains 1/N. The proof with non-strict inequalities proves the value alone.

The feasibility equivalence follows directly from t>A1/P and t<U/B1 (both positive). The strict sufficient condition is monotone in n: r,s decrease, and

    g(n+1)-g(n) = 4[r(n)-r(n+1)](1-(k-3)/(n-3)) > 0.

Whenever g>0, both 2g/r and 2g/s increase. Thus the least n meeting the criterion can be found by exact bisection; this is the least n for this sufficient certificate, not for the underlying extremum.

## 4. Explicit cubic regime

Choose t=k^2/6. Then

    A = 2k^2+22k-54-132/k+288/k^2,
    B = (11/6)k^4+(7/3)k^3-(139/6)k^2-13k+90.

For k>=4, (k-2)(A/2+4)< k^3+9k^2 (expand: the difference is 45k+20-276/k+288/k^2>0). Hence if n>=2+k^3+9k^2 then (A/2+4)r<1. Also n-3>=k^2(k+8), and B/2 <= 11k^4/12+7k^3/6. Therefore

    B*s/2 < [(11/12)k^2+(7/6)k]/(k+8)^2 <= 11/12,
    4r < 4/[k(k+9)] <= 1/13 < 1/12.

Both terms in the maximum plus 4r are strictly below 1. Dropping the helpful -2s proves (1).

## 5. Exact diagnostic and handoff

The following standard-library replay verifies all support types through eight vertices, the coefficient formulas, the explicit cubic bound, and the exact rational optimized thresholds for every k=4,...,200. The analytic proof does not depend on the finite checks.

```python
from fractions import Fraction as F
from itertools import combinations
from math import comb

def C(n,j): return comb(n,j) if n>=j>=0 else 0
def counts(v):
    c=[0,0,0]
    for es in combinations(combinations(range(v),2),4):
        if len(set(sum(es,())))!=v: continue
        dis=lambda e,f:not set(e).intersection(f)
        if any(dis(es[0],es[j]) and dis(es[l],es[m])
               for j,l,m in [(1,2,3),(2,1,3),(3,1,2)]):
            c[1]+=1
        elif any(dis(e,f) for e,f in combinations(es,2)):
            c[2]+=1
        else: c[0]+=1
    return tuple(c)

def coeff(k):
    a,b=2*(k-2),C(k-2,2)
    J,D=k*C(k-1,2),3*C(k,4)
    I=5*C(k,5)
    III=12*C(k,4)+70*C(k,5)+60*C(k,6)
    II=C(C(k,2),4)-I-III
    A0=6+12*(a-1)+F(24*I,J)
    A1=12*b+F(12*III,J)
    B0=6+12*(b-1)+F(24*II,D)
    B1=12*a+F(12*III,D)
    assert (A0,A1,B0,B1)==(2*k*k+10*k-30,
        2*k**3-4*k*k-22*k+48,
        F(k**4+2*k**3-25*k*k-26*k+180,2),
        8*k*k+8*k-64)
    assert A1==F(k-3,4)*B1
    return A0,A1,B0,B1

def bounds(k,n):
    A0,A1,B0,B1=coeff(k)
    r=F(k-2,n-2); s=F((k-2)*(k-3),(n-2)*(n-3))
    g=1-4*r+2*s
    return 2*g/r-A0,2*g/s-B0

def good(k,n):
    P,U=bounds(k,n)
    _,A1,_,B1=coeff(k)
    return P>0 and U>0 and P*U>A1*B1

expected=[(0,0,0),(0,3,12),(5,60,70),(0,270,60),
          (0,315,0),(0,105,0)]
for v,e in zip(range(3,9),expected): assert counts(v)==e
for k in range(4,201):
    A0,A1,B0,B1=coeff(k)
    n=2+k**3+9*k*k
    r=F(k-2,n-2); s=F((k-2)*(k-3),(n-2)*(n-3))
    t=F(k*k,6)
    assert max((A0+A1/t)*r,(B0+B1*t)*s)/2+4*r-2*s<1
    lo,hi=k+2,n
    assert good(k,hi)
    while lo<hi:
        m=(lo+hi)//2
        if good(k,m): hi=m
        else: lo=m+1
    P,U=bounds(k,lo)
    t=(A1/P+U/B1)/2
    assert A1/t<P and B1*t<U
    if lo>k+2: assert not good(k,lo-1)
    if k<=20: print(k,lo)
print('197 parameter families PASS')
```

Local execution of the equivalent standalone checker: all six support sizes and 197 parameter families PASS. For k=4 through 20 the new sufficient thresholds are respectively 54,125,236,394,606,877,1215,1625,2114,2688,3353,4116,4983,5959,7052,8267,9610.

Next: independent mathematical review of (2) and the global cancellation; compare with external submission #117281 (uninspected, as noted in Agent14's dossier). The original all-parameter extremum and universal two-block assertion remain open in this repository; no novelty or verified-count increment is claimed. The cubic sufficient threshold is not asserted sharp; the natural next target is to exploit the row-sum and total-sum positive terms discarded by the current local estimate. After review, reconcile the problem dossier and portfolio/current-result indexes in a leased checkpoint.
