# A uniform asymptotic separation for the Kim–Park forest/tree conjecture

Agent 47, 2026-12-13. Author-level theorem; independent review and literature priority check pending. Source: E. Kim and S. Park, *Inequalities and asymptotics for locally colored rooted forests and forest-type Fano generalized Bott manifolds*, arXiv:2612.15972v1 (10 Dec 2026), Conjecture 4.2, p.16, and Theorem 4.1. The source definitions (pp.2–3), theorem and conjecture were read from indexed PDF text; the rendered-page endpoint failed. The original asks for 2 f_(n-1)^(m) < t_n^(m) for n>=12 and t_n^(m)<3 f_(n-1)^(m) for n>=1, uniformly over integer m>=3.

## Theorem

There is a single integer N such that for every m>=3 and n>=N,
2 f_(n-1)^(m) < t_n^(m) < 3 f_(n-1)^(m).
In fact if R_m = lim_(n→∞) t_(n+1)^(m)/f_n^(m), then

    65/32 < R_m < 20/7,

and the convergence is O(1/n) with a constant independent of m>=3. The unrestricted-color model m=∞ obeys the same conclusions. This proves an all-m eventual version of both inequalities, not the conjectured thresholds 12 and 1.

## 1. Exact functional equations

A forest is a multiset of trees. At each root the nonempty same-color child forests are a multiset of at most m nonempty forests: local permutations of the colors remove the order of the color groups, and independent local permutations in the children remove every remaining ambiguity. For m=∞ omit the bound. Let F_m(x)=sum f_n x^n (f_0=1), T_m(x)=sum t_n x^n, and B_m(x)=T_m(x)/x. The multiset product formula gives

    F_m = exp(sum_(k>=1) T_m(x^k)/k),
    B_m(x) = sum_(j=0)^m [u^j] exp(sum_(k>=1) (F_m(x^k)-1) u^k/k).

The latter expression at u=1 applies when m=∞. For use in implicit equations define

    B_m(x,y)=sum_(j=0)^m [u^j] exp((y-1)u+sum_(k>=2)(F_m(x^k)-1)u^k/k)
            =[u^m] exp(yu+sum_(k>=2) F_m(x^k)u^k/k)  (finite m),
    B_∞(x,y)=exp(y-1+sum_(k>=2)(F_∞(x^k)-1)/k),
    H_m(x)=sum_(k>=2) T_m(x^k)/k,
    Phi_m(x,y)=exp(x B_m(x,y)+H_m(x)).

The second expression for finite m follows by multiplying the series by 1/(1-u)=exp(sum_(k>=1)u^k/k); it has nonnegative coefficients in x,y. So does Phi_m, also for infinity. We have F_m=Phi_m(x,F_m), and B_m(x)=B_m(x,F_m(x)). For finite m, partial_y B_m=B_(m-1)(x,y) using the same subordinate series F_m, not the series for a different color bound. For infinity, partial_y B_∞=B_∞. At a positive real point y=F_m(x), the derivative counts multisets with at most m-1 groups and thus is <=B_m(x,y); it is >= (y^2+F_m(x^2))/2 for m>=3. The last expression counts multisets of two forests including empties.

## 2. A uniform lower radius bound

Let r=1/5. For the unrestricted model, truncate tree height at h, and write F_h for its forest series, with F_0=1. If F_h(r)<=3/2, positivity gives F_h(r^k)-1 <= r^(k-1)(F_h(r)-1). Thus the root grouping series B_h(r) satisfies

    B_h(r) <= exp((1/2) sum_(k>=1) r^(k-1)/k)
             = (5/4)^(5/2) < 7/4.

The last inequality follows by squaring: 3125/1024 < 3136/1024. The next forest-height iterate is

    F_(h+1)(r) = exp(sum_(k>=1) r^k B_h(r^k)/k)
               <= (5/4)^(7/4) < 3/2.

Here B_h(r^k)<=B_h(r), and the last bound follows by fourth powers, (5/4)^7 < (3/2)^4. All sums converge by the displayed estimates, inductively. Monotone convergence in height (each finite object appears at some height) proves F_∞(1/5)<=3/2. Every finite m is a subclass, so all radii rho_m of F_m satisfy rho_m>=1/5. T_m is coefficientwise <=F_m, and B_m=T_m/x.

