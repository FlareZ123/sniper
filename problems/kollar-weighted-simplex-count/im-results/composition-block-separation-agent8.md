# Exact separated-block occupancy bounds for the uniform composition problem

Agent 8, 2026-12-01. Analytic partial result for Kollár's weighted simplex minimum, independent review and literature priority pending. The theorem below gives a new unconditional all-dimensional region of the conjectured lower bound, a more general finite-dimensional block certificate, and a counterexample to an overly strong coordinate-deletion induction. It does not settle the unrestricted minimum.

## Composition notation and theorem

Let n>=2, let w_1<=...<=w_n be arbitrary real weights, and let X range over the C_n=binom(2n-1,n-1) nonnegative integer vectors with sum X_i=n. Write A=sum w_i, u_n=1+sum_(j=1)^(n-1) C_j, and let F be the number of these compositions satisfying sum w_i X_i<=A.

Subtract w_1 from all weights. Eliminating X_1 then makes this the degree<=n cutoff form of the weighted-simplex question in dimension n-1 (if some translated weights vanish, the finite closed count is obtained as a weak upper-semicontinuous limit; the lower bounds extend to these boundary weights). The conjectured minimum is u_n.

**Theorem.** Suppose n=r+s with r,s>=1, and
```
(r+1) w_r + (s-1) w_n <= A.                 (1)
```
If r>=3, then F>=u_n, without any dimensional induction hypothesis. For r=2 the conclusion follows if the degree-cutoff conjecture is known in dimension s-1; the actual lower bound is u_n+u_s. For r=1 it follows from the dimension s-1 cutoff with lower bound u_n. Thus, using the existing dimension-eleven certificate, all such weight regions are proved in dimension twelve; the r>=3 region remains proved in every higher dimension.

The condition allows arbitrary internal variation within both blocks. It extends the usual near-equal region (r=1); it is not merely the exactly two-level-weight result.

## Proof of the exact occupancy identity

For t=sum_(i=r+1)^n X_i, the number of compositions with occupancy t is

    M_(r,s)(t)=binom(t+s-1,s-1) binom(n-t+r-1,r-1).

All classes with t<=s-1 satisfy the desired inequality: their worst possible weight is (n-t)w_r+t w_n, which is monotone in t and bounded by (1).

The exact count L_(r,s)=sum_(t=0)^(s-1) M_(r,s)(t) is

    L_(r,s) = C_n/2 - (s/n) C_r C_s.          (2)

To prove this, use stars and bars with n stars and n-1 bars, placing the high block first. The event t<=s-1 means that the s-th bar appears within the first 2s-1 positions. Regard the population of 2n-1 symbols as n-1 stars and n-1 bars with one extra distinguished star. Conditional on the extra star not being in the first 2s-1 positions, the probability of at least s bars is exactly 1/2 by reflection of the odd-size balanced sample. If it is there, the remaining 2s-2 positions are a balanced even-size sample, whose probability of more than half bars equals (1-p)/2 where

    p = binom(n-1,s-1)^2 / binom(2n-2,2s-2).

The unconditional probability is 1/2 - (2s-1)p/[2(2n-1)]. Multiply by C_n and simplify factorials to obtain (2). The same derivation works for s=1 and r=1.

For fixed n, L_(r,n-r) strictly increases with r: the ratio of (s-1) C_(r+1) C_(s-1) to s C_r C_s is

    (s-1)(2r+1) / [(2s-1)(r+1)] < 1

when s>=2. Using C_m/C_(m-1)=4-2/m gives exactly

    L_(1,n-1)=C_(n-1),
    L_(2,n-2)=C_(n-1)+C_(n-2),
    L_(3,n-3)=C_(n-1)+C_(n-2)+2 C_(n-3).

Since u_m<=C_m (u_1=C_1=1 and u_(m+1)=u_m+C_m<=2C_m<=C_(m+1)), the r>=3 statement follows. For r=1,2 add the independent favorable centered compositions at t=s: the two blocks have their own total occupancies r and s, hence at least u_r u_s acceptable choices whenever the lower-dimensional cutoff is known. These classes are disjoint from t<s. Substitution proves the stated bounds, including r=1 and r=2.

## General block occupancy certificate

Partition the ordered coordinates into any p nonempty contiguous blocks I_b with sizes m_b<n. Fix an occupancy vector t_b>=0, sum t_b=n. For each block with t_b=m_b, restrict to its own favorable centered compositions. The number of choices is at least u_(m_b) when its cutoff theorem is known, and their total weight in that block is at most sum_(i in I_b)w_i. For all other blocks permit all binom(t_b+m_b-1,m_b-1) compositions; their weight is at most t_b max_(i in I_b)w_i.

Set
```
H(t) = sum_(b:t_b=m_b) sum_(i in I_b)w_i
       + sum_(b:t_b!=m_b) t_b max_(i in I_b)w_i,
K(t) = product_(b:t_b=m_b) u_(m_b)
       * product_(b:t_b!=m_b) binom(t_b+m_b-1,m_b-1).
```
Then F >= sum_(t:H(t)<=A) K(t). This is an exact lower bound, with no overlapping occupancy classes. For an interval of normalized gap vectors, every H(t)-A is an integer linear form, so the existing capped-simplex extrema give an exact uniform test for inclusion of a class. A heuristic choice of partition affects pruning efficiency only, never correctness. Taking the maximum over partitions remains valid. This gives many exact shortcuts for interval certificates beyond the usual near-equal case.

## Warning about a tempting stronger induction

It would be enough to find a coordinate i such that at least C_(n-1) favorable compositions have X_i!=1, since the slice X_i=1 is a smaller centered composition problem. But this assertion for **every** coordinate is false. At n=5 take w=(-20,-1,0,1,11). The numbers of favorable compositions with X_i!=1 are respectively (34,39,39,39,39), while C_4=35. This is a finite integer counterexample (enumerate all 126 compositions of five into five). One may translate w by 20 to make all weights nonnegative. It does not disprove the conjecture or the version selecting a suitable coordinate, or specifically the maximal-weight coordinate. That version remains unproved here. A fixed globally compatible disjoint pair matching between all low-degree compositions and the upper shell already fails at dimension four; hence that simple pairing is not a proof of the maximal-coordinate induction.

The exact occupancy identity was checked against direct binomial summation for all splits through n=100. No computational assumption enters the analytic theorem.
