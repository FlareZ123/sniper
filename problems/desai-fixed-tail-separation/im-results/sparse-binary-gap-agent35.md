# Uniform transformed-degree bound and sparse binary-gap exclusion

Agent 35, 2026-12-09. Author-level mathematical result, independent review and external priority pending. Builds on [the binary residue formula](binary-gap-residue-agent35.md) and [the complete offset-two comparison](binary-offset-two-complete-agent35.md). No new original-problem count.

## Theorems

For any odd single-moment collision in the necessary residual-triple family

    alpha=(L,L+1,L+E+3), beta=(L+2,L+2,L+E),
    E>=8 even, L>E+4,

with arbitrary common multiset rho, write C=sum rho and h=sum_{rho}(l-lowbit(l))=deg R_rho. Then necessarily

    C+2E+6 < (L+1)/50,
    h+E+1 < 2(L+1)/2^E.                                      (T)

These are uniform finite-parameter inequalities, not asymptotic statements. In particular no bounded support, mass, or relation between E and L beyond the hypotheses is imposed.

Consequently, let P=2^a, n=P-L-1, and suppose 1<=n<P/2, n & (2n)=0 (no adjacent set bits). Write n=2^b m with m odd, k=a-b>=2. Then there is no collision for ANY common tail whenever

    E >= max(8,k+1), E even.

Together with the earlier results this strengthens the power-gap theorem in two ways: arbitrary no-adjacent-one high patterns m replace the single power m=1, and the large-offset threshold improves from 2k+2 to k+1 (with a uniform minimum E=8). For example m=5 gives minima L=11*2^b-1 at k=4 and L=27*2^b-1 at k=5; m=9,17,21 give further families. For fixed k the number of admissible odd high patterns below 2^(k-1) is Fibonacci F_(k-1), with F_1=F_2=1. All are excluded in the stated offset range.

## 1. Sharpen the beta upper bound

Use the notation of A71's [weighted adjacent recurrence](weighted-residual-triples-agent71.md): N=3L+E+4, W=y T_rho, delta=(-1)^(L+1),

    H_s=u^(N-s)v^s+delta*u^s v^(N-s),
    G_s=integral_0^1 W H_s dy, R_j=G_(L+j)/G_L,
    B_s=u^(N-s)v^(s+1)-delta*u^(s+1)v^(N-s).

At a collision, 1=R_1+2R_2+R_E+R_(E+3), and

    (E+3+C/2)/(2(L+1)+E+3+C/2) < R_E+R_(E+3) < eta_E,
    eta_E=(152/125)*(3/5)^E.

In particular L+1>(E+3)(1-eta_E)/(2eta_E). For E>=8 the right side increases with E; its value at E=8 exceeds 263 by exact comparison (eta_8=997272/48828125). Thus L>=263. Also (5E+7)eta_E<1 for all E>=8: the base E=8 is 46871784<48828125 and increasing E by one multiplies the product by (3/5)*(5E+12)/(5E+7)<1. It follows that

    L > (E+3)(5E+6)/2-1 > 9(E+3)(E+2)/4,

the final difference positive at E>=8 since (E+3)(E-6)>4.

By A71's unweighted beta-product bound,

    R_j <= product_{i=1}^j (L+i)/(2L+E+5-i).

For j<=E+3 the log of the ratio as a function of i is concave, because its denominator exceeds its numerator (L>E+4). Jensen at the midpoint gives

    R_j <= [(L+(j+1)/2)/(2L+E+5-(j+1)/2)]^j
        <= 2^(-j)*(1+(E+2)/(4L))^j.

The second inequality follows by subtracting one from twice the ratio inside brackets; the added numerator is at most (E+2)/2 and denominator at least 2L. The elementary binomial bound (1+x)^j <= 1/(1-jx) for 0<=jx<1 follows by bounding binomial coefficients by j^i. By the length bound above, j(E+2)/(4L)<1/9. Consequently

    R_E+R_(E+3) <= xi_E = 81/(64*2^E) <= 81/16384.

Substituting this into the necessary adjacent inequality yields

    C+2E+6 < 4(L+1)*xi_E/(1-xi_E)
            <= (324/16303)*(L+1) < (L+1)/50.

This is the first inequality of (T).

## 2. Uniform adjacent transformed-degree tilt

The global derivative comparison from the offset-two proof (valid for every cycle length, not only that family) implies

    W'/W >= h*m(t)/(1+y), t=v/u,
    m(t)=1 for 0<=t<=1/2,
    m(t)=(3/2)*(1-t^2)/(1+t^3) for 1/2<=t<=1.

Here 0<=m<=1, and m(t)>=1-3(t-1/2)_+. For t>=1/2 the latter follows on multiplying by 2(1+t^3) from

    6t^4-5t^3-3t^2+6t-2=(t+1)(2t-1)(3t^2-4t+2)>=0,

since the quadratic is positive. For either s=L or s=L+1, put A=N-2s. Pointwise

    2 B_s/((1+y)H_(s+1))=(1-delta*t^(A-1))/(1+delta*t^(A-2))
                         >= 1-2*t^(A-2).

For delta=-1 the ratio is >=1; for delta=+1 this follows directly from t<=1. Multiplying by m and using 0<=m<=1, integration against the positive probability density proportional to W H_(s+1) gives

    2 integral W' B_s/G_(s+1)
      >= h*(1-3 E[(t-1/2)_+]-2 E[t^(A-2)]).                  (1)