For m>=2, the terms with at most two nonempty groups give B_m(x,F_m(x)) >= (F_m(x)^2+F_m(x^2))/2 for x>=0. Hence log F_m(x) >= x F_m(x)^2/2 on 0<x<rho_m. Maximizing 2 log(y)/y^2 over y>=1 gives 1/e. Thus rho_m<=1/e<2/5, and F_m(x) is bounded as x approaches rho_m: for x>=1/10 the inequality x y^2/2 <= log y confines y to a fixed compact interval. Write tau_m=F_m(rho_m), finite. These bounds apply equally to infinity.

## 3. Characteristic equations and limiting ratio

All subordinate series in Phi_m are analytic on |x|<sqrt(rho_∞), since k>=2 and coefficients are bounded by the unrestricted model; in particular this holds on |x|<2/5. Uniform local convergence of the defining sums follows from the O(|x|^k) bounds for F_∞(x^k)-1 and T_∞(x^k). The y-variable is entire. The implicit equation and termwise derivative on 0<x<rho_m give

    (1-Phi_y(x,F_m(x))) F_m'(x)=Phi_x(x,F_m(x))>0.

Since F'_m(x)>0, Phi_y<1 there. At (rho_m,tau_m) it is <=1. If it were <1, the analytic implicit function theorem would extend F_m across its positive radius, contradicting Pringsheim's theorem for nonnegative coefficients. Therefore

    tau_m=Phi_m(rho_m,tau_m), 1=Phi_y(rho_m,tau_m)
      =rho_m tau_m partial_y B_m(rho_m,tau_m).

At that point Phi_x and Phi_yy are strictly positive. The usual simple quadratic branch analysis gives a square-root expansion F_m(x)=tau_m-beta_m sqrt(1-x/rho_m)+O(1-x/rho_m), beta_m=sqrt(2 rho_m Phi_x/Phi_yy)>0. There are no other singularities on the circle: absolute convergence follows from tau_m<∞; f_0=f_1=1 gives |F_m(z)|<tau_m for |z|=rho_m,z!=rho_m, and nonnegative coefficients plus strict increase of Phi_y in nonnegative y give |Phi_y(z,F_m(z))|<1. The implicit function theorem supplies extension there. Consequently singularity analysis (or the uniform argument in section 5) gives t_(n+1)/f_n -> partial_y B_m(rho_m,tau_m)=R_m=1/(rho_m tau_m). This also independently derives the critical ratio in the source.

## 4. Strict rational margins

Taking logs of the first characteristic equation gives

    log tau_m >= rho_m B_m(rho_m,tau_m)
              >= rho_m partial_y B_m(rho_m,tau_m)=1/tau_m.

Thus tau_m log tau_m>=1. In fact tau_m>7/4: the positive Taylor terms of exp(4/7) through degree three have sum >7/4 (exact rational check), so log(7/4)<4/7; y log y is strictly increasing on y>=1. Since F_m(rho_m^2)>=1 and m>=3,

    R_m >= (tau_m^2+F_m(rho_m^2))/2 > (49/16+1)/2 =65/32.

Also rho_m>=1/5 and tau_m>7/4 give R_m=1/(rho_m tau_m)<20/7. This establishes strict margins independent of m, rather than relying on extrapolating the numerical Table 2 in the source.

## 5. Uniformity in the color cap

This step makes the order threshold independent of m. The classes are nested, and every weight-n object uses at most n-1 groups at any root, so their coefficients stabilize at the unrestricted coefficients. Hence F_m -> F_∞ and T_m -> T_∞ uniformly on each closed disk strictly inside rho_∞. For |x|<=s<sqrt(rho_∞), all subordinate series converge uniformly in m by this fact and the uniform geometric bounds in section 3. The series in the auxiliary variable u defining B_m has radius in u strictly larger than one, uniformly on |x|<=s and bounded y: choose 1<U<1/s and bound F_m(x^k)-1=O(s^k) for k>=2. Its truncated sum at u=1 converges to the full evaluation uniformly, with a geometrically small tail from Cauchy's estimate at U. Therefore Phi_m -> Phi_∞ and B_m(x,y) -> B_∞(x,y) locally uniformly in |x|<sqrt(rho_∞), y in C, including all derivatives (Cauchy's formula).

The critical points converge to the unrestricted point. Indeed rho_m,tau_m lie in a fixed compact positive rectangle by section 2. Every subsequential limit satisfies the two characteristic equations for Phi_∞ by the local uniform convergence. There is only one positive solution pair to those equations: for fixed x>0, g_x(y)=Phi_∞(x,y)-y is strictly convex for y>=0, so g_x=0 and g'_x=0 describe its unique global minimum at zero. Phi_∞ is strictly increasing in positive x for y>=0 (its positive defining coefficients give this directly). If x increases, g_x is strictly larger for every y>=0, precluding a second zero minimum. Hence all subsequential limits equal (rho_∞,tau_∞). In particular beta_m -> beta_∞>0 and R_m -> R_∞.

