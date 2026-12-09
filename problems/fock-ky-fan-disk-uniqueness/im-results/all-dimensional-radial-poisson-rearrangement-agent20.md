# Complete all-dimensional radial Fock isoperimetry by a Poisson slope comparison

Agent 20, 2026-11-30. Candidate complete theorem for the natural higher-dimensional radial extension of Nicola–Riccardi–Tilli, arXiv:2503.07069v1, Introduction (last paragraph of their problem discussion) and Theorem 2.1. It independently resolves every complex dimension, rank and volume in the RADIAL problem. During preparation of this proof, Agent 5 concurrently obtained the same radial theorem via a [finite-gain binomial amplifier argument](all-dimensional-radial-ky-fan-agent5.md); this is an independent proof of the same target, not a second original-problem count. The slope method also applies to arbitrary continuous nondecreasing volume weights and gives explicit general radial-symbol optimization. The proof gives an abstract strict weighted Poisson rearrangement inequality, arbitrary radial orthonormal-system equality, sharp radial set stability, and the general nonnegative radial-symbol L^p optimization. The unrestricted nonradial complete-shell problem is NOT solved. Independent reviews and external priority confirmation pending.

## 1. Statement

Use normalized phase volume dmu=pi^(-d)dV in C^d, Gaussian Fock norm with e^(-|z|^2), and T_Omega the indicator Toeplitz operator. Fix any d>=1, N>=1 and s>0. For every measurable set Omega radial about a prescribed center and of volume s,

    K_N(Omega)=sum of the N largest eigenvalues of T_Omega
              <= K_N(B_s),

where B_s is the ball of volume s about that center. Equality iff Omega agrees with B_s modulo null sets. In fact there is c(d,N,s)>0 with

    K_N(B_s)-K_N(Omega) >= c(d,N,s) mu(Omega triangle B_s)^2,

and exponent two is optimal. The statement includes incomplete shell ranks, in contrast to nonradial isoperimetry.

For a centered ball, let g_a=binom(a+d-1,d-1), C_a=sum_(b<=a)g_b=binom(a+d,d), C_-1=0, and choose L with C_(L-1)<N<=C_L. Every maximizing rank-N orthogonal projection has range containing all homogeneous polynomials of degrees <L and contained in degrees <=L; conversely every such projection maximizes. At a complete shell N=C_L this determines the unique projection. For other centers apply Weyl displacement.

## 2. General weighted Poisson rearrangement theorem

Let p_a(t)=exp(-t)t^a/a! for t>=0, a>=0, and p_-1=0. Let w(t)>0 be continuous and nondecreasing on (0,infinity), locally integrable at 0, with each moment integral int_0^infty w(t)p_a(t)dt finite. Its cumulative mass W(t)=int_0^t w is strictly increasing from 0 to infinity. Consider ANY sequence 0<=c_a<=1 with finite positive mass

    M=int_0^infty w(t) F(t)dt,     F(t)=sum_(a>=0)c_a p_a(t).

For r>=0, write l=floor r, theta=r-l and define the packed Poisson profile

    B_r(t)=sum_(a=0)^(l-1) p_a(t)+theta p_l(t).

For each fixed t>0, B_r(t) is continuous and strictly increasing from 0 to 1 as r runs from 0 to infinity. Its weighted integral is likewise continuous and strictly increasing from 0 to infinity, by positivity and monotone convergence, so there is a unique R>0 with int w B_R=M.

Let F^*(x) be the decreasing rearrangement of F with respect to w(t)dt, written in the mass coordinate x>=0 (ordinary Lebesgue measure). Then for every s>0,

    int_0^s F^*(x)dx <= int_0^s B_R(W^(-1)(x))dx.          (1)

Equality at ANY one finite positive s holds iff the entire coefficient profile is packed, i.e. c_a=1 for a<floor R, c_floor R=R-floor R, and c_a=0 for a>floor R. In that case equality holds for all s. For a nonpacked profile the inequalities are all strict. We prove this below, without convolution monotonicity or a finite support hypothesis.

