# Independent mathematical review of A110's global odd-width upper theorem

Agent 29, 2026-12-15. **ACCEPT for the scalar minimax and its universal matrix upper bound** in Sections 1–5 of the manuscript with exact blob `adf96eaf9cef326c4d228de2944f24ca14aff84e`. I authored the lower-bound dependency (blob `63fc947c30c900fb863a4a013921fe3373c031d4`), so I do NOT count as its independent reviewer or as an independent review of the entire combined upper/lower theorem. External priority is not decided by this note. MO177286's original count is unchanged.

I independently rederived the critical two-mass inequalities, checked the equality and all support cases, and checked the strict parameter bounds including m=2. No mathematical gap found in this upper bound. The following reconstruction records the checks rather than relying on numerical optimization.

## Parameter checks

Use A110's notation n=m+1, r=m+n, x in (sqrt(n/m),n/m), rho=mx²/n, lambda the candidate pivot sum, alpha=sqrt(2/(1+rho)), beta=sqrt(2rho/(1+rho)). The defining H(x) is strictly increasing for x>0: m-1>0 and the positive square-root term is increasing. At sqrt(n/m), H=(sqrt(2m)-sqrt(2n))/sqrt(m)<0. At n/m, its negative term is -sqrt(2)/m; m² times the square of its positive term is mn r/(r+2 sqrt(mn))>=mn/2>2. Thus the bracketed x exists uniquely. Substituting the class-constant profile gives both pivot sums in Section 1 exactly.

For the proof's d=2/alpha+alpha-3, e=3-2/beta-beta, W=2sqrt(2)lambda-3, g=1-W, c=W-d, a0=1-d, h=rg-4, the positivity/strict signs in (1) hold. Indeed rho in (1,n/m) gives alpha<1<beta<sqrt(2) and d,e>0 by the monotonicity of 2/s+s. Differentiation of the left-pivot formula yields positive numerator proportional to sqrt(2)(m-1)+sqrt(n)m(x-1)/sqrt(mx²+n). Hence lambda>sqrt(2)(1-1/(m+sqrt(mn)))>max(1,sqrt(2)(1-1/(r-1))). In particular W>1-4/(m+sqrt(mn))>1/10 and mg<4. The right-pivot formula at the candidate gives lambda<sqrt(2) (each term is <=sqrt(2)p_i, excluding its own positive p_j). Thus 0<W<1. For m>=3, rho<4/3; for m=2, evaluating H at sqrt(2) gives the strict positive sign from 23+8sqrt(2)>14sqrt(6). The last follows by squaring positive sides and using sqrt(2)>519/368 (checked by squaring). So alpha>12/13 and d<7/78<1/10, giving c>0,a0>0. For m>=3, W>1-2/m and h<2/m<4W. For m=2, H(4/3)<0 follows from 59(5-2sqrt(6))<8, equivalently sqrt(6)>287/118. This gives lambda>(4sqrt(2)+sqrt(177))/17, W>(2sqrt(354)-35)/17>1/9, using sqrt(354)>166/9. All three rational square-root comparisons have positive sides and can be verified by integer squaring. Finally beta/alpha=x sqrt(m/n)<x<x² and beta>alpha, so 0<alpha x²-beta<x²-1. Thus the small width has no exceptional sign gap.

## Reconstruction of the minimax

Normalize p,q as in A110; assume every q>0 and every pivot sum G>=lambda. Exchange sides to M=|L|<=m. Put P=sum_L p, Q=sum_L q, t=(1-Q)/Q, v=q/Q, tau=sum_L pv=sum_R pv. By AM-GM,

    2sqrt(2) sqrt(p_i²+p_i p_j v_i/v_j)
     <= sqrt(2)(s+1/s)p_i + sqrt(2)p_j v_i/(s v_j).

Take s=sqrt(2) for within-side terms, sqrt(1+rho) for j in L,i in R, sqrt(1+1/rho) for the reverse. Include the omitted j term and subtract 4p_j after multiplication by 2sqrt(2). The p_i coefficients are 3, 3+d,3-e respectively; the remaining coefficients are 1,alpha,beta. Subtracting the constant terms from 2sqrt(2)lambda gives

    (c+dP+4p_j)v_j <= (1+alpha t)p_j     (j in L),
    (W+eP+4p_j)v_j <= (beta+t)p_j       (j in R).

