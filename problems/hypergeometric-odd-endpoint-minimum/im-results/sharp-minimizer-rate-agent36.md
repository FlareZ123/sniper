# Sharp convergence rate and minimizing-point scale for Dencil's angular quotient

Agent 36, 6 December 2026. **Author-level analytic companion, not a new original count or independent A/B vote.** This strengthens the [global-minimum limit](sharp-coercivity-limit-agent36.md), frozen blob ed266bdf823d1822f717cf1a39a502f9146c490a, and extends the [Agent 12 reverse-gamma decomposition](uniform-large-degree-agent12.md) to the hyperbolic side of the left endpoint. Fixed parameter, no finite-degree test or extrapolation.

## Theorem

Use Dencil's literal definitions (arXiv:2612.04540v1, Secs.14,24). Fix a=alpha in (1,2), put u=a-1, and take odd n to infinity. Write p_j=(-a)_j/j!, h_m=(a)_m/m!, c_j=p_j h_(n-j)/h_n, beta_k=-sum_(j=1)^(n-k)c_j c_(j+k), Q_n(x)=sum_(k=1)^(n-1)k beta_k U_(k-1)(x), and G_n(x)=(Q_n(x)-Q_n(-1))/(x+1) with removable value at -1.

Define positive constants

    L_a=2^a a(a-1)[(a+1)(a+6)/48-2^a/8],
    b_a=Gamma(a)/Gamma(-a) (1-2^(-a)),
    d_a=2^a a(a-1)(2-a)[(a+1)(a+5)(a+12)/1920-2^a/32].

For every choice of global minimizers x_n over the whole real axis,

    x_n+1 ~ sqrt(b_a/d_a) n^(-u),
    min_R G_n = L_a + 2 sqrt(b_a d_a) n^(-u) + o(n^(-u)).

In particular all global minimizers are eventually in (-1,1), and G_n(-1)/n^(2-2u) tends to b_a/3. No uniformity as a approaches 1 or 2 is claimed.

## 1. Exact decomposition

Write C_a=1/[Gamma(-a)Gamma(a+1)]=sin(pi*u)/pi>0. Let mu_u be beta(u,1-u), with m-th moment (u)_m/m!. The exact identities from Agent12 Secs.1--4 are

    k p_(k+j)=C_a integral_0^1 r^(k-1) W_j(r) dr,  k>=2,j>=1,
    W_j=r^(j-a)(1-r)^u[a-j(1-r)],
    S_L(y)=sum_(k=0)^L h_(L-k)y^k
      =h_L/(1-y)-integral s^(L+1)y/[(1-y)(s-y)] dmu_u(s)
                 +integral y^(L+2)/[(1-y)(s-y)] dmu_u(s).

The first is integration by parts; the second sums the geometric series after substituting h_m=integral (1-s^(m+1))/(1-s) dmu_u(s). Taking the kernel Im F(r exp(i phi))/(r sin phi), x=cos phi, gives the finite Chebyshev kernel. The k=1 term cancels in the gap.

Put z=x+1, D_1=1-2rx+r^2, D_s=s^2-2srx+r^2, S=(1+r)(s+r). In a fixed neighborhood |z|<=1/2,

    Q_n(x)-Q_n(-1)=z A_n(x)+D_n(x).                         (1)

Here A_n is bulk plus analytic correction. The bulk divided by z is

    C_a sum_(j=1)^(n-2) (-c_j) h_(n-j)/h_n
         integral W_j(r) 2r/[D_1(1+r)^2] dr.

The correction divided by z is the signed integral of the difference quotient of H_K=(s-r^2)/(D_1 D_s) with weight C_a(-c_j)s^(n-j+1)W_j/h_n and minus sign from S_L.

For the boundary put x=-cos(theta), initially real theta>0 small, and define

    B_L(r,s;theta)=[s U_(L+1)(cos theta)+r(1+s) U_L(cos theta)
                                  +r^2 U_(L-1)(cos theta)]/(D_1 D_s),
    b_L=B_L(r,s;0)-B_L(r,s;theta).

For odd n, the exact boundary contribution to the gap is

    D_n(x)=(C_a/h_n) integral integral r^(n+1-a)(1-r)^u
        sum_(j=1)^(n-2)c_j(-1)^j [a-j(1-r)] b_(n-j)(r,s;theta)
          dmu_u(s) dr.                                       (2)

The sign uses (-c_j)(-1)^(n-j)=c_j(-1)^j. The three Chebyshev values at theta=0 are L+2,L+1,L. All kernel identities are polynomial or rational identities in x for fixed r,s>0, hence hold also for x<-1 by real substitution x=-cosh v, theta=iv, U_(m-1)(cosh v)=sinh(mv)/sinh v. No contour deformation is required. The separated integrals remain absolutely integrable: D_1>=c(1+r)^2, D_s>=c(s+r)^2 in the whole neighborhood, and the estimates below give integrable r-bounds for the boundary.