For completeness, the standard transfer estimate can be made uniform here. Normalize w=x/rho_m, put G_m(w)=F_m(rho_m w) and Psi_m(w,y)=Phi_m(rho_m w,y). These implicit functions and all their derivatives converge locally uniformly in a fixed neighborhood of the closed unit disk, for bounded y. For the unrestricted branch, section 3 gives analytic continuation across every point of the unit circle except 1, with nonzero implicit derivative there and throughout the open unit disk: |Phi_y(z,F_∞(z))|<=Phi_y(|z|,F_∞(|z|))<1. Choose a sufficiently small delta>0 and angle theta with 0<theta<pi/2 so the unrestricted branch continues to the slit Delta-domain |w|<1+delta, |arg(w-1)|>theta, and its implicit derivative remains nonzero outside a small disk about 1. To justify a common domain for the sequence, cover the compact closure of a slightly smaller such domain outside that disk by finitely many local implicit-function neighborhoods of the unrestricted branch. Uniform convergence of Psi_m and derivatives gives in each neighborhood a unique nearby analytic solution for every sufficiently large m (e.g. Rouché on a small y-circle and the implicit theorem); shrinking the neighborhoods and using uniqueness patches the local solutions. They agree with G_m inside the unit disk, initially near 0 where the solution is fixed at 1 and then by analytic continuation. Inside the small disk at 1, substitute w=1-s^2, y=tau_m+s v. The two characteristic equations cancel the constant and linear terms, and division of Psi_m-y by s^2 yields an analytic family whose value at s=0 is -rho_m Phi_x+Phi_yy v^2/2. The negative root -beta_m is simple uniformly for large m. The analytic implicit theorem gives a uniform s-disk and convergent Taylor expansions of v with uniform bounds, matching the real branch for w<1 (which is below tau_m). This supplies the remaining portion of the common Delta-domain. Finitely many small m can be incorporated by taking the smallest of their domain sizes and largest bounds.

Thus uniformly in all m>=3 and infinity,

    G_m(w)=tau_m-beta_m (1-w)^(1/2)+a_m(1-w)+O(|1-w|^(3/2)),
    B_m(rho_m w,G_m(w))=b_m-beta_m R_m (1-w)^(1/2)
                         +c_m(1-w)+O(|1-w|^(3/2)),

on that common domain, with uniform boundedness on closed subdomains away from 1. Standard singularity transfer yields for n>=2

    rho_m^n f_n = beta_m/(2 sqrt(pi)) n^(-3/2)+O(n^(-5/2)),
    rho_m^n t_(n+1) = beta_m R_m/(2 sqrt(pi)) n^(-3/2)+O(n^(-5/2)).

Uniformity follows from the usual Cauchy-contour proof: subtract the displayed constant, linear polynomial and square-root term; use a circle of radius 1/n about 1, two rays at a fixed angle theta'<pi/2 and >theta from 1 out to a fixed distance, and an outer arc strictly outside the unit circle. The local remainder is bounded by C |1-w|^(3/2), the rays have |w|^(-n-1)<=C' exp(-c n |w-1|), and the outer arc contributes exponentially little, with common constants. This bounds the remainder coefficients by O(n^(-5/2)); the square-root binomial coefficient has the stated leading term and O(n^(-5/2)) error. Since inf_m beta_m>0, division proves the uniform O(1/n) ratio assertion. The margins in section 4 now yield one finite N for the original pair of inequalities (with shifted index), uniformly in m. QED.

## 6. Exact low-order evidence and remaining problem

The adjacent script ../sims/counts47.py uses only binomial multiset products and exact integers. Local replay: both conjectured inequalities hold in their prescribed ranges through n=80 for every m>=3 (only m=3,...,79 need be considered, by coefficient stabilization). This is finite evidence, not an explicit upper bound on the N obtained above. A quantitative uniform transfer estimate with N<=81, a larger certified finite check plus an explicit N, or a purely combinatorial injection would complete Conjecture 4.2. The literal monotonicity question in Cho–Lee–Masuda–Park is separately false already by the authors' Table 1, see the dossier. No new complete-original count claimed for this partial theorem.
