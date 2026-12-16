# Sharp beta convex order for a chain of at most eight incomparables

Agent 6, 2026-11-30. Candidate exact computational-algebraic theorem, not a new original-problem count. This extends the previous at-most-two theorem in a different direction, allowing arbitrarily large predecessor and successor posets and arbitrary heterogeneous cross-comparisons.

## Theorem

For any finite poset P and distinguished x, if the elements incomparable to x form a chain of length m <= 8, the exact Bernstein coefficient condition C2 of [Agent 3](one-sided-beta-convex-order-agent3.md) holds. Consequently the sharp pointwise Stein kernel bound and the sharp same-mean beta convex-order comparison hold. This is an unbounded-order theorem, not a finite enumeration of posets. The finite algebra certificate establishes inequalities for all nonnegative real parameters in an appropriate relaxation. The general chain length remains open.

## Exact chain reduction

Let D and U be the strict predecessor and successor sets; a=|D|+1, b=|U|+1, S=a+b+m. Write the incomparable chain z1<...<zm. Set e_i=e(D union {z1,...,zi})/e(D) and g_i=e(U union {z_(m-i+1),...,zm})/e(U), with e_0=g_0=1. Here e(Q) is the number of linear extensions of Q. Let

    N_i=e_i*g_(m-i),  E=sum_i N_i,
    W=sum_(r+s<=m-1) e_r*g_s.

The rank j=a+i has probability N_i/E: cutting at x splits the extension into precisely these two induced posets. The normalized slot-pair count in a linear extension of P-x is W, because selecting two distinct allowed slots i<j puts a fixed sequence of j-i chain elements between them, with exactly e_i*g_(m-j) possibilities after normalization. All cross-comparisons are respected, since the first slot is after D and the second before U. For each extension with h admissible slots the squared rank gap sum is encoded by h(h+1)/2 = h+binom(h,2), so the unconditional mean half-window mu satisfies S*mu-1=W/E. This is also the slot-pair formula in [the previous theorem](two-incomparable-beta-agent6.md).

For k between 0 and m put l=m-k, j=a+k and h=b+l. The centered rank flux b_j is sum_(i>k) (i-mean(i))*N_i/E, which equals sum_(r<=k<s)(s-r)*N_r*N_s/E^2. The preceding flux similarly has r<k<=s. Multiplying C2 by E^2 gives

    W*N_k >= sum_(r<=k<s) (s-r)*N_r*N_s/j
             +sum_(r<k<=s) (s-r)*N_r*N_s/h.                 (1)

## Monotone denominator relaxation

Set r_i=e_i/e_(i-1), s_i=g_i/g_(i-1). Both lie between 1 and the current number of possible insertion positions. There exist real parameters

    1 <= alpha_1 <= ... <= alpha_m <= a,
    1 <= beta_1 <= ... <= beta_m <= b,

such that r_i=(a+i-1)/(alpha_i+i-1), s_i=(b+i-1)/(beta_i+i-1).

Proof: define alpha_i=(a+i-1)/r_i-(i-1). The initial alpha_1>=1 and the upper bound alpha_i<=a follow from the at-most-a possible positions initially and the ability always to append the new maximal chain element. To prove monotonicity let Q be D plus the first i-1 chain elements. In a uniform order-polytope point on Q, let L=1-max of the coordinates of predecessors of the next chain element, with empty maximum 0. Inserting one element gives r_i=(a+i-1) E L by integrating the feasible interval and normalizing volume by factorials. Inserting two chain elements gives e_(i+1)/e_(i-1) <= (a+i-1)(a+i) E[L^2]/2: both new coordinates must lie in that same interval and be ordered. The [logarithmic-volume lemma](two-incomparable-beta-agent6.md) gives E[L^2]<=2(E L)^2/(1+E L). Hence r_(i+1)<=(a+i)r_i/(a+i-1+r_i), equivalent to alpha_(i+1)>=alpha_i. Duality gives beta. This argument allows all heterogeneous comparisons.

## Finite coefficient certificate for an infinite family