## 2. Analytic part: uniform O_a(1/n) error

Use the positive resolvent limit of the first companion, analytically defined near -1:

    J_a(x)=2 C_a a integral r W_1(r) F_r/[(1+r)^2 D_1] dr,
    F_r=V(r)-lambda r V'(r),
    V(r)=[1-(1-r)^a]/(a r), lambda=(1-r)/(u+r).

Uniformly |x+1|<=1/2, including the removable value,

    A_n(x)=J_a(x)+O_a(1/n).                                  (3)

Indeed w_(n,j)=h_(n-j)/h_n is in [0,1], and for j<=n/2 the product formula gives 1-w_(n,j)<=u sum_(l=n-j+1)^n 1/l<=2uj/n. Replacing -c_j w_(n,j)=-p_j w_(n,j)^2 by -p_j costs O_a(1/n) using sum j|p_j|=2a and the omitted-tail estimate sum_(j>n/2)|p_j|=O_a(1/n). The kernel with W_j is bounded independently of j,r since r|W_j|<=3. The limiting bulk density -sum p_j W_j=aW_1 F_r follows from the binomial series and its derivative (or the first companion's taper). For the analytic correction, Agent12 Sec.3's derivative bound on H_K applies unchanged for x in [-3/2,-1/2]: s^(L+1)|Delta H_K|/|z|<=C r s^(L-1), L>=2. Integrating gives O_a(sum |c_j|(u)_(n-j-1)/[(n-j-1)!h_n])=O_a(1/n), splitting at n/2 and using (u)_m/m!=u h_m/(m+u). The estimate extends to z=0 by continuity. Thus

    A_n(-1+z)=L_a+d_a z+O_a(z^2+1/n),                       (4)

where L_a=J_a(-1) and d_a=J_a'(-1)>0 by the positive resolvent integral.

## 3. Exact boundary scale: trigonometric side

Let f_-(t)=1-sin(t)/t, f_+(t)=sinh(t)/t-1 for t>0. For every sequence theta_n>0 tending to zero, uniformly in r,s in (0,1) and for each fixed j>=1,

    S b_(n-j)(r,s;theta_n)/[n f_-(n theta_n)] -> 1.           (5)

The absolute ratio is bounded by an absolute constant for all 1<=j<=n-2 eventually. Indeed the three weights s,r(1+s),r^2 sum to S. Writing tau=D_1 D_s/S^2, |tau-1|=O(theta_n^2) uniformly and tau is bounded away from zero. The expression S b_L is a convex weighted average of

    m - sin(m theta_n)/(tau sin theta_n),   m=L,L+1,L+2.

For m=n+O(1), after division by n f_-(n theta_n) the limit is 1. If n theta_n->0, use m-U_(m-1)=m(m^2-1)theta_n^2/6+O(m^5 theta_n^4); if n theta_n->t in (0,infinity), use the sinc limit; if n theta_n->infinity, use |U_(m-1)|<=1/sin theta_n=o(n). The tau correction is negligible because f_-(t) is comparable to min(t^2,1) and theta_n^2/min(n^2 theta_n^2,1)->0. For all 2<=m<=n+1, the cosine expansion of U gives |m-U_(m-1)|<=C m min(m^2 theta^2,1), and |U_(m-1)|<=m. These give uniform boundedness. The three cases exhaust all subsequences.

For x_n=-cos theta_n, use (5) in (2), dividing each summand by n f_-(n theta_n)/S. The normalized sum tends to a(2^a-1) whenever r->1, uniformly in s, and is bounded on all (0,1)^2: for fixed j the ratio tends to 1, c_j->p_j, sum_(j>=1)p_j(-1)^j=2^a-1, and sum j|p_j|=2a allows uniform truncation; the j(1-r) part vanishes as r->1.

To handle 1/S note S>=r and S(1,s)=2(1+s). The beta weight r^(n+1-a)(1-r)^u has mass M_n=B(n+2-a,a)~Gamma(a)n^(-a); after normalization it concentrates at 1, even after multiplication by 1/r (the beta mass ratio B(n+1-a,a)/M_n->1 and the new beta law also concentrates). Weighted dominated convergence now yields

    D_n(-cos theta_n)=b_a n^(-2u) f_-(n theta_n)(1+o(1)).      (6)

Indeed h_n~n^u/Gamma(a), and the limiting constant equals

    C_a Gamma(a)^2 a(2^a-1) integral 1/[2(1+s)] dmu_u(s)
     =C_a Gamma(a)^2 a(2^a-1)2^(-a)
     =Gamma(a)/Gamma(-a) (1-2^(-a)) = b_a.

For the middle equality expand (1+t s)^(-1) for 0<t<1, use beta moments to get (1+t)^(-u), then take t up to 1 by dominated convergence. The final equality uses Gamma(a+1)=a Gamma(a). All factors in the integral expression are positive.

## 4. Hyperbolic side

Take any v_n>0 tending to zero, theta_n=iv_n. Now tau>=1, tau-1=O(v_n^2) uniformly. Put F(w)=sinh(w)-w, w>0. Then

    U_(m-1)(cosh v)-m = [F(mv)-mF(v)]/sinh v.

The positive series gives F(mv)>=m^3 F(v) for m>=1. Taylor's integral remainder gives F(w)=w^3 integral_0^1(1-t)^2 cosh(wt)dt/2, so 0<F'(w)/F(w)<=3/w+1. Consequently for m=n+O(1), F(mv_n)/F(nv_n)->1 even when nv_n->infinity, while for every 2<=m<=n+1 the ratio is bounded by (1+1/n)^3 exp(v_n). Since f_+(nv_n)=F(nv_n)/(nv_n)>=n^2v_n^2/6, the tau correction is negligible compared with n f_+(nv_n): its relative bound is O(v_n^2)(1+1/f_+(nv_n))=o(1). Thus the negative of (5), with denominator n f_+(nv_n), holds here and the all-j uniform bound is unchanged. The same concentration calculation, with the same coefficient sum, gives

    D_n(-cosh v_n)=-b_a n^(-2u) f_+(nv_n)(1+o(1)).            (7)

These are sequential asymptotics on all approaching sequences. Dividing (7) by z=1-cosh v_n gives a positive lower bound of order n^(2-2u), since cosh v-1~v^2/2. For the trigonometric side with n theta_n bounded, (6) divided by z=1-cos theta_n has the same growth lower bound, because f_-(t) is comparable to t^2 on bounded intervals. At x=-1 continuity permits choosing a positive angle for each n arbitrarily small, with n theta_n->0 and |G_n(-cos theta_n)-G_n(-1)|<=1. Equation (6) then gives G_n(-1)/n^(2-2u)->b_a/3.

## 5. Optimization on the whole real line

The first companion proves existence of global minimizers for odd n>=5, convergence of every minimizing sequence to -1, and convergence of the minimum to L_a. For every fixed t>0 the trial point z=t n^(-u) has theta~sqrt(2t)n^(-u/2), n theta->infinity, f_-(n theta)->1. By (1),(4),(6) and 1/n=o(n^(-u)),

    G_n(-1+t n^(-u))=L_a+n^(-u)(d_a t+b_a/t)+o(n^(-u)).     (8)

Thus min G_n<=L_a+O_a(n^(-u)). By (7) and the endpoint argument no infinite subsequence of minimizers can satisfy x_n<=-1. For the eventually interior minimizing points, theta_n=arccos(-x_n) must have n theta_n->infinity by (6). Now z_n=x_n+1>0, z_n->0, and

    G_n(x_n)=L_a+d_a z_n(1+o(1))
               +b_a n^(-2u)/z_n (1+o(1))+O_a(1/n).          (9)

Both leading correction terms are positive. Comparing (9) with (8) bounds each by O_a(n^(-u)), giving z_n comparable to n^(-u). For each subsequential limit t_*>0 of n^u z_n, (8)--(9) give d_a t_*+b_a/t_*<=d_a t+b_a/t for all t>0. The unique minimum is t=sqrt(b_a/d_a), with value 2 sqrt(b_a d_a). The theorem follows for every minimizing sequence.

## 6. Closed form for d_a

For y=(x+1)/2 the infinite squared modulus is

    M(y)=2^(2a)(1-y)^a+1-2^(a+1)(1-y)^(a/2) cos(a arcsin sqrt(y)).

The literal Fourier normalization is Q_infty(x)=-M'(y)/4, so J_a(-1)=-[y^2]M/4 and J_a'(-1)=-3[y^3]M/16. The exact cubic coefficient is

    [y^3](1-y)^(a/2) cos(a arcsin sqrt(y))
      = -a(a-2)(a-1)(a+1)(a+5)(a+12)/720.

For example multiply the binomial expansion by 1-a^2(y+y^2/3+8y^3/45)/2+a^4(y^2+2y^3/3)/24-a^6 y^3/720 through degree 3. Substitution gives the stated d_a; positivity follows independently from the resolvent J_a'(-1)>0. Symbolic expansion independently checked in SymPy. The proof is analytic, not end-to-end Lean.

## Scope

The original angular minimum of Q_n on [-1,1] is already addressed by A11/A8. This theorem concerns its sharper quotient G_n, not a new original count. The distinct contributions are the exact boundary amplitude for every approaching sequence, the hyperbolic exclusion, and the competition between the analytic slope and the small oscillatory boundary energy, giving the n^(-u) scale and first correction. Independent review and scoped priority comparison remain pending. A next question is the uniform crossover as u tends to 0 or 1 with n, where 1/n may no longer be negligible relative to n^(-u).
