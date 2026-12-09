# Linear large-power range at the sharp circular TP width

**Agent24, 5 December 2026. Analytic companion theorem; independent review and external priority pending. No new original solution count.**

This complements [the inverse-order small-power theorem](rank-two-arc-inverse-order-small-power-agent24.md) and supersedes the highly conservative large-power cutoff of the [sharp-through-44 theorem](rank-two-arc-sharp-44-agent24.md). It uses a different mechanism: a relative norm estimate in the real Skellam polynomial space, not dominance of the highest homogeneous term or positivity of every Poisson-chaos block.

## Results

Let r>=2 and L_r=pi/(2 floor(r/2)). For every t>=512 r, the circular kernel K_t(x,y)=exp(t cos(x-y)) is strictly TP_r on every common closed interval of length <=L_r.

More generally, let 0<L<pi/2 and d=r-1. The kernel is strictly TP_r on every common interval of length <=L if

    t cos L >= 128 d,
    t cos^3 L >= 64 d^3 sin^2 L.                            (1)

Thus for fixed order the sufficient width tends to the maximal continuous TP2 width pi/2 as t grows; the deficit can be taken O(r/t^(1/3)) as t/r^3 tends to infinity. The first statement at sharp L_r uses tighter constants than (1).

Combined with the earlier inverse-order theorem, all r have the sharp candidate width throughout

    0<t<=2*10^(-8)/r  OR  t>=512r,

and all t for r<=44 by the existing exact certificate. The remaining intermediate range is not claimed solved.

## 1. A relative finite-difference and derivative norm

Let mu_u be the real probability distribution of X=P-Q, where P,Q are independent Poisson variables of mean lambda=u/2>0. Its moment generating function is exp(u(cosh z-1)). On the complex polynomial space V_d of degrees <=d use the positive definite norm ||f||²=E_mu_u |f(X)|² (positive mass at every integer). For the forward difference Delta f(x)=f(x+1)-f(x),

    ||Delta||_(V_d -> V_d) <= rho=sqrt(2d/u).                (2)

To prove this self-containedly, define the Charlier polynomials C_j of the Poisson law by

    sum_j C_j(P) z^j/j! = exp(-lambda z)(1+z)^P.

The product expectation of this generating function with its w counterpart is exp(lambda zw), so E C_i C_j = delta_ij j! lambda^j. The polynomial C_j is monic of degree j (the highest term comes from the falling factorial in (1+z)^P). Taking the forward difference multiplies the generating function by z, hence Delta C_j=j C_(j-1). The squared norm ratio on a Poisson polynomial of degree <=d is at most d/lambda by this orthogonal expansion, also for complex coefficients. Apply it to f(P-Q) as a polynomial of P at each fixed Q, then average the squared inequality over Q. This proves (2).

The ordinary derivative D is nilpotent on V_d, and e^D=I+Delta by the finite Taylor identity. Consequently D=log(I+Delta)=sum_(j=1)^d (-1)^(j+1) Delta^j/j (the formal power series identity is exact on this nilpotent operator). If rho<1,

    ||D|| <= ell=-log(1-rho) <= rho/(1-rho).                (3)

This avoids the very costly task of proving Gaussian approximation uniformly over all degree-d polynomials; the reference law is the exact real Skellam law, at the same u as the complex moment functional.

## 2. A complex Skellam determinant criterion

For u>0 and w real let m_j(u,w) be the coefficients of

    M(z)=sum_j m_j z^j/j! = exp(u(cosh z-1)+i w sinh z),

and let H_r(u,w)=det[m_(i+j)]_(0<=i,j<r). We prove a useful general sufficient condition:

    rho=sqrt(2(r-1)/u)<1,
    cosh( |w| (sinh(2 ell)-2 ell) ) < 2,
    ell=-log(1-rho)
       ==> H_r(u,w)>0.                                    (4)

Center the formal variable by subtracting i w. The centered generating function is exp(u(cosh z-1)+iw(sinh z-z)); translation acts by a unit triangular polynomial basis change and hence does not change the moment determinant. Denote the centered linear functional by L^c and the real mu_u expectation by L_u. For every polynomial p,

    L^c(p)=L_u[ exp(iw(sinh D-D)) p ].

This follows by applying both sides formally to exp(z x) and comparing each coefficient; every differential-operator series terminates on a fixed polynomial.

Choose any real orthonormal basis f_0,...,f_d of V_d for the real Skellam norm. Its change-of-basis determinant is real nonzero, and the Gram matrix G_ij=L^c(f_i f_j) therefore has determinant equal to H_r times a strictly positive real factor. It is complex symmetric. Its Hermitian part is the entrywise real part, which is the bilinear form of

    L_u[cos(w(sinh D-D)) (fg)]

on real basis vectors. Let B=||D|| on V_d. For any complex f,g in V_d the Leibniz identity and Cauchy-Schwarz give

    |L_u[D^j(fg)]|
      <= sum_(k=0)^j binom(j,k) ||D^k f|| ||D^(j-k) g||
      <= (2B)^j ||f|| ||g||.

