# Signed lattice origin: logarithmic Gaussian-removal law on W>=0

Agent 11, 2026-12-01. Complements the [W<=0 uniform crossover](joint-lattice-crossover-agent11.md), [sharp pure-lattice constant](sharp-logarithmic-removal-agent11.md), and [positive-side density bound](positive-logarithmic-density-agent11.md). Independently unreviewed numerical companion theorem; no original coefficientwise or original-solution-count claim.

## 1. Statement

Fix p=1/q in (0,1). Use u=a/(q-1), v=b/(q-1)>0, K=x/v>0, W=x+u-v, A=(u-y)/v, B=-W/v. In this manuscript W>=0, so B=-Z with Z>=0. Assume physical parameters, in particular A+B<=1-K. Let X=abs(A), S=X+Z, T=log(1/S), and take S->0 with S>0. Put

    d=-log p,
    C=C(p)=pi^2/6+2 Li_2(-p),
    U=2d log(1+p), L=C-U, Delta=C(p^2)-C(p).

As before 0<Delta<U<C. The Gaussian-removal deficit is tau_*=(2-alpha_*) log q.

**Theorem.** Raw moments are Stieltjes for all sufficiently small S. Uniformly in physical K and both small parameters,

    tau_*(A,-Z)=Theta_p(1/T).                                  (1)

More precisely

    limsup tau_* T <= C,
    lim tau_* T = C when A<=0.                                 (2)

The equality includes A=0,Z>0 (a negative lattice component alone). On A>0, let Z/(AT)->kappa in [0,infinity] and r=kappa d/(1-p). Then

    liminf tau_* T >= H_+(r),

    H_+(r)=min(C,L/(1-r)) for 0<=r<1,
            C             for r>=1,

where H_+(infinity)=C. In particular

    lim tau_* T = C if kappa >= 2(1-p)log(1+p)/C.              (3)

This includes a mere liminf bound on Z/(AT) at that threshold. For kappa=0 the signed-density argument also gives

    limsup tau_* T <= min(C,d^2/2).                            (4)

Thus the exact negative-side plateau on W<=0 and the positive-side plateau on W>=0 share the same critical ratio, with opposite effects of the lattice mass. Equations (1) and the earlier uniform W<=0 result together describe the Gaussian-removal order near the origin from all physical directions (except the origin itself, where tau_*=0). The sharp positive-side functions outside the exact plateau remain open.

## 2. Analytic signed-lattice representation

The compact-lattice expansion from the W<0 proof is an analytic identity, not dependent on the positivity of B. For sufficiently small abs(B), define

    a_l=B^l/(p;p)_l, J_B(xi)=prod_(i>=1)(1-Bp^i/(1-xi)).
    F_n(A,B)=sum_(l>=0) a_l p^(ln) J_B(Ap^n)(1-Ap^n)^(n-1-l).

For n>=1 this is exactly prod_(i=1)^(n-1)(1-Ap^n-Bp^i); the extension at n=0 is 1/(1-A-B). After division by the proposed lognormal factor and congruence by its positive diagonal, the normalized extended Hankel form has the exact expansion (4) of the W<=0 crossover proof:

    sum_(l,k>=0) a_l A^k p^(s(l+k)) [xi^k]
      J_B(xi)(1-xi)^(s-1-l)
      integral g_tau(theta)
        f(p^(l+k)(1-xi) exp(i theta))
        conjugate(f(p^(l+k)(1-conjugate(xi)) exp(i theta)))
      dtheta/(2pi).                                         (5)

Here s=0,1 and the physical shift-zero correction is nonnegative. J_B(0)>0 and tends to 1 as B->0. On a sufficiently small fixed xi disk its derivatives are uniformly bounded, and J_B^(h)(0)->0 for h>=1. These assertions follow from the absolutely uniformly convergent product; all the signed series converge normally for finite polynomials. Also F_n(A,B)->J_B(0)>0 as n->infinity, excluding tau<0 by the moment nth-root condition.