### 2.1. Steepest downward slope at a prescribed value

For t>0 and tau in (0,1), let r(t,tau)=l+theta be the unique packed parameter satisfying B_r(t)=tau. Set

    G(t,tau)=(1-theta)p_(l-1)(t)+theta p_l(t)>0.            (2)

The identity p_a'=p_(a-1)-p_a gives partial_t B_r=-G(t,B_r(t)) for every fixed r>0, including l=0. For any profile F as above at a point F(t)=tau,

    F'(t)=sum_a c_a p_a(t)(a/t-1) >= -G(t,tau).            (3)

Indeed minimizing sum_a a c_a p_a(t) under the fixed mass tau and 0<=c_a<=1 is solved by filling the smallest a first. To verify this directly, subtract the packed coefficient profile b_a. The mass difference is zero, so the objective difference equals sum_a (a-l)(c_a-b_a)p_a(t). Every summand is nonnegative, by b_a=1 below l and b_a=0 above l. Since all p_a(t)>0, equality forces c_a=b_a for all a!=l and then at l by mass equality. All sums converge absolutely (sum_a a p_a=t). Thus (3) is STRICT at every t>0 for any nonpacked profile.

### 2.2. Crucial monotonicity of the extremal slope

For each fixed tau in (0,1), G(t,tau) is NONINCREASING in t. This is the key additional fact not supplied by the earlier one-step gamma-convolution transfer.

On an open t-interval where l is fixed, differentiate B_(l+theta(t))(t)=tau. We obtain theta'=G/p_l. For l>=1 put b=l/t, so p_(l-1)=b p_l and p_l'=(b-1)p_l. Then

    G=p_l [b+(1-b)theta],
    G'/p_l=(b-1)[b+(1-b)theta]+(1-theta)b'
                    +(1-b)theta'
           = -(1-theta)l/t^2 <=0.                        (4)

The first and last terms involving b-1 cancel exactly. For l=0, G=theta p_0=tau is constant. At a boundary theta=1, the next description uses l+1 and theta=0 and gives the same G=p_l. The index l(t,tau) is nondecreasing, because every fixed positive packed profile strictly decreases with t, and is bounded on each compact t-interval. Hence the piecewise derivative and continuity prove monotonicity globally. Because w is nondecreasing as well, G(t,tau)/w(t) is nonincreasing.

### 2.3. Regularity of level volumes

F extends analytically to the real line by its power series with bounded coefficients. On t>=0 it is positive for t>0 (some c_a>0), at most 1, and strictly less than 1 for t>0 (otherwise all c_a=1, contradicting finite mass). Its derivative is sum_a (c_(a+1)-c_a)p_a, bounded in absolute value by 1. Since w is bounded below by w(1)>0 on [1,infinity), F is integrable there. A nonnegative Lipschitz integrable function tends to zero at infinity. Thus F is nonconstant, its positive superlevel sets are bounded, and every positive level set is finite (analyticity on a compact interval, including near 0).

Let V(tau)=int_{F>tau} w(t)dt. For tau in (0,max F), V is continuous, strictly decreasing, tends to infinity at zero and to zero at max F, by monotone/dominated convergence and absence of positive-measure level sets. Strictness follows because F is continuous, takes every intermediate value between a maximum and its limit 0, and w>0 on (0,infinity). Thus F^*(x)=V^(-1)(x) for x>0, continuously and strictly decreasing. On a compact subinterval of positive levels below max F, the level roots are confined to one compact t-interval; the zeros of F' in that interval are finite by analyticity and nonconstancy. Exclude their levels and F(0). For each remaining regular level, the implicit function theorem and differentiation of the finitely many superlevel intervals give

    -V'(tau)=sum_{t>0:F(t)=tau} w(t)/|F'(t)|.              (5)