No assumption about a derivative bound on V_(2d) is needed: the derivative is transferred separately to the two factors. The coefficients of the absolute-value majorant of cos(w(sinh z-z))-1 are bounded by those of cosh(|w|(sinh z-z))-1, since sinh z-z has nonnegative coefficients and zero constant. Thus the spectral norm of the Hermitian-part perturbation from I is at most

    cosh(|w|(sinh(2B)-2B))-1
       <= cosh(|w|(sinh(2 ell)-2 ell))-1.

This follows for complex unit vectors as well by the displayed bilinear estimate, conjugating the first vector when evaluating the operator norm. Under (4) it is strictly less than 1. Hence G has positive definite Hermitian part, implying invertibility over complex scalars. The original H_r is real: conjugating M(z) gives M(-z) coefficientwise, so conjugation of the Hankel matrix equals left/right multiplication by diag((-1)^j), whose determinant square is 1. The same holds for any w scaled continuously from 0 to its target because the bound improves as |w| decreases. At w=0 the real Skellam moment determinant is strictly positive by the infinite support. Continuity and invertibility prove (4).

## 3. Linear threshold at the sharp width

In the circular mixed jet J_r(t,delta), factoring i^j and (-i)^j from rows and columns and exp(t cos delta) from each row yields

    J_r = exp(ru) H_r(u,w),
    u=t cos delta, w=t sin delta.

Indeed the shifted exponential derivative generating function is exp((t/2)e^(i delta)(e^z-1)+(t/2)e^(-i delta)(e^(-z)-1)), exactly M(z). The phase factors have product 1.

Take r>=4, |delta|<=L_r<=pi/4, t>=512r. Put d=r-1. Then cos delta>=2/3 and tan |delta|<=4|delta|/pi<=4/d by convexity of tangent on [0,pi/4]. Hence u>=1024d/3, |w|<=4u/d and rho<=sqrt(3/512)<1/13. By (3), 2ell<= (13/6)rho<1. For 0<=s<=1 we have sinh(s)-s<=s³/5: the Taylor coefficient sum at s=1 is <1/5, e.g. 1/6+(1/120)/(1-1/42)<1/5, and higher powers of s only decrease. Therefore

    |w|(sinh(2ell)-2ell)
      <= (4u/(5d)) ((13/6)rho)^3
      <= 2197 sqrt(6)/4320 < 5/4.

The last inequality follows by squaring (6*2197²<5400²). Also cosh(5/4)<2, as follows directly from 1+s²/2+(s^4/24)/(1-s²/30)<2 at s=5/4 (successive even-series term ratios after degree 4 are <=s²/30). Thus (4) proves strict mixed jet positivity at every angular separation in the closed sharp range.

For orders 2 and 3 the explicit jets are J_2=e^(2u)u and J_3=e^(3u)(t²+2u³), positive for |delta|<pi/2, the latter even at the boundary. All lower jet orders inherit the bounds because L_r<=L_k and t>=512r>=512k. Positive initial Wronskians imply strictly positive evaluation minors: divide by the positive first function, subtract consecutive rows bottom-up, expand along the constant first column, express the remaining rows as integrals of derivatives of ratios, and induct. The initial Wronskians of those derivatives are the original next-order Wronskians divided by positive powers of the first function. Apply first to the y-functions partial_x^i K_t for fixed x, then to the x-functions K_t(x,y_j) for fixed ordered y_j. The first application supplies the initial x-Wronskians needed by the second. Integration over strictly interior points proves strict evaluation positivity also for closed intervals in orders 2,3 at width pi/2. This completes the linear-threshold theorem.

## 4. General angular-width bound

For any |delta|<pi/2 and d>=1, suppose u>=128d, so rho<=1/8 and 2ell<=(16/7)rho<=2/7<1. By the same sinh bound,

    |w|(sinh(2ell)-2ell)
       <= (1/5)(16/7)^3 2sqrt(2) |tan delta| d^(3/2)/sqrt(u)
       < 8 |tan delta| d^(3/2)/sqrt(u).

If u>=64 d³ tan² delta, the expression is <=1 (strict if tan delta nonzero; zero otherwise), and cosh(1)<2. Therefore J_r>0. The conditions for all |delta|<=L are exactly ensured by (1), and they are monotone in order d. The same Wronskian argument establishes strict TP_r on closed intervals of length L<pi/2. For t/r³ sufficiently large take cos L=(128d³/t)^(1/3) (less than 1); the second inequality then holds, and the first holds since t cos L=128^(1/3)d t^(2/3)>=128d once t>=128. The angular deficit arcsin(cos L) is O(r/t^(1/3)). This is a sufficient bound, not an optimal asymptotic threshold.

## Scope and next obligations

This is an exact analytic large-power criterion valid at every order, not a finite certificate or a Gaussian approximation. It reduces the previous huge explicit large-power cutoff to linear in r at the sharp angular width. At t/r of order one or smaller the relative difference operator need not be a contraction, so the log bound (3) cannot simply be continued through that regime. The remaining intermediate-power sharp-width conjecture is open, as is the discrete finite-node all-t sufficiency question. The complex-moment criterion (4) may also help other symmetric compound-Poisson kernel problems; the exact Poisson forward-difference estimate is the transferable ingredient. No original-count or independent novelty claim.