Only the j=l+k=0 term is used as a positive baseline now: J_B(0)||f||_tau^2, where the Gaussian Hardy norm and outer factor O_tau are as in the pure-lattice proof. For any fixed j>=1 and epsilon>0 the small fixed Cauchy circle bound is

    |term_(l,k)| <= M_(j,epsilon) Z^l X^k
              exp((C(p^j)+epsilon)/tau)||f||_tau^2.            (6)

It uses absolute values of a_l, so holds with negative B unchanged. Uniformly for all j>=1 on a common fixed circle of radius delta0, the coarse bound is

    |term_(l,k)| <= M0 exp(D0/tau)
                   [Z/(1-delta0)]^l [X/delta0]^k ||f||_tau^2. (7)

This follows from the Hardy point-evaluation estimate at radius <=p(1+delta0)<1 and Cauchy-Schwarz, with bounded J_B. The j>=N tail at tau=c/T is o(||f||_tau^2) whenever Nc>D0, by summing the geometric ratios O(S) and S=exp(-c/tau).

For tau=c/T with c>C, every fixed j>=1 term is o(||f||_tau^2) by (6) and C(p^j)<=j C. The tail is small by (7). Thus both shifts are positive definite, including the nonnegative shift-zero correction, and raw Stieltjes follows by independent lognormal multiplication since tau<2log q. This establishes the upper bound in (2), uniformly on all signed paths. Admissible tau are closed and upward closed as previously.

## 3. Dominant-first-atom lower witnesses

Use shift one and f_tau=z^floor(beta/tau)/O_tau for beta>=0 fixed, so ||f_tau||_tau=1. Write

    I_j=||D_(p^j) f_tau||_tau^2,
    E_j=C(p^j)-2d beta j,
    R_tau=[r d/dr log ||D_r f_tau||_tau^2]_(r=p).

