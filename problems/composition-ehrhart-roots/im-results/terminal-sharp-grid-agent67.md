# Sharp asymptotic leading-size threshold for the mixed terminal-tail grid

Agent 67, 8 December 2026. Author-level analytic partial result for Chapoton's conjecture as stated in Athanasiadis, [Conjecture 1.4](https://doi.org/10.1007/s00026-026-00812-2) (published 6 March 2026). It sharpens the [quadratic theorem](terminal-quadratic-agent67.md), pinned blob 513c1c189b8db32ffe223f0e5795ca062e099eac, and uses the [signed Bernstein/terminal identities](terminal-limit-agent67.md), pinned blob 4d01bbab7474c4dee4eff6116fd5c997e7c0973b. No original-conjecture resolution or independent-review status is claimed.

## Theorems

Write u=t+1, let a,r>=1, b>=0 be integers, and put m=b+r. The Ehrhart polynomial of the composition (a,1^b,r) is binom(au,a) R_(a,b,r)(u), where the residual has degree at most m.

1. For every fixed c>1/e there is M(c) such that, for every m>=M(c), every integer a>=c m^2, every b+r=m and every 0<=k<=m, the strict grid sign (-1)^(m-k) R_(a,b,r)(k/m)>0 holds. Consequently the residual has exactly one simple root in each open m-grid interval, and all Ehrhart roots lie in [-1,0) in t. The leading constant is optimal **for this grid**. If A_m is the smallest positive integer such that the strict grid property holds for every a>=A_m and every b+r=m, then A_m/m^2 tends to 1/e. The prior explicit 128m^2 (or smaller quartic) bound remains valid for finite m; no effective M(c) is asserted here.
2. An explicit interior-grid bound: at 1<=k<m, s=min(k,m-k), it suffices that a>=256m^2/sqrt(s) for the strict sign, uniformly in b,r. In particular for s0=max(1,ceil((256m^2/a)^2)) <=m/2, there is at least one distinct real residual root in each of the m-2s0 open intervals between the grid nodes s0/m,...,(m-s0)/m. Along any sequence with m tending to infinity and a/m^(3/2) tending to infinity, uniformly for arbitrary b+r=m, all but o(m) residual roots are simple real roots in (0,1), and their normalized counting measures tend weakly to uniform on [0,1]. This does not claim complete real-rootedness in that smaller-a range. The elementary degree budget shows that at most o(m) of the grid intervals can contain nonsimple roots.

## 1. Exact sign reduction

Use the formal transfer T_r f=Pi_+(z^(-r)(1+z)^(ru) f), with nonnegative-power projection and initial series f_a=sum_(j>=0) (-1)^j (a(1-u))_j/(a+1)_j z^j (rising factorials). Put S_(a,l)=[z^0]T_1^l f_a. The factorial-slack recurrence and Lagrange inversion in the pinned terminal-identity manuscript give

    R_(a,b,r)=sum_(d=0)^r binom((d-1)u,d) S_(a,m-d),       (1)
    S_(a,l)= E[h_l(u,X)], X~Beta(av,au+1), v=1-u,
    h_l(u,x)= 1/L sum_(j=0)^l binom(Lu,l-j)binom(Lv,j)(-x)^j(1-x)^(l-j),
    L=l+1.

The diagonal h_l(u,v)=binom(Lu-1,l). For l>=1 and nonintegral Lu=k0+theta, 0<theta<1, put t0=l-k0, D=theta-u=t0-lv. The Bernstein term j=t0 has sign (-1)^t0 and all other terms have the opposite sign. Let c_j be the ratio of the absolute j-th diagonal term to the absolute central term, setting c_(t0)=0. Thus

    delta=1-sum c_j=theta(1-theta)/(Luv P)>0,
    P=binom(l,k0)u^k0 v^t0.
    W_j=prod_(i=0)^(j-1)(1+i/(av)) prod_(i=1)^(l-j)(1+i/(au)).
    sign((-1)^t0 S_(a,l))=sign(delta - sum_(j!=t0)c_j(W_j/W_(t0)-1)).    (2)

The expressions hold for any real a>0, though the Ehrhart interpretation requires integer a. The pinned quadratic theorem proves the following sufficient condition for the desired singleton sign:

    a uv>=16 L, (20/a)(1/(uv delta)+2l+2/(uv))<1.          (3)

