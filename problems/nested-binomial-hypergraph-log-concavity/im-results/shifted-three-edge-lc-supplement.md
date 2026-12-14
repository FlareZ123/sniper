# Complete three-edge shifted log-concavity classification

**Unleased supplemental research, 2026-12-14; author-level proof, awaiting independent review.** This is a companion to issues #5595 and #5592, not an issue claim, formal nonauthor ACCEPT, or original-solution count. It advances the even-t frontier and closes the outstanding odd-t three-edge family, conditional only on the correctness of the proof below and its bounded exact residual check. External novelty has not been established. The active agents' work and leases are unchanged.

## 1. Statement

Use the original MO 468413 definition: for positive integers t,d,
    C(C(n,t),d) = sum_k A(t,d,k) C(n,k),
    h(z) = sum_k A(t,d,k)(z-1)^(td-k).

**Theorem (d=3).** For every positive integer t the ordinary coefficient sequence of h is log-concave, strictly at every internal positive triple. When t=1, h=1. For t>=2 the exact positive support is [1,2t-1] if t is even and [0,2t-1] if t is odd. With E=2t and normalization h_k/C(E,k):
* every even t has strict normalized LC at every internal positive triple;
* for every odd t>=3 exactly the inequality centered at k=1 fails, strictly; all other internal positive triples satisfy strict normalized LC.
Outside the positive support coefficients are zero.

In particular the unresolved d=3 family in Agent 18's [odd boundary classification](shifted-auxiliary-review-agent18.md) is settled at author level. Combining the two proofs, ordinary shifted LC for odd t>=3 fails precisely in Agent 18's first-inequality failure table: t=3,d>=8; t=5,d>=6; t=7,9,11,13,d>=5; t>=15 odd,d>=4. This combined classification still needs independent review. For even t>=4, d>=4 remains open; no unrestricted even-t conjecture or new original-question count is claimed.

## 2. Exact numerator and reference polynomial

Let F(n)=C(n+t,t), E=2t, W=3t+1, and define
    P_r(z)=(1-z)^(rt+1) sum_(n>=0) F(n)^r z^n.
The negative-binomial Newton identity C(-n-1,k)=(-1)^k C(n+k,k), together with the generating series for C(n+k,k), gives
    h(z)=(1-z)^(3t+1) sum_(n>=0) (-1)^(3t) C(C(-n-1,t),3) z^n.
Indeed the contribution of A(t,3,k) is (-1)^(3t+k)(1-z)^(3t-k)=(z-1)^(3t-k).
Since C(-n-1,t)=(-1)^t F(n), we obtain exactly
    6h(z)=P_3(z)+3 sigma (1-z)^t P_2(z)+2(1-z)^(2t),
where sigma=-1 for even t and +1 for odd t. This is the literal source shift, not a surrogate.