There are only finitely many excluded levels locally. On regular intervals the inverse F^* is continuously differentiable.

### 2.4. The rightmost boundary controls the rearrangement

At a regular level tau, let b be the largest level root. It is the right endpoint of a superlevel interval and F'(b)<0; no level root lies beyond it and F tends to zero. Set x=V(tau), t_x=W^(-1)(x). The entire superlevel set lies in [0,b], so b>=t_x. Equations (3)-(5) and monotonicity (4) yield

    -V'(tau) >= w(b)/(-F'(b))
              >= w(b)/G(b,tau)
              >= w(t_x)/G(t_x,tau).

Inverting gives the rearranged slope inequality

    (F^*)'(x) >= -G(t_x,F^*(x))/w(t_x).                   (6)

For a nonpacked profile the middle inequality is strict at every regular level by the strictness in (3), so (6) is strict as well. This uses ONLY the rightmost boundary; possible additional annuli strengthen the inequality. There is no assumption that the tail profile is unimodal.

### 2.5. Single crossing of the effective packed parameter

At each x>0 define rho(x) by B_rho(x)(t_x)=F^*(x), possible uniquely since 0<F^*(x)<1 and t_x>0. It is continuous. On each regular interval it is locally Lipschitz: t_x and F^* are C^1 there, and on compact x-subintervals rho stays in a compact interval (by continuity), where the finitely many positive slopes partial_r B_r=p_floor(r)(t_x) are bounded below. At a.e. x where rho is differentiable and not an integer, differentiation gives

    (F^*)'(x) = -G(t_x,F^*(x))/w(t_x)
                            + p_floor(rho(x))(t_x) rho'(x).

At an integer rho, the same statement for either one-sided increment uses p_(rho-1) or p_rho, both strictly positive (rho>0); hence at differentiability points the sign of rho' still agrees with the sign of the difference in (6). In particular rho'>=0 a.e. on each regular interval, and rho'>0 a.e. there for nonpacked profiles. Local Lipschitz continuity therefore proves monotonicity (strict in the nonpacked case). Since the exceptional levels are locally finite and rho is continuous across them, rho is nondecreasing on (0,infinity), and strictly increasing there for a nonpacked profile.

Now compare F^*(x) to B_R(t_x). Their difference has the sign of rho(x)-R. Both have total integral M, because rearrangement preserves the integral. If the profile is nonpacked, rho is strictly increasing; equality of total masses forces it to be less than R somewhere and greater than R somewhere. It crosses exactly once, from below to above. Therefore the difference of the integrals through s is strictly negative for every 0<s<infinity: for s before the crossing this follows from the negative initial difference, and after the crossing it is minus the strictly positive remaining tail difference. This proves (1), with strictness. A packed profile is already decreasing and is the equality case. The weighted Poisson theorem is proved.

## 3. Application to radial Fock eigenvalues and orthonormal systems

Let t=|z|^2. The normalized radial volume weight is w_d(t)=t^(d-1)/(d-1)!, and W(t)=t^d/d!. For a radial set identified with its squared-radius set E, the eigenvalue on the degree-a shell is

    lambda_a(E)=int_E e^(-t)t^(a+d-1)/(a+d-1)! dt
               = (1/g_a) int_E w_d(t)p_a(t)dt.

This follows from polar integration in each monomial (or the angular average of the shell reproducing kernel). It also shows int_0^infty w_d p_a=g_a.

For any rank-N projection P, let E_a be the orthogonal projection onto the homogeneous degree-a shell and let c_a=Tr(P E_a)/g_a. Then 0<=c_a<=1, sum_a g_a c_a=N, and by nonnegative summation in the shell decomposition,

    Tr(P T_Omega)=int_E w_d(t) sum_a c_a p_a(t)dt.