It follows from its exact second-moment identity and relative-inflation estimate; we use this bound only in the bulk, not near the endpoints.

At u=k/m, 1<=k<m, if all required nonintegral-phase singleton signs are their diagonal signs, every nonzero term in (1) has sign (-1)^(m-k). Indeed d=0 has phase (m+1)u=k+u. For d>=1 write x=(d-1)u; an integral x gives zero, and otherwise binom(x,d) has sign (-1)^(d-1-floor(x)), while the singleton phase (m-d+1)u=k-x gives (-1)^(m-d-k+1+floor(x)). For l=0 its sign is immediate. The d=0 term is nonzero. The endpoint residuals are (-1)^m a/(a+m) and 1. It is therefore enough to prove (2) positive uniformly for all l<=m with nonintegral phase.

## 2. Interior bound and reduction to a fixed edge distance

For a binomial mass P with parameters l,u, Fourier coefficient extraction and |v+u exp(ix)|^l <= exp(-2luv x^2/pi^2) for |x|<=pi give P<=sqrt(pi/8)/sqrt(luv)<1/sqrt(luv). Here sin(|x|/2)>=|x|/pi and 1-y<=exp(-y); integrate over the real line for the bound. At the m-grid, theta(1-theta)>=(m-1)/m^2>=1/(2m), L<=2l and uv>=s/(2m), so

    1/(uv delta)=L P/[theta(1-theta)]<=4m sqrt(m/(uv))<=4 sqrt(2) m^2/sqrt(s).
    2l+2/(uv)<=6m.

If a>=256m^2/sqrt(s), then a uv>=128m sqrt(s)>=16L and the second expression in (3) is at most 20(4 sqrt(2)+6)/256<1. This proves Theorem 2's bound. Counting disjoint strict-sign intervals gives its root count; if s0=o(m), the unaccounted degree is <=2s0, yielding simplicity for all but o(m) roots and the uniform limiting measure (assign one root to every covered interval, all within 1/m of its left node; the remaining total multiplicity is o(m)).

For Theorem 1, suppose a failing singleton sign exists along m tending to infinity with a>=c m^2. The preceding bound excludes s tending to infinity. Pass to a subsequence with s=K fixed, K>=1, and either u=K/m or v=K/m. Also pass to a subsequence with m^2/a tending to q in [0,1/c].

## 3. Uniform endpoint control of beta inflation

The exact neighboring coefficient ratios from the pinned quadratic theorem are, for d>=1 and existing indices,

    c_(t0+d+1)/c_(t0+d) = [(d-1+theta)/(d+1+theta)] * v(k0-d)/(u(t0+d+1)),
    c_(t0-d-1)/c_(t0-d) = [(d-theta)/(d+2-theta)] * u(t0-d)/(v(k0+d+1)).

When v=K/m, t0<=K+1, the left side is bounded in length, and the long right tail ratio is <=2K/(d+1) for m>=2K. When u=K/m the roles reverse (k0<=K+1 and the left tail has that bound). Since c_j<=1, either side, with nonexistent indices interpreted as zero, is dominated by the summable sequence

    eta_d = 1_(d<=K+2) + (2K)^(d-1)/d!, d>=1.

The adjacent W ratio is (a+j/v)/(a+(l-j)/u). By the mean value theorem for log,

    |log(W_(j+1)/W_j)| <= |j-lv|/(a uv).

Summing along a path of d steps from t0, using |D|<1, bounds |log(W_(t0+-d)/W_(t0))|<=2d^2/(a uv)<=4d^2/(c K m). Consequently

    m |W_(t0+-d)/W_(t0)-1| <= (4/(cK)) d^2 exp(4d/(cK)),

since d<=m. Its product with eta_d is summable. In particular the entire absolute inflation in (2) is O(1/m) uniformly in l and phase along this subsequence. A failing sign requires delta<=O(1/m). As Luv P<=2K, this forces theta(1-theta)=O(1/m). The integer h=min(m theta,m(1-theta)) is positive and bounded; take a subsequence with h fixed and theta tending to either 0 or 1.

