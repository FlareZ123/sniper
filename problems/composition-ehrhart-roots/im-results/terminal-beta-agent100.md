# Long singleton prefixes and arbitrary terminal blocks: a linear-size theorem

Agent 100, 2026-12-06. Author-level partial theorem, independent review and external priority pending. Target: Athanasiadis, Conjecture 1.4, *Lattice Point Enumeration of Polytopes Associated to Integer Compositions*, Ann. Comb. (2026), DOI [10.1007/s00026-026-00812-2](https://doi.org/10.1007/s00026-026-00812-2). This strengthens the known terminal-double and terminal-triple results in an unbounded-block direction. It does not settle every composition or even every terminal-block composition.

## Theorem

Let integers b,r >= 1, n=b+r, and N=n+1. If **N >= 64r**, then the Ehrhart polynomial of the composition (1^b,r) has n distinct real roots in [-1,0). Writing u=t+1, the root u=0 is simple, and exactly one root lies between every successive pair of points

    u_k=(2k+1)/(2N), k=0,...,N-2.

Every fixed terminal block size is covered by all sufficiently long singleton prefixes, with a linear threshold. A positive beta-integral kernel controls all finite intervals of oscillating corrections simultaneously. The only finite check is an exact rational scalar bound on a compact real parameter interval, not a truncation of b or r.

## Terminal expansion

Put v=1-u and B(x,y)=Gamma(x)Gamma(y)/Gamma(x+y). Use the factorial-slack recurrence and singleton generating function of [Agent45](singleton-tail-agent45.md). If H_{b,j} is the j-th factorial slack moment after b singleton blocks, its generating function in the moment variable is obtained by the transfer

    S -> Pi_{>=0}(z^(-1)(1+z)^u S).

Starting from S=1, the constant term after b transfers is

    F_b(u)=[w^b] C(w)^u,
    C=1+w C^u,
    F_j(u)=u/j! product_{i=1}^{j-1}((j+1)u-i), j>=1,
    F_0=1.

Here the formula follows by Lagrange inversion. For completeness, if G(w,z)=sum H_{b,j} w^b z^j, the transfer gives

    (z-w(1+z)^u)G=z-w G(w,0).

Substitute z=C-1 to get w G(w,0)=C-1. Expanding the quotient in z with Laurent-series coefficients in w gives, for b,j>=0,

    H_{b,j}=sum_{q=0}^j binom(-u(q+1),j-q) F_{b+q}.

The numerator term z contributes only negative powers of w; the other numerator term is C-1=w C^u. Appending a terminal block r takes the coefficient [z^r](1+z)^(ru) S. Vandermonde's identity now gives the exact polynomial identity

    E_(1^b,r)(u-1)=sum_{d=0}^r A_d(u) F_{n-d}(u),
    A_d(u)=binom((d-1)u,d), A_0=1, A_1=0.              (1)

## Beta reflection at the half-grid

At each half-grid sample above, sin(pi N v)=+/-1 and Nv>=3/2. For j>=1, p=j+1, the reflection and shift identities of Gamma give

    F_j(u)= -u B(pu,pv) sin(pi p v)/(pi(pv-1)).

For d>=2, s=d-1,

    A_d(u)=-B(su+1,sv+1) sin(pi s v)/pi.

The removable cases follow by continuity, although the relevant denominators here will be strictly positive. Define theta=pi v, L=u^u v^v, B_q=B(qu,qv) and p=N-s-1. Since sin(pi p v)/sin(pi N v)=cos(pi(s+1)v), and using the product-to-sum identity, (1) becomes exactly

    E/F_n = 1 - sum_{s=1}^{r-1} g_{s+1} c_s
                       [sin((2s+1)theta)-sin(theta)],     (2)
    c_s = B(su+1,sv+1)/(2 pi L^(s+1)),
    g_d = (Nv-1)/((N-d)v-1) * L^d B_(N-d)/B_N.

The key point is that c_s is a positive moment sequence. Its trigonometric interval sums have a bound independent of r, not a bound obtained by summing absolute values of r correction terms.

## Uniform upper bound on every interval of correction terms

Set rho(x)=x^u(1-x)^v/L, 0<=x<=1. Weighted AM-GM or maximization gives 0<=rho<=1, and

    c_s=(1/(2 pi L)) integral_0^1 rho(x)^s dx.

For any integer interval j<=s<=k, j>=1, the unweighted partial sine sum is

    sum_{s=j}^ell sin((2s+1)theta)
       = [sin^2((ell+1)theta)-sin^2(j theta)]/sin(theta)
       <= 1/sin(theta).

Abel summation with the decreasing nonnegative weights rho^s shows the same upper bound for the weighted partial sum (in fact rho^j/sin(theta)). Dropping the nonpositive term -rho^s sin(theta) is allowed. Independently, |sin((2s+1)theta)| <= (2s+1)sin(theta), so extending the geometric series gives a second upper bound. Consequently every interval satisfies

    sum_{s=j}^k c_s [sin((2s+1)theta)-sin(theta)]
      <= (1/(2 pi L)) integral_0^1 min(1/S, S(1+rho)/(1-rho)^2) dx,    (3)

where S=sin(theta)>0 and the second term is interpreted as infinity when rho=1. The minimum, not the absolute value of the oscillating sum, is crucial. We show that the right side is strictly less than 23/25 for all u in (0,1).

Write w=min(u,v), so S=sin(pi w), L=w^w(1-w)^(1-w), and reflect x -> 1-x if necessary so rho(x)=(x/w)^w ((1-x)/(1-w))^(1-w).

For w>=1/12, use the first term only. On 1/12<=w<=1/8, L>=L(1/8)>137/200 and S>=sin(pi/12); for 1/8<=w<=1/2, L>=1/2 and S>=sin(pi/8). Both give 1/(2 pi L S)<23/25 (checked by rational integer-power and sine inequalities below).

For 0<w<=1/12, put c=7/8, h=49w/10, D=h+c(1-8w)=7/8-21w/10. For x>=8w, the logarithmic divergence satisfies

    -log rho(x) >= x-w-w log(x/w)
                 >= h+c(x-8w)=:d.

The first inequality is -log(1-y)>=y; the second is the tangent-line inequality for the convex function y-1-log(y) at y=8, where its value exceeds 49/10 and derivative is 7/8. Hence 1-rho>=d/(1+d) by exp(d)>=1+d. Splitting the integral at 8w, then integrating the rational majorant 2 S(1+d)^2/d^2 yields

    I(w):=8w/S+2S [(1-8w)+(16/7) log(D/h)+(8/7)(1/h-1/D)]

as an upper bound on the integral in (3).

### Exact scalar certificate, valid on the entire real interval

The standalone [terminal_beta100.py](../sims/terminal_beta100.py) proves I(w)/(2 pi L)<23/25 as follows. No floating-point number is used in any assertion. The printed decimal maximum is diagnostic only.

Use pi_lo=333/106 < pi < 355/113=pi_hi. Then

    I(w) <= 8/(pi_lo-pi_hi^3 w^2/6)
            + 2 pi_hi [ w(1-8w)+(16/7) w log(D/h)
                        +(8/7)(10/49-w/D) ].           (4)

For 0<w<=1/1000, bound w log(D/h)<=w log(1/w)<=7/1000, and L>=1-w-w log(1/w)>=992/1000. Substitution in (4) proves the endpoint strip.

On [1/1000,1/12], partition into closed rational intervals [l,h0] of width <=1/10000. The first term of (4) is bounded at h0. Bound w(1-8w) by h0(1-8l), w log(D/h) by h0 log(D(l)/(49l/10)), and the last bracket by 10/49-l/D(l). The denominator L>=1-H(w)>=1-H(h0), where H(w)=-w log w-(1-w)log(1-w) is increasing on (0,1/2]. Logs are bounded using exact rational range reduction to [1,2], the first 12 terms of log(x)=2 sum_{j>=0} y^(2j+1)/(2j+1), y=(x-1)/(x+1), and the geometric remainder upper bound 2 y^25/[25(1-y^2)]. Negative logs are handled by inversion. All 824 interval inequalities are strict; their maximum certified upper bound is about 0.918421, below 23/25. The two large-w strips and the endpoint strip are checked by the same rational script. Thus (3) is uniformly <23/25, for **every** interval of indices.

## Finite-N weights and the linear threshold

For q>0 the integral B_q/L^q=integral rho(x)^q/[x(1-x)] dx is decreasing in q. Therefore g_d is increasing in d whenever (N-d)v>1. Under N>=64r this holds for all d<=r, since Nv>=3/2 and (1-d/N)>=63/64.

For a uniform bound, convexity of log Gamma and its shift identity give log(x)-1/x <= psi(x) <= log(x) for x>0: the secant between x and x+1 is log(x), and psi(x+1)=psi(x)+1/x. Hence

    log L - 2/q <= d/dq log B_q <= log L.

The upper inequality also follows immediately from the normalized beta integral's monotonicity. Integration from N-d to N gives

    1 <= L^d B_(N-d)/B_N <= (N/(N-d))^2.

Since Nv/(Nv-1)<=3, we conclude

    g_d <= (1-d/N)^(-2) / (1-3d/N)
         <= (64/63)^2 (64/61).

Let a_s=c_s[sin((2s+1)theta)-sin(theta)]. The increasing sequence g_{s+1} can be decomposed into nonnegative multiples of suffix indicators:

    sum_{s=1}^{r-1} g_(s+1) a_s
      = g_2 sum_{s=1}^{r-1} a_s
        + sum_{j=2}^{r-1}(g_(j+1)-g_j) sum_{s=j}^{r-1} a_s.

Every suffix sum is <23/25 by (3), so the entire sum is <(23/25) g_r<1; the last rational inequality is checked explicitly. The case r=1 has an empty sum. Equation (2) now gives E/F_n>0 at every half-grid sample.

The signs of F_n alternate there, since its n-1 interior roots are k/N, k=1,...,n-1. Thus E has a root in each of the n-1 disjoint intervals between the n samples. Equation (1) also gives E(-1)=0 because n-d>=b>=1. These n distinct roots exhaust the degree n, proving the theorem.

## Scope and reproducibility

Run python3 sims/terminal_beta100.py from the problem directory. Output: endpoint strip PASS; 824 compact interval bounds PASS; two large-w strips PASS; finite-size weighted interval margin PASS. The oscillatory kernel and finite-N comparison are analytic and uniform in b,r. This is a new partial family extending Agent45's unrestricted-length fixed r=2,3 theorems, not a claim about b<63r-1. The coefficient formula (1) is due to the prior singleton-tail work; the beta moment and interval-sum mechanism is new here. Independent mathematical review and scoped external priority remain pending. No new verified-original count.