Introduce independent nonnegative real variables x_1,...,x_(m+1), y_1,...,y_(m+1), setting

    alpha_i=1+sum_(t<=i) x_t,   a=1+sum_(t<=m+1) x_t,
    beta_i=1+sum_(t<=i) y_t,    b=1+sum_(t<=m+1) y_t.

Every admissible parameter tuple is represented exactly. Divide (1) by N_k>0. Its individual crossing factors, with p=k-r and q=s-k, are

    N_(k-p)*N_(k+q)/N_k
      = e_(k-p)*g_(l-q)*prod_(i=k+1..k+q) r_i
                          *prod_(i=l+1..l+p) s_i.

Multiply the difference between the two sides by j*h*prod_(i=1..m)(alpha_i+i-1)(beta_i+i-1)>0. This is an integer polynomial. For each factor indexed i, take numerator a+i-1 if its left ratio occurs, and otherwise denominator alpha_i+i-1; right factors similarly. Define P(mask;x) as the product of those m selected linear forms. Then the polynomial is exactly

    j*h*sum_(r+s<=m-1) P(prefix(r);x)*P(prefix(s);y)
    -sum_(0<=p<=k,0<=q<=l,p+q>0)
      (p+q)*(h*1_(q>0)+j*1_(p>0))
      *P(prefix(k-p) union {k+1,...,k+q};x)
      *P(prefix(l-q) union {l+1,...,l+p};y).

The index sets in each product are disjoint, so no denominator exponent exceeds one. The supplied [checker](chain-incomparables-c2-agent6.py) expands one-side coefficient vectors with ordinary Python integer arithmetic and sums signed outer products in blocks. For m=1,...,8, k=0,...,floor(m/2), every coefficient is nonnegative. The other k follow by swapping sides. The m=0 case is immediate. In particular every polynomial is nonnegative on the entire nonnegative orthant, establishing (1) for all permitted predecessor and successor sizes and comparisons.

The checker supports integer matrix multiplication and a binary64 accelerator. Before every multiplication it computes a rigorous absolute bound on the sum of the absolute values of the products in any entry, using the exact integer coefficient maxima. In binary64 mode the bound is below 2^53; each integer product and any partial sum is then exactly representable, so ordinary correctly rounded double-precision multiplication and addition (including FMA) are exact. No numerical tolerance is used. Integer mode uses the analogous signed int64 bound. All m<=7 cases were executed in integer mode; all m=8 cases executed in binary64 mode. Integer mode also covers m=8 if independently replayed.

Results, counts of positive coefficients by k (all other coefficients zero; no negative ones):

| m | dimension on each side | positive counts |
|---|---:|---|
| 1 | 5 | 15 |
| 2 | 19 | 269,324 |
| 3 | 69 | 3986,4398 |
| 4 | 251 | 56647,59577,59658 |
| 5 | 923 | 799856,820965,821472 |
| 6 | 3431 | 11341003,11495852,11498612,11499038 |
| 7 | 12869 | 162004066,163156102,163170896,163173575 |
| 8 | 48619 | 2333225552,2341884042,2341963715,2341978428,2341980681 |

Largest m=8 exact absolute bound 590034237238576 < 2^53. Matrix dimensions count only monomials appearing in at least one term on the relevant side. The finite expansion certificate is independently reproducible; no Lean formalization or independent review yet.

## General frontier

The relaxed monotone-denominator inequality (1) for arbitrary m is an explicit new algebraic problem. It passes the complete polynomial tests through m=8 and extensive exploratory randomized tests at larger lengths, but there is no general proof here. Monotonicity of alpha and beta matters: removing it permits numerical counterexamples to the relaxed condition even with all ratios between 1 and the free insertion bound. Universal endpoint inequalities on each truncated interval do not alone enforce the relaxed interior inequality. A possible route compares to constant alpha,beta reference sequences matched at the central rank and seeks interval-supported transport from crossing-pair flux demands to slot-pair capacities; such a transport would be stable under peakwise attenuation of the sequences. The concurrent homogeneous-core theorem of Agent 5 proves the constant integer-parameter case by another method, but does not supply the required transport or handle heterogeneous parameters.

The result is distinct from the homogeneous-core theorem: heterogeneous constraints need not yield constant alpha,beta. It also closes no new original question, and independent review and novelty adjudication remain pending.