We bound the two expectations uniformly over all tails. The weight W is increasing on [0,1] (its coefficients are nonnegative), and for delta=-1 the ratio H^-/H^+=(1-t^(A-2))/(1+t^(A-2)) is also increasing in y. Thus either weighted folded distribution is an increasing likelihood tilt of the unweighted plus distribution. By the covariance inequality, expectations of increasing functions of t (decreasing in y) are at most their unweighted-plus expectations.

For that unweighted plus distribution, t has the law min(T,1/T), where T=V/(1-V) and V is beta with parameters a=s+2, b=N-s. This is obtained simply by reflecting the full interval [-1,1] for the density u^(N-s-1)v^(s+1). The beta-prime mean and variance are

    mu=a/(b-1) <= 1/2,
    sigma^2=a(a+b-1)/((b-1)^2*(b-2)) <= 1/(2L).

For the first bound use E>=4 and s<=L+1. For the second, the expression is at most

    (L+3)*(3L+E+5)/((2L+E+2)^2*(2L+E+1)),

which decreases with E (the numerator divided by the last denominator decreases, and the squared denominator increases). At E=4 it is bounded by 3(L+3)^2/(8L^3)<=1/(2L) for L>=20. These are exact scalar inequalities.

Because t<=T, E[(t-1/2)_+] <= E[(T-mu)_+] <= sigma/2; the last factor 1/2 follows from the zero mean of T-mu and Cauchy-Schwarz. Also

    E[t^(A-2)] <= (3/4)^(A-2)+Pr(T>3/4)
               <= (3/4)^L+16*sigma^2
               <= (3/4)^L+8/L,

using Chebyshev and A-2>=L. Hence the total subtracted in (1) is at most

    3/(2 sqrt(2L))+2*(3/4)^L+16/L
       < 1/15+1/1000+1/16 = 781/6000 < 2/15

for L>=263 (indeed L>=256 suffices). The scalar endpoint and reflection bounds are kernel checked. Therefore A71's integration by parts identity (N-s)G_(s+1)=(s+1)G_s-2 integral W'B_s strengthens to

    G_(s+1)/G_s <= (s+1)/(N-s+(13/15)h),     s=L,L+1.      (2)

This is a nonasymptotic transformed-degree tilt, valid for either residual sign, with no tail-size assumption.

## 3. Finish the transformed-degree bound

Write x=L+1 and B=E+(13/15)h. Applying (2) twice,

    1-R_1-2R_2 >= (B+1)(3x+B+2)/((2x+B+1)(2x+B+2)).

This is just the exact numerator of one minus the two adjacent-ratio upper bounds. By Section 1, B<=E+C<x/50, so (3x+B+2)/(2x+B+1)>=149/100. At a collision the left side equals R_E+R_(E+3)<=xi_E. Solving,

    B+1 <= xi_E*(2x+1)/(149/100-xi_E).

Since h+E+1 <= (15/13)(B+1), x>=264 and xi_E<=81/16384, it follows that

    h+E+1 <= (171396000/86983897)*x/2^E < 2x/2^E.

The rational coefficient is exactly (15/13)*(81/64)*(529/264)/(149/100-81/16384). This proves (T) uniformly.

## 4. Sparse gap arithmetic

Let n=P-L-1, d=n+1, q=2^b=lowbit(n) and m=n/q odd. For 0<=j<=q, the no-adjacent-bit condition n & 2n=0 implies

    (n-j) & (2n)=0.

For j=0 this is the hypothesis. For 1<=j<=q write n-j=q(m-1)+(q-j). The low b bits of 2n vanish, and m-1 differs from m only in clearing bit zero, so it remains disjoint from 2m. This entire unbounded bit identity is formalized in Lean, not verified by finite sampling alone.

Suppose E>=max(8,a-b+1) at a hypothetical collision. Since L+1<P=2^(a-b)q, (T) gives E+h+1<q. The total Q degrees are at most (3L+E+C)/2<2P-1 by the first inequality of (T), L<P and E+C<(L+1)/50. Also E+h+4<=q+3<3(n+1)=3d. Thus all hypotheses of the general binary residue formula hold. For A(x)=(1+x)^(E+2)+x^E(1+x+x^2), H=R_rho, write A H=sum c_j x^j. Its degree E+1+h is <=q. Therefore the exact normalized binary difference bit is

    sum_{0<=j<=n, (n-j)&(2n)=0} c_j
       = sum_j c_j = A(1)H(1)=1 (in F2).

This contradicts equality, proving the claimed sparse-gap exclusion.

The number of odd m<2^(k-1) with m&2m=0 is F_(k-1): bit zero is set, the next is clear, and the remaining k-3 bits form an arbitrary binary string with no consecutive ones (for k=2 the sole m is 1). The theorem thus simultaneously covers many infinite residual-minimum families.

## Reproduction and limits

- [Exact Python checker](../sims/check_sparse_gap_agent35.py): 97 midpoint hypotheses, 1,893 rational derivative bounds, 80 direct exact adjacent integrals for arbitrary mixed common tails and both signs, 1,296 whole sparse prefix intervals, 1,126 non-power sparse-gap GF(2) coefficient identities PASS.
- [Lean core](../sims/DesaiSparseGapAgent35.lean): twelve declarations kernel PASS, standard axioms only, including the unbounded bit theorem and scalar margins. The analytic expectation comparison is written mathematics; the full theorem is not Lean formalized.
- E=2,4,6 outside the earlier complete power-gap cases and arbitrary binary patterns with adjacent set bits remain open. No global K=3 resolution or original count increase.