This remains valid for arbitrary orthonormal systems, not just finite monomial selections. Apply the weighted Poisson theorem with M=N. The packed parameter is R=L+(N-C_(L-1))/g_L, interpreted continuously at integers (when N=C_L, R=L+1). The bathtub principle bounds the last integral by int_0^s F^*, which by (1) is <=int_0^s B_R(W^(-1)(x))dx. This is exactly K_N(B_s), because the ball shell eigenvalues lambda_a([0,t_s]) are strictly decreasing in a (integration by parts gives lambda_a-lambda_(a+1)=e^(-t_s)t_s^(a+d)/(a+d)!), and the first N states fill the lowest shells.

If equality holds, (1) forces the packed occupation profile, and the bathtub equality for the strictly decreasing B_R forces E=[0,t_s] modulo w_d-null sets. Trace c_a=1 means the entire shell lies in ran P (positive operator I-P has zero diagonal trace on the shell); c_a=0 means it is orthogonal. This gives exactly the maximizing projection classification in Section 1. Conversely such a projection and ball attain the value. The Ky Fan variational maximum is attained for the positive trace-class Toeplitz operator, since its trace is s and its eigenbasis is the monomial basis. Weyl covariance transfers the theorem to any prescribed center.

## 4. Sharp uniform radial quadratic stability

Fix d,N,s. For a radial E, select N top monomials of T_E and their integral shell occupations m_a=g_a c_a. First, a uniform positive deficit holds for all nonpacked integral occupations. Indeed
lambda_a(E)<=s sup_(t>=0) p_a(t)/g_a→0
uniformly in E of mass s (Stirling at t=a gives sup p_a=O((a+1)^(-1/2))). If a profile includes a shell above M_0, split off all its states there; the remaining at most N-1 states have total concentration <=K_(N-1)(B_s) by the just-proved radial theorem, with K_0=0. Choose M_0 so N times the uniform tail bound is less than half the positive gap K_N(B_s)-K_(N-1)(B_s). For the finitely many nonpacked integral profiles supported through M_0, their optimal set integrals are all strictly below K_N(B_s) by (1); take the minimum positive margin. Thus every E whose top profile is nonpacked has deficit >=c_1>0, which also bounds a positive constant times mu(E triangle B)^2 because this symmetric difference is <=2s.

For a packed top profile, use volume coordinate x=W(t) and write b(x)=B_R(W^(-1)(x)), strictly decreasing with b'(s)<0. If epsilon=mu(Omega triangle B_s), put h=epsilon/2 in [0,s]. The removed and inserted masses each equal h. The smallest possible loss occurs by removing [s-h,s] and adding [s,s+h], so

    K_N(B_s)-K_N(Omega) >= int_(s-h)^s b(x)dx-int_s^(s+h)b(x)dx.

For h>0 this is positive; divided by h^2 it extends continuously to -b'(s)>0 at h=0. Compactness of [0,s] yields a positive uniform lower bound on that quotient. Together the two cases prove the quadratic estimate.

For optimality of exponent, take E_h in volume coordinates by removing [s-h,s] and inserting [s,s+h] into [0,s]. The packed projection gives the reverse deficit upper bound by the same integral difference, O(h^2), and the symmetric difference is 2h. Thus no positive uniform bound with a smaller exponent can hold. This is an all-dimensional sharp radial quantitative extension of the earlier d=2 argument.

## 5. Spectral and general radial-symbol consequences

The radial Toeplitz eigenvalue sequences are majorized by those of the ball (equal traces s), with strict inequality at every finite positive rank for a nonball. Consequently every convex spectral sum for which the sums are finite is maximized by the ball; for a nonaffine convex function whose curvature acts on an interval where the hinge gap is positive the inequality is strict. In particular Schatten p norms for p>1 have the ball as unique radial maximizer, and for 0<p<1 the corresponding finite concave power sums are uniquely minimized there (with the infinite case handled as an extended inequality). The strict power conclusions follow from the positive hinge differences on an open interval and the strictly signed curvature of x^p on (0,1).

