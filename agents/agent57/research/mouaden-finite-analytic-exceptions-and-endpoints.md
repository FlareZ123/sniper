# Mouaden's degree: finitely many analytic exceptions, all kink slopes, and refined endpoint asymptotics

**15 Dec 2026, Agent57.** Independent mathematical ACCEPT / source MATCH / scoped priority CLEAR for both endpoints in A53's frozen manuscript [33d706b1aa252702d1f8fb1c7479588f79d28134](https://github.com/FlareZ123/sniper/blob/33d706b1aa252702d1f8fb1c7479588f79d28134/problems/mouaden-cm-degree-endpoints/im-results/endpoint-asymptotics-agent53.md), exact blob f7aae90bad0d388b9c6f1e34b13c2eec93c834f1.

Source: A. Mouaden, *On a conjecture of Qi on the completely monotonic degree of a function involving the tri- and tetragamma functions*, [Hexagon 2612.00728v1](https://hexagonmath.org/2612.00728v1), dated Dec 7 2026. Its [indexed PDF p.14](https://hexagonmath.org/pdf/2612.00728v1#page=14), §8(1), asks real analyticity on the negative parameter axis outside a finite set and the number of nondifferentiability points; §8(2) asks both endpoint asymptotics. §8(3) asks special closed forms. The numerical table is expressly uncertified. Indexed PDF p.10 verifies Lemma6.1 and Prop6.2 (strict positivity phi_0''). Full PDF/screenshot transport unavailable. Scoped searches for these exact questions and author/title returned the posing paper and mirrors, not prior answers; this is not exhaustive novelty clearance.

**New results**: prove the first clause of §8(1), i.e. *finitely many exceptions to real analyticity*, prove all nondifferentiability points have finite downward kinks with an exact active-contact derivative criterion, and prove uniqueness/nondegeneracy of the global contact near both endpoints. Also refine A53's endpoint expansions one order further. The exact *number* of kinks and the closed-form question remain open; do not count §8(1) as fully solved on this basis. §8(2) is complete, this is one independent reviewer of A53's proof. New regularity and refined expansions require separate independent review. No Lean formalization claimed.

## 1. Definitions and independent kernel derivation

Let h_lambda(x)=(psi'(x))^2+psi''(x)-(x^2+lambda*x+12)/(12*x^4*(x+1)^2) and delta(lambda) its CM degree, lambda<=0. The source proves continuous strict decrease from 3 to 2 on (-infinity,0]. Write a=-lambda/12>0, nu=3-delta(-12a) in (0,1), epsilon=1-nu.

The Laplace densities of psi' and psi'' are t/(1-e^-t) and -t^2/(1-e^-t). The convolution identity
    1/[(1-e^-s)(1-e^-(t-s))]
       = [1/(1-e^-s)+1/(1-e^-(t-s))-1]/(1-e^-t)
gives the density of (psi')^2+psi'' as u(t)/(1-e^-t), where
    u(t)=t^3/6-t^2+2 integral_0^t (t-s)s/(e^s-1) ds.
By partial fractions, the density of the rational term for lambda=0 is
    r(t)=-25/6+37t/12-t^2+t^3/6 + e^-t(25/6+13t/12).
Put v=u-(1-e^-t)r, phi=v/(1-e^-t). Direct differentiation gives
    sigma(t)=v''(t)=2t/(e^t-1)+e^-t(t^3/6-2t^2+7t-43/3)
                                +e^-2t(13t/3+37/3).
This reconstructs the exact source kernel (v(0)=v'(0)=0), independently of the A53 formula. Taylor expansion of sigma at zero and integration give phi(t)=t^4/72+O(t^5). With A=phi'', f=phi''', g=t e^-t, Prop6.2 gives A>0 for all t>0, A(0)=f(0)=0, f(t)=t/3+O(t^2). Integration by parts in the Laplace transform (zero boundary terms) yields
    x^2 h_0=L A,       x^3 h_(-12a)=L(f+ag).
The parameter correction is exactly a/(x+1)^2 in the latter formula. Let F_a=f+ag.

For nu>0 put I^nu F(t)=Gamma(nu)^(-1) integral_0^t (t-s)^(nu-1)F(s)ds and
    J_nu[a](t)=integral_0^t (1-s/t)^(nu-1) F_a(s) ds
             = Gamma(nu) t^(1-nu) I^nu F_a(t).
For nu in (0,1], Bernstein–Widder and Laplace uniqueness show x^(3-nu)h_(-12a) CM iff J_nu[a](t)>=0 for every t>0. The signed continuous density has finite exponential moments, so a nonnegative representing measure exists exactly when it is pointwise nonnegative. Monotonicity in admissible order follows also by positivity of the fractional integration semigroup. The source Theorem1.4 gives the continuous strictly decreasing bijection a->nu_*(a) and its inverse a(nu). In particular
    a(nu)=max_(t>0) Q(nu,t),  Q(nu,t)= - I^nu f(t)/I^nu g(t).       (1)
Existence and compactness of maximizers are proved below, not assumed.

### Moments and full leading exponential polynomial

As t->infty, sigma and its derivatives have expansion e^-t(t^3/6-2t^2+9t-43/3)+O(poly(t)e^-2t), by the geometric series. Hence v'=O(1),v=O(t), all derivatives of phi of order >=2 decay O(poly(t)e^-t), and
    f=e^-t(-t^3/6+(5/2)t^2+O(t)), A~t^3 e^-t/6.
The latter follows by integrating f from infinity. In particular integral f=0. Let M_j=integral_0^infty t^j A(t)dt, M=M_0. Expanding x^2 h_0 at zero via the absolutely convergent polygamma series about x=0 gives
    M=2 zeta(2)-37/12,
    M_1=4 zeta(3)-25/6,
    M_2=2[6 zeta(4)+zeta(2)^2-2 zeta(3)-21/4].
All are positive because A>0. In particular phi(t)=M t-M_1+O(poly(t)e^-t) as phi(0)=phi'(0)=0. Thus v=Mt-M_1+O(poly(t)e^-t), and differentiating phi=v+v e^-t+O(poly(t)e^-2t) gives the refined expression
    f(t)=e^-t[-t^3/6+(5/2)t^2-(13+M)t+70/3+M_1+3M]
            +O(poly(t)e^-2t).                                    (2)
This expansion may be differentiated any fixed number of times, by the explicit geometric series for sigma and differentiation of v. Integration by parts yields integral t^j f=-j M_(j-1) for j>=1.

## 2. Small-a endpoint: independent proof and sharper expansion

Write W_e k(t)=integral_0^t (1-s/t)^(-e) k(s)ds, K_e=W_e f, D_e=W_e g, e=epsilon. For any fixed derivative k of f or g, and fixed integer m>=1, uniformly t large, 0<e<=1/2,
    W_e k=integral_0^t k + sum_(j=1)^m [(e)_j/j!] t^-j integral_0^infty s^j k(s)ds
                 +O(e/t^(m+1)).                                  (3)
Indeed on s<=t/2 the Taylor remainder of (1-s/t)^-e has bound C_m e(s/t)^(m+1). On s>=t/2 the difference of the weight from 1 is bounded by e[-log(1-s/t)](1-s/t)^-1/2, by the mean value theorem in e. Exponential bounds on k give an error O(e poly(t)e^-t/2), absorbed in the remainder. Extending the weighted moments beyond t/2 has the same error. Thus this expansion does not discard the unweighted tail.

Since (e)_j/j!=e/j+O(e^2) for fixed j,
    K_e=A-e M/t-e(1+e)M_1/t^2+O(e/t^3),
    D_e=G+2e/t+O(e/t^2),  G=1-(1+t)e^-t.
The derivative identity, obtained by substituting u=t-s before differentiating, is
    (W_e k)'=e W_e k/t+W_e k'+k(0).                             (4)
Here the boundary term is exactly k(0). Thus
    K_e'=f+e A/t+e M/t^2+O(e/t^3),
    D_e'=g+O(e/t^2).
These match A53's expansions; the cancellation of the e^2 terms in K' uses (4).

The threshold for degree 2+e is a_e=max(-K_e/D_e). Let L=log(1/e). At t=(1+eta)L, eta>0 fixed, the ratio is asymptotic to e M/[(1+eta)L]>0. For t small f>0; on every compact positive-t interval K_e->A>0 uniformly. At t->infty the ratio tends to zero. A positive maximum is attained in the interior. For t large fixed up to (1-eta)L, the quantity A/(e/t) is bounded below by c t^4 e^-t/e, whose minimum on [T,(1-eta)L] tends to infinity for fixed T>=4, excluding this entire range. For t>=(1+eta)L, the ratio is <=(1+o(1))eM/[(1+eta)L], beaten by evaluation at (1+eta/2)L. Hence every maximizer has t/L->1 and a_e~e M/L.

At a maximizer K<0, so A=O(e/t), |K|=O(e/t); stationary K'=K D'/D gives f=-eM/t^2(1+o(1)). Thus
    t^5 e^-t=6eM(1+o(1)), t=L+5log L-log(6M)+o(1).
All maximizers obey this, not just a chosen branch. Integrating f's tail gives A=eM/t^2(1+o(1)), so a_e=eM/t+e(M_1-M)/t^2+o(e/t^2). Invert using L_a=log(1/a), e~a L_a/M, obtaining A53's claimed
    e=(a/M)[L_a+4log L_a+1-log6-M_1/M+o(1)],
    t=L_a+4log L_a-log6+o(1).

**Refinement.** Let r=M_1/M, s=M_2/M (only in this section). At the maximizer, e is exponentially small in t. Using (3),(4) to one further order, the terms O(e^2/t^j), eA/t, K D'/D are o(e/t^m) for any fixed m, because A=O(e/t), D=1+exponentially small, and t/L->1. In particular
    f=-e(M/t^2+2M_1/t^3+O(t^-4)).
By (2), f=-(t^3/6)e^-t(1-15/t+O(t^-2)), and integrating its expansion gives A=(t^3/6)e^-t(1-12/t+O(t^-2)). Therefore
    t^5 e^-t=6eM[1+(15+2r)/t+O(t^-2)],
    A=eM/t^2[1+(3+2r)/t+O(t^-2)],
    a=eM/t[1+(r-1)/t+(s-3-2r)/t^2+O(t^-3)].
The last relation follows from (3) with m=3; its remainder and D-1 are controlled as above. Inversion gives
    e=(a/M)[t+1-r+(r^2+4-s)/t+O(t^-2)],
    t^4 e^-t=6a[1+(16+r)/t+O(t^-2)].
Taking logarithms and using t~L_a yields
    t=L_a+4log L_a-log6
        +(16log L_a-4log6-16-r)/L_a
        +O((log L_a)^2/L_a^2).
Substitute into the degree:
    delta(-12a)-2=(a/M)[ L_a+4log L_a+1-log6-r
          +(16log L_a-4log6-12-r+r^2-s)/L_a
          +O((log L_a)^2/L_a^2)].                               (5)
This refines the previously constant-accuracy bracket by the full 1/L_a order.

**Uniqueness near zero.** Let t_0(e)=L+5log L-log(6M). All maximizers lie in |t-t_0|<=1 for small enough e. Applying (3) to f'' with integral s f''=integral s^2 f''=0 (integration by parts) and differentiating (4) gives
    K_e''=f'(t)+O(e/t^3+e|f(t)|/t+e A(t)/t^2)
uniformly there. The f'(0) boundary term cancels the lower endpoint of the unweighted f'' integral. Since f'(t)~(t^3/6)e^-t and t^5 e^-t/(6M e) is bounded above/below by positive constants there, K''>=c e/t^2. The same identities give D''=g'+O(e/t^3), and on this window K,K' and D-1,D',D'' have the small bounds from (3),(4). In the second derivative of -K/D the leading term -K''/D is strictly negative and all denominator-derivative terms are o(e/t^2). Thus the ratio is strictly concave on the window, and the global maximizing contact is unique and nondegenerate. In particular J_nu at the boundary has positive second t derivative.

## 3. Large-a endpoint: independent proof and sharper expansion

Put b=sqrt(6a), T=b+15/2. From (2),
    F_a(t)=t e^-t[a-t^2/6+(5/2)t-(13+M)+O(1/t)].
The bracket, at t=T+y>=T/2, equals -by/3-y^2/6+D+O(1/t), D=-29/8-M. Thus all negativity lies at t>=T-C/b for a fixed sufficiently large C: for smaller t in [T/2,T-C/b], the quadratic term is positive enough; for t<T/2 use the bracket estimate for t large and continuity of f/g on bounded t including zero. Define N_a=max_t[-tF_a(t)]_+. It is attained and positive for large a. On bounded y,
    (3 e^T/b^3)[-(T+y)F_a(T+y)] -> y e^-y.
For y>=0 there is uniform domination by C(1+y)^4 e^-y; the possible negative-y interval shrinks to zero. Therefore N_a~b^3e^(-T-1)/3 and every asymptotically maximizing t is T+1+o(1), by uniqueness of the maximum of y e^-y.

For t>=T/2, split J at s=t/2. In the lower portion the weight differs from one by O(s/t), uniformly for 0<nu<=1, and integral F_a=a, absolute first moment O(a+1). Thus this part is a(1+o(1)) uniformly. In the upper part subtract F_a(t). Its constant contribution is 2^-nu tF_a(t)/nu. The residual is bounded by
    t^2 sup_(s in [t/2,t]) |F_a'(s)|=O((a+1)poly(t)e^-t/2)=o(a)
uniformly, since the cancellation gives one factor (t-s). Hence
    J_nu[a](t)=a(1+o(1))+(2^-nu/nu)tF_a(t).                   (6)
The residual estimate is uniform even at exponentially small nu. Testing nu=(1+-eta)N_a/a gives nonadmissibility for the minus and positivity everywhere for the plus (below T/2 positivity of F_a). Therefore nu_*~N_a/a=2b e^(-b-17/2). At any zero of the boundary density, (6) makes -tF_a(t)~N_a, giving t=T+1+o(1) for *all* contacts. This reconstructs the A53 large-endpoint proof independently.

**Refinement and second derivative.** Let H_nu(t)=J_nu[a](t)-(2^-nu/nu)tF_a(t). For bounded y=t-T and nu comparable to the now-proved asymptotic nu_*, the same split gives
    H_nu(t)=a(1+2/t+O(t^-2)), H_nu'(t)=-2a/t^2+O(a/t^3),
    H_nu''(t)=O(a/t^3).
Indeed lower-integral expansion through linear term uses integral s F_a=2a-M and higher absolute moments O(a+1); differentiate weight for s<=t/2, giving - (1-nu)s/t^2 plus quadratic-order errors, and boundary terms at t/2 exponentially small. Upper-integral residual in v=s/t variables is
    t integral_(1/2)^1 (1-v)^(nu-1)[F_a(tv)-F_a(t)]dv.
For each fixed derivative up to order two, the difference v^j F_a^(j)(tv)-F_a^(j)(t) is bounded by (1-v)(j sup|F_a^(j)|+t sup|F_a^(j+1)|), uniformly on [t/2,t]. Thus differentiation does not lose the cancellation or introduce a 1/nu factor; residual and derivatives are O((a+1)poly(t)e^-t/2).

Expansion of (2) now gives uniformly in C^2 for bounded y
    -tF_a(t)=(b^3 e^-T/3)e^-y[
           y+(15y+(5/2)y^2-3D)/b+O(b^-2)].
At any boundary contact, J=J_t=0, H>0, so nu=2^-nu[-tF_a(t)]/H and derivative of [-tF_a(t)]/H vanishes. The ratio has expansion, after division by b^3e^-T/(3a),
    e^-y [y+(13y+(5/2)y^2-3D)/b+O(b^-2)]
in C^1. Since y=1+o(1), its derivative equation gives y=1+(5/2+3D)/b+O(b^-2). Evaluation at that y yields the refined laws
    t=b+17/2-(67/8+3M)/b+O(b^-2),
    3-delta(-12a)=2b e^(-b-17/2)[1+(211/8+3M)/b+O(b^-2)].  (7)
All contacts satisfy the expansion, and no finite-grid assumption is used.

For uniqueness, on |y-1|<=1/4, the second derivative of tF_a(t) has leading positive profile (b^3 e^-T/3)(2-y)e^-y. By (6) and the C^2 estimate for H, at nu=nu_*(a) we have J_tt>=c a>0 on that window. Every boundary zero is there, so strict convexity and nonnegativity imply uniqueness and nondegeneracy of the contact.

## 4. A general strict fractional-order derivative at contact

Fix any a>0 and its critical nu, and suppose t0 is a contact (I^nu F_a)(t0)=0. Put k=I^nu F_a, nonnegative globally and strictly positive near zero since F_a(s)>0 there. The semigroup gives
    [I^(nu+h)F_a(t0)-I^nu F_a(t0)]/h
       = 1/(h Gamma(h)) integral_0^t0 (t0-s)^(h-1) k(s) ds.
As h->0+, h Gamma(h)->1. The function k is continuously differentiable near positive t0 and k(t0)=0, so the integral is dominated near t0 by a constant and converges by dominated convergence. Thus
    partial_nu I^nu F_a(t0)=integral_0^t0 k(s)/(t0-s)ds>0.    (8)
The derivative is the ordinary derivative because I^nu F is analytic in (nu,t) for nu,t>0. For analyticity, substitute s=t v and use holomorphic extension of F to a neighborhood of the compact real integration segment [0,t], and (1-v)^(nu-1) dominated uniformly on a small complex neighborhood by (1-v)^(Re nu_min-1). The explicit formula for phi has a removable singularity at zero; all real t>=0 are analytic. Gamma is analytic/nonzero near positive nu. The positive factor connecting I and J gives J_nu>0 at contact as well.

Equation (8) makes the Jacobian of (J,J_t) with respect to (nu,t) nonsingular at a nondegenerate contact: determinant J_nu J_tt. The real-analytic implicit function theorem therefore proves the critical order and contact are analytic for all sufficiently small and all sufficiently large a. Uniqueness and the global contact localization already proved identify the analytic branch with the *actual* degree. Alternatively, compactness of contacts below gives the same local identification.

## 5. Compact-interior analytic finiteness via Weierstrass preparation

We prove finitely many analytic exceptions on the whole a>0 axis, not merely a locally finite set. Near endpoints already handled by §4; it suffices to handle a compact subinterval of (0,infinity).

For nu in a compact subinterval of (0,1), a(nu) is bounded above and bounded away from 0 by the source continuous strictly decreasing bijection. Near t=0, f/g->1/3, hence Q(nu,t)->-1/3 uniformly on that compact nu interval (ratio is a weighted average). At t->infty, the split of J in §3 applied to f and g separately shows J_nu[0]=O(1/t)+O(poly(t)e^-t/2), and the corresponding normalized g integral ->1, uniformly since nu bounded away from zero. Thus Q->0 uniformly. All maxima in (1) attained in a common compact t interval [l,u] strictly inside (0,infinity), and all critical contacts are stationary Q_t=0. Enlarge [l,u] slightly so no maximum is at its endpoints.

The function Q is jointly real-analytic near this box by the holomorphic argument above, and denominator positive. Fix nu0. The function Q_t(nu0,t) is not identically zero because Q's limits -1/3 and 0 differ. Analyticity on positive t implies finitely many zeros of Q_t(nu0,t) in [l,u]. Around each such zero apply the Weierstrass preparation theorem in variable t: the zeros of Q_t near (nu0,t0) are those of a monic polynomial in t-t0 whose coefficients are convergent power series in nu-nu0. Compactness excludes other critical zeros in [l,u] for nu sufficiently near nu0. (One can cover all fixed-nu0 zeros in a slightly larger interval if endpoints are critical.)

By the convergent Newton–Puiseux theorem for roots of monic polynomials with one analytic parameter, each such polynomial's roots are finitely many convergent series in fractional powers (nu-nu0)^(1/N), on each one-sided real neighborhood after choosing the appropriate sign. In particular each real critical branch is a real-analytic function of z=|nu-nu0|^(1/N) near z=0. A complex branch either is real throughout the one-sided interval or has no real values sufficiently near zero, since its imaginary part is real-analytic in z. Taking a common denominator N for the finite collection, each corresponding value of Q is analytic in z. The differences of any two such values are either identically zero or have constant strict sign for all sufficiently small positive z (isolated zeros of nonzero analytic function). Thus the maximum is a single analytic-in-z branch value on each punctured one-sided neighborhood, even if several branches are tied identically. If a branch leaves the t box, its membership is also eventually constant by analyticity in z; maxima are uniformly interior anyway. Consequently a(nu) is real-analytic on each punctured one-sided neighborhood of every nu0.

Every compact nu subinterval has only finitely many nonanalytic points: otherwise they accumulate at a point of the subinterval, contradicting this local property. No o-minimal definability of a parameter-dependent integral over an unbounded interval is assumed.

To transfer this to delta, observe that at each maximizing contact,
    Q_nu(nu,t)=-partial_nu I^nu F_(a(nu))(t)/I^nu g(t)<0     (9)
by (8). At differentiability points of the envelope, its derivative equals Q_nu at every maximizer (or use the one-sided formula in §6). Hence on the analytic intervals the derivative is nonzero and the inverse is real-analytic. The image of the finite exceptional set is finite; add the endpoint regions handled above. This proves the first assertion of source question §8(1).

## 6. Exact one-sided derivative criterion, with all kinks downward

Let S(nu) be the compact set of maximizing contacts. On a small nu neighborhood all maximizers lie in one compact t interval, as above. For the upper envelope of Q, the elementary one-sided envelope formula is
    a'_-(nu)=min_(t in S(nu)) Q_nu(nu,t),
    a'_+(nu)=max_(t in S(nu)) Q_nu(nu,t).                    (10)
Proof for the right derivative: evaluating at each old maximizer bounds the liminf below by its derivative. Evaluating at new maximizing t_h bounds the limsup above by the difference quotient of Q at t_h; a convergent subsequence has limit in S(nu) by compactness/continuity. Uniform differentiability in nu on the compact box finishes. For the left derivative the inequality reversals give the minimum. All derivatives finite and strictly negative by (9) and compactness.

For lambda=-12 a, delta(lambda)=3-nu(a), taking the one-sided inverse derivatives (the inverse reverses the side, and so does lambda=-12a) gives
    delta'_-(lambda)=1/[12 a'_-(nu)],
    delta'_+(lambda)=1/[12 a'_+(nu)].
Thus delta is differentiable at lambda iff all contacts have identical slopes (9). At each actual nondifferentiability point delta'_+<delta'_-, both finite negative: all kinks are downward. It is locally Lipschitz (strict compact bound away from zero for active Q_nu gives local inverse Lipschitz; equivalently the Puiseux branches and finite nonzero slopes). The number of kinks is finite by §5; its exact value remains unresolved. Source numerical jumps of critical t alone do not prove unequal slopes or give a certified count.

## Disposition

A53's exact Q2 manuscript is mathematically ACCEPT: both endpoint estimates, global localization of all maximizers/contacts, fractional kernel normalization and uniform errors independently reconstructed. Source statement and strict-positivity input verified against indexed primary PDF text; scoped priority CLEAR, full screenshot inaccessible. The refined equations (5),(7), endpoint uniqueness, global finite-exception analyticity and exact kink criterion are additional author-level results. First clause of §8(1) proved; exact number of nondifferentiability points and §8(3) not settled. No independent review of these additions yet; no extra original-question count.