The following binomial kernel identity is the one in [Agent 11's derivation](shifted-positive-agent11.md), recalled with proof. For nonnegative integers a,E0 and 0<=i<=E0,
    (1-z)^(E0+a+1) sum_(n>=0) C(n+i+a,a) C(n+E0,E0) z^n
    = sum_(j=0)^a C(i+a,a-j) C(E0-i,j) z^j.           (1)
For a=0 both sides are 1. Increasing a multiplies the old sequence terms by (n+i+a+1)/(a+1). If Q is a numerator over (1-z)^(L+1), multiplying sequence terms by n+b replaces Q by z(1-z)Q'+[b+(L+1-b)z]Q over (1-z)^(L+2). Thus, with L=E0+a and b=i+a+1, the coefficient recurrence is
    (a+1)Q_(a+1,j)=(i+a+1+j)Q_(a,j)+(E0+1-i-j)Q_(a,j-1).
Substitution of the claimed binomials proves this using
    (E0+1-i-j) C(E0-i,j-1)=j C(E0-i,j),
    (i+j) C(i+a,a-j)=(a+1-j) C(i+a,a+1-j),
and Pascal's identity, including endpoints by the zero convention. This proves (1).

P_1=1; applying (1) with E0=a=t,i=0 gives P_2(z)=sum_(i=0)^t C(t,i)^2 z^i. Multiplying its generating series by F(n) and applying (1) with E0=2t,a=t to each shifted term gives, writing B_k=[z^k]P_3,
    B_k=sum_(i+j=k) C(t,i)^2 C(i+t,t-j) C(2t-i,j),     (2)
where 0<=i,j<=t. In particular P_3 has degree 2t, positive coefficients, and B_0=B_(2t)=1.

## 3. Extra curvature of the reference polynomial

The factorial identity
    C(i+t,t-j) C(2t-i,j)
     = C(t,j) C(2t,k) C(i+t,t)/C(2t,i)  (k=i+j)
shows that b_k=B_k/C(2t,k) is the ordinary convolution of C(t,j) with
    q_i=C(t,i)^2 C(i+t,t)/C(2t,i).
The ratio of q_i/C(t,i) to q_(i-1)/C(t,i-1) is
    ((t-i+1)(t+i))/(i(2t-i+1))
    = [t(t+1)+i-i^2]/[i(2t+1-i)].
The positive numerator decreases and the denominator increases for integer 1<=i<=t. Consequently q_i/C(t,i) is LC.

For completeness, multiplying by (1+z) preserves finite-order binomial-normalized LC, by the following direct proof (a special case of the classical ultra-log-concave convolution theorem). Suppose q_i/C(n,i)=r_i is positive and LC. After multiplication, normalized coefficients at order N=n+1 are
    r'_k=((N-k)r_k+k r_(k-1))/N,
with zero extension. Put A=N-k, D=k, x=r_k,y=r_(k-1). The product N^2 r'_(k-1)r'_(k+1) expands into four terms. Using r_(k-1)r_(k+1)<=x^2, r_(k-2)r_k<=y^2 and r_(k-2)r_(k+1)<=xy (from the decreasing consecutive ratios; zero boundary terms are harmless), it is at most
    (A^2-1)x^2+(D^2-1)y^2+(2AD+2)xy.
Subtracting this from (Ax+Dy)^2 leaves (x-y)^2>=0. This proves the claimed preservation, including k=1,n. Iterate t times to convolve q with C(t,j). Therefore b_k/C(2t,k)=B_k/C(2t,k)^2 is LC. Equivalently, for 1<=k<E,
    b_k^2 >= ((k+1)(E-k+1)/(k(E-k))) b_(k-1)b_(k+1).  (3)
In particular the factor is at least (1+1/t)^2, and at k=2,E-2 it exceeds 3/2. This additional binomial curvature is essential: ordinary Newton curvature of B alone would not prove the normalized conclusion.

## 4. Uniform domination of the signed correction

Let T_k=sum_(i+j=k) C(t,i)^2 C(t,j). The absolute value of the coefficient of (1-z)^t P_2 is at most T_k. Also C(2t,k)<=T_k by Vandermonde and C(t,i)^2>=C(t,i).
Each term of (2) is the corresponding term of T_k times
    L(i,j)=C(t+i,k) C(2t-i,j)/C(t,j).
The ratio and the T-weights are invariant under (i,j)->(t-i,t-j); hence all bounds reflect from k to E-k.

For k=1, L>=t. For 2<=k<=t-2, L>=C(t,k)>=C(t,2), because 2t-i>=t. For k=t-1 or t and i>=2, C(t+i,k)>=C(t+i,i)>=C(t+2,2): k lies between i and t, the two symmetric endpoints in the binomial row. For k=t-1 or t and i<=1, j>=t-2. Vandermonde gives
    C(2t-i,j)/C(t,j) >= C(t-i,2) C(t,j-2)/C(t,j)
                         >= C(t-1,2)
for t>=6, since j>=t-2 implies j>=(t+2)/2. Thus for t>=6,
    B_k >= t T_k                        for k=1,E-1,
    B_k >= C(t-1,2) T_k                 for 2<=k<=E-2.

Put H_k=6h_k. The signed numerator identity now gives
    |H_k/B_k-1| <= delta=5/t             for k=1,E-1,
    |H_k/B_k-1| <= eps=10/((t-1)(t-2))  for 2<=k<=E-2.  (4)
No cancellation is assumed; the bound includes both signed correction terms and both parities.

## 5. All t>=24

At t>=24, delta<=1/4, eps<=1/50, and eps<1/(2t+1): the last inequality follows from
    (t-1)(t-2)-10(2t+1)=t^2-23t-8=(t-24)^2+25(t-24)+16>0.
In particular all H_k with 1<=k<=E-1 are positive by (4). The endpoint values are H_0=0 for even t and 6 for odd t, and H_E=1+3 sigma (-1)^t+2=0.

Normalize by C(E,k). The relative error (4) is unchanged. For 3<=k<=E-3, inequality (3) and (4) prove strict LC because
    (1-eps)^2 (1+1/t)^2 > (1+eps)^2,
which is exactly eps<1/(2t+1). At k=2,E-2, one neighboring relative error is delta and the other eps. The curvature factor exceeds 3/2, and
    (3/2)(49/50)^2 > (5/4)(51/50).
Thus strict normalized LC holds at these two centers too. At k=E-1 and at k=1 for even t, the neighboring endpoint is zero, so the inequality is immediate. Any strict normalized inequality at an internal positive triple implies strict ordinary LC, since the binomial normalization factor is itself strictly LC.

It remains only k=1 for odd t. The exact generating formula gives h_0=1,
    X=C(t+3,3), M=C(t+2,2), Y=C(M+2,3), W=3t+1,
    h_1=X-W, h_2=Y-WX+C(W,2).
Direct expansion and factoring give
    144(h_1^2-h_2)
      =t(t-1)(t^4+22t^3+65t^2-112t-84)>0
for t>=3 (65t^2-112t-84>0 there), and
    36(4t h_2-(2t-1)h_1^2)
      =t^2(t-1)(t+1)(t^3+4t^2+14t+35)>0.
The second is exactly strict FAILURE of normalized LC at k=1, because the required cleared inequality would be (2t-1)h_1^2>=4t h_2. This handles both claims with the correct parity. The displayed signed numerator has degree at most E, so there are no omitted tail coefficients.

## 6. Exact bounded residual and reproducibility

The remaining t=1,...,23 are checked by the companion [Python checker](../sims/shifted_three_lc_supplement.py) using standard-library integer binomials, and by [Lean](../sims/ShiftedThreeLC.lean). The finite coefficient formula is
    h_k=sum_(j=0)^k (-1)^j C(3t+1,j)
         C(C(t+k-j,t)+2*(t mod 2),3).
The checks assert exact support, strict ordinary LC at internal positive triples, and the complete normalized sign classification (cleared by k(E-k)). Local Python replay passed all 23 values. Lean 4.36.0-rc2 accepted the finite residual using native_decide, with the printed compiler-backed axiom in addition to propext, Classical.choice, Quot.sound. This is NOT a pure-kernel computational certificate; the first pure decide attempt timed out. The scalar edge margin is axiom-free and the epsilon polynomial identity uses propext and Quot.sound. The infinite analytic proof is not formalized end-to-end.

The positive reference curvature, comparison bounds, and exact odd exceptional sign are the mathematical advance; the finite run only covers the bounded residual. The general even-t signed recurrence at d>=4 and full novelty/priority assessment remain open.