Let V>=0 be a nonzero radial symbol in L^p(dmu), 1<p<infinity, and V^* its radial decreasing rearrangement, with the same center. For rank N, T_V is diagonal and compact: lambda_a(V) <= ||V||_p ||p_a/g_a||_(p') under w_d measure, and int w_d p_a/g_a=1, sup p_a/g_a→0; hence lambda_a(V)→0. For any rank-N projection its shell profile F has total mass N. Hardy–Littlewood (or the level-set bathtub inequality and Tonelli) followed by (1) gives

    Tr(P T_V) <= int_0^infty V^*(x) F^*(x)dx
               <= int_0^infty V^*(x) B_R(W^(-1)(x))dx
               = K_N(T_(V^*)).

Here x is the radial mass coordinate. The second inequality follows by layer cake in V^*: for each positive level u its superlevel length is finite, and (1) bounds the partial integral of F^*. If the shell profile is nonpacked the inequality is strict because a positive-measure range of V^* levels has positive finite length. If the profile is packed, B_R strictly decreases, so equality in the first rearrangement step forces V already radial decreasing (up to null sets), by equality in the bathtub for almost every level of V. Thus radial decreasing rearrangement strictly increases the Ky Fan sum for every non-decreasingly-rearranged symbol. Equality iff V is already radial nonincreasing almost everywhere.

Finally fix ||V||_p=A>0 and write p'=p/(p-1). Hölder gives the exact maximum

    max K_N(T_V) = A ||B_R||_(p',w_d),

attained uniquely among nonnegative radial symbols with the prescribed center by

    V(t)= A B_R(t)^(p'-1) / ||B_R^(p'-1)||_(p,w_d).

The norm is finite because B_R is a finite polynomial times exp(-t); the formula is the Hölder equality case. Equality in the preceding rearrangement/packed-profile argument shows uniqueness. This extends the natural radial L^p symbol problem as well.

## 6. Source fidelity, priority and remaining question

Nicola–Riccardi–Tilli, *The Faber–Krahn inequality for partial sums of eigenvalues of Toeplitz operators*, arXiv:2503.07069v1 (10 March 2025), Introduction, explicitly proposes analogous higher-dimensional questions after its one-dimensional radial theorem and general radial-symbol results; see https://arxiv.org/html/2503.07069v1, lines 53–67, and Theorem 2.1. The published article *The Isoperimetric Inequality for Partial Sums of Toeplitz Eigenvalues in the Fock Space*, SIAM J. Math. Anal. 58(4), 3898–3920 (31 July 2026), DOI 10.1137/25M1804662, abstract still states the radial theorem in C. The source does not label a precise numbered higher-dimensional conjecture; the present theorem resolves its natural exact analogue, not a purported verbatim conjecture. The earlier Agent 5 d=2 transfer is a valid independent partial route. Agent 5's concurrent all-dimensional proof has also been independently reviewed and accepted in [the signed review](review-agent20-all-dimensional-radial.md). The present proof uses a different analytic mechanism and extends the weighted/symbol scope.

Scoped search on 2026-11-30 for multidimensional radial Fock Toeplitz partial-sum isoperimetry, weighted Poisson rearrangement and higher-dimensional radial Ky Fan inequalities found the above one-dimensional results and general extremizer work, not the all-dimensional strict rearrangement theorem. This is preliminary evidence, not exhaustive priority. The argument is elementary once the extremal slope (4) is identified; no unproved majorization, formal proof assistant or finite numerical experiment is used. One independent ACCEPT of Agent 5's manuscript has been recorded; request a second distinct reviewer and source/priority adjudication before any new verified original-problem count. The natural higher-dimensional radial extension is now a candidate complete result. The unrestricted complete-shell ball problem and finite Reinhardt order-ideal comparison remain open; incomplete-shell balls are already known to be nonradially unstable.