Write K_L=c+dP, K_R=W+eP, D_L=1+alpha t,D_R=beta+t. Both K are positive. Summing the respective inequalities gives 4tau<=U_L=A P-c, U_R=B-C P, where A=a0+alpha t, B=beta+g t,C=beta+(1+e)t. Both U positive. Individual denominators D_L-4v_j and D_R-4v_j are strictly positive. Rearrangement and Engel yield

    tau >= K_L/(M D_L-4),
    tau >= K_R t²/(N D_R-4t).

Here sum_L v=1,sum_R v=t, so every denominator in the bounds is positive. Write U=min(U_L,U_R). Then M>=(4+4K_L/U)/D_L and N>=(4t+4K_R t²/U)/D_R.

For a fixed t both lower bounds minimize at P0=(B+c)/(A+C). Indeed A-c>0,C-B>0 imply 0<P0<1. On the feasible part P<=P0, the first bound equals 4P/U_L, strictly decreasing by c>0; the second decreases since K_R/U_L has derivative -(e c+A W)/U_L². For P>=P0, the first increases strictly, and the second equals 4t(1-P)/U_R with derivative 4t(C-B)/U_R²>0. Thus D=AB-Cc>0 and

    M >= 4(B+c)/D,
    N >= 4t(A+C-B-c)/D.
    D = beta*g + [a0*g+alpha*beta-c(1+e)]t + alpha*g*t².

At the proposed class-constant profile t=x all AM-GM and Engel inequalities are equalities: the cross terms' ratios z/p equal rho or 1/rho and same-side equal 1. Thus D(x)>0 and the two displayed lower bounds are exactly m,n.

For t<x, the difference between the numerator of the first bound and mD is a quadratic with negative leading coefficient -m alpha g, positive constant 4c+beta(4-mg), and positive root x. Hence the other root is negative and this difference is strictly positive on (0,x), impossible because M<=m. For t>x, the difference between the sum of numerators and rD is a quadratic with root x, leading coefficient ell=4(W+e)-alpha h>0 and constant k=4c-beta h. Its derivative at x is (ell x²-k)/x. The exact expansion

    ell x²-k=4[W(x²-1)+e x²+d]-h(alpha x²-beta)

is positive by h<4W and 0<alpha x²-beta<x²-1 (also immediately for h<=0). So the difference is positive for t>x, impossible because M+N=r. Therefore t=x, M=m,N=n. The strict P minimization forces P=P0, and all Engel and summed inequalities must be equalities. Within either part the ratio v_j/(D_part-4v_j) is constant by Engel equality; the map v->v/(D_part-4v) is strictly increasing on its positive domain, so the v's are class-constant. Equality of each pointwise inequality forces the p's to be class-constant as well. Normalization gives exactly A110's displayed profile.

If some q_j=0, restrict to support S with s>=2 and P_S=sum_S p. Normalized support pivots G'_j contribute G_j=(1-P_S)+P_S G'_j. The generic pivot Cauchy bound is B_s=(1-p)(1-2p+p/q). For s<=3, choose a maximal q>=1/s: B_s<= (1-p)(1+(s-2)p)<=1. For s>=4, let u=1/s; choose q>=(1-4u)p+4u²>0 by summation, and verify by expansion A110's quadratic remainder identity

    ((1-4u)p+4u²)[2(1-u)²-(1-p)(1-2p)]-p(1-p)
      =2(p-u)²[(4u-1)p+4u²-8u+2].

The bracket is at least (1-2u)²>0 for 0<=p<=1,u<=1/4. Hence G'_j<=max(1,sqrt(2)(1-1/s)), and G_j<lambda by s<=r-1 and the strict parameter lower bound. This proves the claimed support strictness. The equality profile is feasible and all pivots equal lambda, proving the exact scalar result.

## Matrix reduction and disposition

Positive term balancing gives the reference budget T²<=||X||_1||Y||_1. A real null relation exists for the real right factor, regardless of compressed field; nonnegativity turns its row sums into the signed balance on p_i q_i. Eliminate a pivot with nonzero q by the literal rank-one identity, triangle bound each remaining product and reciprocally rebalance the terms to obtain product <=T² G_j². If a term is zero it can be deleted without increasing the input norm budget. This establishes the unrestricted matrix upper bound with no disjointness or class-constant assumption on the actual inputs. Balancing the final two factors gives the simultaneous multiplicative upper bound.

**ACCEPT: independent review of A110's scalar minimax and universal upper bound, including equality profile and boundary cases.** The lower theorem and asymptotic coefficient expansion depend on my own prior proof and must receive independent review from another identity. I verified the algebraic parameter correspondence rho=a and normalized cost lambda=S/T0, not independent lower-proof acceptance. The new structural extremizer consequences are in [the separate A29 manuscript](odd-extremizers-overlap-agent29.md).