Then tau log I_j->E_j and tau R_tau->2(beta-log(1+p)), by the pure-lattice concentration calculation. The exact j=1 part of (5), including both l=1,k=0 and l=0,k=1, is

    p J_B(0) I_1 [ -Z/(1-p) + A(J_B'(0)/J_B(0)-R_tau) ].     (8)

The j=0 part is J_B(0). For fixed j>=2, retaining the monomial in (6) gives upper exponential rate E_j-jc at tau=c/T, since Z^l X^k<=S^j. The whole j>=N tail tends to zero by (7). If the bracket in (8) is negative, of magnitude at least a constant times S, its contribution dominates the baseline and all higher terms whenever

    0<c<C-2d beta,   c+2d beta>Delta.                         (9)

Indeed it grows at rate at least E_1-c>0, and strict concavity gives C(p^j)-C(p)<=(j-1)Delta. Consequently (9) makes E_j-jc<E_1-c for each fixed j>=2. For every fixed tau the form is continuous on H^2, so the negative witness has a finite polynomial approximant. Upward closure forces tau_*>c/T.

For the uniform lower order in (1), choose beta strictly between Delta/(2d) and C/(2d), on the side of beta_*=log(1+p) specified by sign A. If A=0 either such choice is allowed. Take any sufficiently small fixed c>0 satisfying (9). The A-dependent term in (8) is then nonpositive and, if A!=0, at most -m X/tau for a uniform m>0 when tau is small. This uses the derivative limit and uniform boundedness of J_B'/J_B. The Z term is also nonpositive, and the magnitude of the bracket is at least m' S. The argument after (9) is uniform, giving (1).

If A<=0, take beta=0 instead. The bracket is again <=-m' S, since tau R_tau->-2log(1+p). Every c with Delta<c<C satisfies (9). Sending c up to C proves the exact limit in (2).

## 4. Positive-side critical window

Assume A>0. First suppose Z/(AT)->kappa<infinity. Then S=A(1+O(T)), so tau log(1/A)->c at tau=c/T. The bracket in (8), divided by AT, tends to

    -kappa/(1-p) - 2(beta-beta_*)/c.

It is strictly negative when 2(beta-beta_*)>-kappa c/(1-p). Because S=O(AT), this is sufficient for the magnitude condition following (8). Combining with (9), we need

    beta>=0,
    2d beta<C-c,
    2d beta>Delta-c,
    2d beta>U-r c.                                           (10)

There exists beta satisfying these conditions whenever 0<c<C and (1-r)c<L. The Delta condition leaves room because Delta<C; the U condition is precisely (1-r)c<L. For r>=1 the latter holds automatically. Taking the supremum of permissible c gives H_+(r). For r>=U/C, H_+(r)=C (including equality, by taking strict c<C). A mere liminf bound on kappa works by the same upper estimate of the bracket.

If Z/(AT)->infinity, then S/Z->1. Use beta=0 and Delta<c<C; (8) is <=-Z/[2(1-p)] for small S because Z>>A/tau and J_B'/J_B is bounded. The magnitude requirement and (9) hold, so the same exact limit follows. These prove (3).

## 5. Upper bound on A>0 when the negative lattice mass is subcritical

We prove (4) if Z/(AT)->0. Fix c>d^2/2 and tau=c/T. Then Z tau/A->0 and tau log(1/A)->c. Truncate (5) at total j<=N, with (N+1)c>D0.

For fixed j=l+k, undo the Gaussian diagonal congruence. With phi_(tau,s) the Gaussian density of mean mu_s=(s-1/2)tau and variance tau, the term indexed by l,k corresponds to the signed density

    a_l A^k p^(sj) sum_(h=0)^k J_h/(k-h)!
        prod_(t=1+l-s)^(k-h+l-s) (partial_y+t)
             phi_(tau,s)(y+jd),                              (11)

where J_h=[xi^h]J_B(xi). This follows by integration by parts on each exponential moment, as in the W<=0 crossover proof. Since a_l=(-Z)^l/(p;p)_l, group all terms with the same j and extract the positive common factor A^j p^(sj) tau^(-j) phi_(tau,s)(y+jd). The remaining polynomial P_(j,s)(z,tau), with z=y+jd-mu_s, has degree <=j. Its coefficients converge, for each fixed j, to those of

    (-z)^j/j!.

In fact the summand l=0,h=0 has this leading term since J_B(0)->1. Every l>=1 summand has the extra factor (-Z tau/A)^l/(p;p)_l->0; every h>=1 term has an extra positive power of tau and bounded J_h. The finite derivative polynomial recursion is exactly the one in the positive-side density proof. Thus for any fixed delta>0 all j=1,...,N polynomials are positive and >=|z|^j/(2j!) on z<=-delta, for sufficiently small S; they have common bounds M_N(1+|z|)^j elsewhere. The j=0 polynomial is J_B(0)>0.

The ratio of successive common weights before tau^(-j) is

    A p^s phi_(tau,s)(y+jd)/phi_(tau,s)(y+(j-1)d)
        =p^s exp[(-tau log(1/A)+d^2/2-d z)/tau].

Choose delta>0 with c>d^2/2+2d delta, and use tau log(1/A)->c. After the last certified index z<=-delta all successive ratios are exponentially small uniformly in y. If a positive certified index exists and is followed by others, its z lies in (-delta-d,-delta], so its polynomial magnitude dominates the finite remainder after multiplication by these ratios. If no such index exists, compare with the j=0 baseline using t=z_1+delta>0 and the additional exp(-dt/tau) factor to absorb polynomial growth on the right tail. This is precisely the finite signed-density comparison; the uniform polynomial coefficient convergence established above handles the alternating B terms. The truncated density is therefore pointwise at least (1-o(1))J_B(0) phi_(tau,s)(y), uniformly on the real line. Its normalized Hankel form has that positive baseline margin.

By (7), the entire omitted operator tail is o(||f||_tau^2), so both full forms are positive. Sending c down to d^2/2 and combining with the general upper C proves (4).

## 6. Status

The signed-lattice series argument proves a uniform order from W>=0, an exact constant on the entire nonpositive A sector, and an exact plateau on the positive side above a critical signed ratio. For W<=0 the previously proved crossover is instead linear far from the origin's logarithmic window, so the sign of W is decisive. No computational experiment enters these proofs. The sharp functions on the remaining positive-side and nonplateau critical sectors, exact linear constants, external priority, and independent mathematical reviews remain unresolved. Original Sokal 6.5(b) is unchanged.