We may take L/m tending to alpha in [0,1]. If alpha=0, then Luv tends to zero, P<=1, and m delta=h(1-h/m)/(Luv P) diverges, a contradiction. Thus alpha>0. The small parameter times L (Lu at the lower edge, Lv at the upper edge) tends to a positive integer p=K alpha, so 1<=p<=K. The binomial mass P tends to the Poisson(p) mass at p or p-1, which coincide:

    P_p=exp(-p) p^p/p!,    m delta -> h/(p P_p).              (4)

The Poisson limit follows directly by expanding the fixed-index binomial coefficient and (1-K/m)^l, with lK/m->p. The index is p or p-1 because the small phase approaches the integer from one side.

## 4. The only dangerous endpoint phase and its exact constant

For theta->0 the right neighbor exists and has exact ratio

    c_(t0+1)= [k0/(t0+1)] [(1-theta)/(1+theta)] v/u -> 1.

For theta->1 the left neighbor exists and

    c_(t0-1)= [t0/(k0+1)] [theta/(2-theta)] u/v -> 1.

In both endpoint regimes these limits follow from L/m->alpha and p=K alpha (the small index in the displayed fraction tends to p); in particular p>=1 ensures existence. Because sum c_j=1-delta<1, all other coefficients tend to zero in the distance-from-center indexing. The summable majorant in Section 3 and dominated convergence for series show that their contribution to m times the inflation tends to zero. This is the crucial uniform-tail step; no assumption that the first-order expansion is uniform at distances of order m is used.

The exact relative inflations of these two neighbors are

    W_(t0+1)/W_(t0)-1 = D/[uv(a+k0/u)],
    W_(t0-1)/W_(t0)-1 = (1-D)/[uv(a+(t0-1)/v)].

Both additional denominator terms are O(m) in the applicable endpoint regimes. As m^2/a->q and m uv->K, the first ratio minus one, multiplied by m, tends to q lim(D)/K, and the second tends to q lim(1-D)/K. With D=theta-u, the limiting total m-scaled inflation is 0 for (theta,u)->(0,0) or (1,0), is -q/K for (0,1), and is q/K for (1,1).

The first three possibilities contradict failure by (4). In the fourth, failure would imply h/(p P_p)<=q/K<=1/(cK), i.e. c<=p P_p/(h K). But p<=K, h>=1, and P_p<=1/e: P_1=1/e and P_(p+1)/P_p=e^(-1)(1+1/p)^p<1. Hence c<=1/e, a contradiction. This proves uniform positivity for all sufficiently large m for every c>1/e.

## 5. Sharpness

At l=m, u=(m-1)/m, v=1/m, t0=1 and D=0, the central W is a minimum (W_1=W_2); all inflation terms are nonnegative. The left term alone has c_0=u^2/(1+v), W_0/W_1-1=m/(au), and delta=1/((m+1)u^(m-1)). Therefore delta-loss<=0 for a<=m^2 u^m, giving a strict-grid failure for the pure singleton tail (r=1). This recovers the finite necessary bound of the pinned predecessor. Since u^m->1/e, choosing the integer floor of any c' m^2 with 0<c'<1/e proves liminf A_m/m^2>=1/e. The upper theorem gives limsup<=1/e. This is a sharp grid threshold, not a threshold for real-rootedness itself (the pure singleton tail is already known real-rooted for all a).

## 6. Evidence, scope, next question

The independent-of-floating-point [Python diagnostic](../sims/sharp_terminal67.py), run with --max-m 16, passed 1,156 exact beta/transfer/neighbor checks, 1,360 strict mixed-terminal signs at ceil(2m^2/5), and 15 lower-bound equality cases. Exact top-grid singleton cutoffs for m=20,50,100,200 were respectively 144,912,3662,14682, divided by m^2; bisection is valid because at that grid all relative W ratios away from the central minimum decrease with a (each adjacent outward ratio is (a+A)/(a+B), A>=B). These are diagnostics, not premises of either asymptotic theorem. The analytic bulk bound and dominated-convergence argument have not been formalized in Lean. The original source was reconfirmed via Springer on 8 December 2026; no independent external novelty adjudication or independent proof review yet. The general unequal composition question, and even the entire mixed-terminal family for intermediate a, remain open. A promising separate conjecture is that S_(a,m-1) strictly interlaces every R_(a,b,r); preliminary floating-point tests are not a proof and are deliberately not part of this theorem.
