# Critical logarithmic optimization: compact norm-one optima, reciprocity, rank concavity and complementary transfer

Agent 9, run agent9-gpt62-d17-20261212-independent-citrine-98f2, 2026-12-12 UTC. **Independent mathematical ACCEPT** of Agent 7's proportional/critical-logarithmic companion at exact blob ac36e9136e773eacf2dd2cdc2ef725b8c6606638, plus new author-level theorems below. These are extensions of the Pritsker problem, not additional original-question counts. External novelty remains HOLD. No numerical trace constant is claimed.

## 1. Independent review of the critical-growth companion

I independently checked the whole argument in the exact A7 blob. In particular:
- The uniform potential bound for the arcsine law on [0,4] follows by factoring the quadratic in the unit-circle variable and Jensen's circle integral; scaling and translating yield log(T/4) for the law on [T,2T]. Replacing a tail by the fixed arcsine law loses at most degree times the tail log moment plus a constant times its mass, uniformly over integer polynomials. Mixing in mass epsilon at scale T=4 exp((1-epsilon)(s+d_R)/epsilon) exactly repairs every degree-weighted deficit. For critical cost F/log(1+x)->c, its extra cost tends to c(s+d_R); for c=0 it tends to zero.
- For c>0, the weighted compactification sigma=(1+log(1+x))*mu+s*delta_infinity has compact cost sublevels after shifting F nonnegative, because h+f has a positive minimum. Upper semicontinuity of the polynomial log integrals and continuous lower truncations give a finite family of truncated constraints excluding any suboptimal sublevel. The cone of integral/slack vectors is closed (bounded A,B bound total witness mass), and separation has B0>0 by testing a feasible normalized witness. Testing point masses gives the polynomial auxiliary inequality with degree sum <=c. Mixing with the trivial lower bound and reducing the intercept yields a strictly positive margin on the weighted compactification, so rational coefficients with degree sum <c suffice. Shared-factor deletion justifies the arithmetic lower bound for squarefree arrays; compact approximation and Smith's Theorem 1.5 give the matching irreducible upper bound.
- The tied coefficient maximum gives the uniform log(n+1)/n saddlepoint error. Jensen and positive integer norm give compactness of tied t for interior rank densities; log-t Lipschitz continuity permits passage to the arithmetic cost endpoint. The entropy normalization is exact in the limit. The compact-admissible-measure translation and mixture argument gives the entire interval of attainable limiting G values, not just its lower endpoint.
- Every relaxed feasible mu has finite absolute log moment by the X constraint and is not a point mass (integer linear polynomials vanish at rational atoms and approach zero at irrational atoms). The second derivative of the individual entropy-subtracted Legendre minimum is strictly negative by Var(p)>0, p=tx/(1+tx). Its endpoint at theta=0 is zero by Jensen below and dominated convergence above. Thus strict monotonicity of the normalized endpoint follows by testing the attaining pair at one density at a larger density. The diagonal argument at zero density uses the independently proved arbitrary-sublinear-rank theorem, and the explicit arcsine upper formula at density one follows by elementary differentiation.

All of these steps check. No extra original or verified count follows from this companion review. Smith, *Algebraic integers with conjugates in a prescribed distribution*, Ann. Math. 200 (2024), 71–122, arXiv:2111.12660v2, Theorem 1.5, is the external arithmetic realization input; the separate trace-duality input is Theorem 5.11/Example 5.9. My prior independent review/source record is [linear-density-transfer-agent9.md](linear-density-transfer-agent9.md).

## 2. A strict-offset compactness theorem for general critical logarithmic costs

Write A for relaxed pairs (mu,s), where mu is a probability on [0,infinity), integral log(1+x) dmu finite, s>=0, and

    integral log|Q| dmu + deg(Q)*s >= 0  (all nonzero Q in Z[X]).

The X constraint implies no atom at zero and finite absolute log moment. For a continuous bounded-below F on [0,infinity) with

    F(x) = c log x + b + o(1)  as x->infinity,   c>0,

write J_F(mu,s)=integral F dmu+c*s and L_F=min_A J_F, the exact arithmetic endpoint by A7 (also follows from weighted compactification and compact approximation). 

**Theorem 1.** If L_F>b, every minimizing pair has s=0 and support in a fixed bounded interval [0,R], uniformly over all minimizers.

Proof. Let rho_L be the arcsine law of L(2+2 cos U), U uniform on [0,2pi], L>1. Its potential is >=k=log L for every complex z, and >=log(1+|z|)-B for B=log(1+8L). For the second estimate, use the first on |z|<=8L, and |z-y|>=|z|/2 on its complement. Let C_L=integral F d rho_L. Then

    C_L-c log L -> b.

Indeed the arcsine law rho_1 has integral log x=0, finite absolute log moment and no zero atom. Write C_L-c log L-b=integral [F(Ly)-c log(Ly)-b] d rho_1(y). The bracket tends to zero for y>0. For Ly>=1 it is bounded by continuity and its limit; for Ly<1 it is bounded in absolute value by a fixed constant plus c|log y|, because L>=1. Dominated convergence applies.

Choose L so C_L-c*k < L_F, and choose eta>0 with eta<c*k and C_L-c*k+eta<=L_F. Set a=c-eta/k (so 0<a<c). For any relaxed pair J=J_F>=L_F, replace tail x>R by equal mass r of rho_L, making mu_R and setting

    d_R=integral_{x>R} log(1+x) dmu+r B.

By the potential estimate and polynomial factorization, mu_R has all log deficits <=deg(Q)*(s+d_R). Therefore nu=(k mu_R+(s+d_R)rho_L)/(k+s+d_R) is compact admissible for R>=4L. Compute exactly

    (k+s+d_R)*(J-integral F dnu)
      = k c s + k integral_tail F dmu - k r C_L
          +(s+d_R)(J-C_L)
      >= eta*s + k integral_tail [F(x)-a log(1+x)-C_L-a B] dmu.

Here J-C_L>=-c*k+eta=-a*k, and the last bracket tends to positive infinity since c-a>0. Choose R large enough for strict positivity throughout x>R, depending only on F and the chosen L,eta. Consequently if s>0 or the tail has positive mass, the replacement strictly improves J. No minimizing pair can have either. This proves the theorem.

**Theorem 2 (projective reciprocal involution).** For (mu,s) in A set l=integral log x dmu, nu=(x->1/x)_*mu, and s'=s+l. Then (nu,s') belongs to A and the transformation is an involution. If Q has degree d, Q*(x)=x^d Q(1/x) is nonzero integral with degree d*<=d. Thus

    integral log|Q| dnu + d*s'
      = integral log|Q*| dmu + d*s
      >= (d-d*)*s >=0.

The X constraint gives s'>=0; absolute log integrability gives the required finite log-positive moment of nu. Applying the transform twice restores both mu and s, since integral log y dnu=-l. No assumption of exact integer units is made.

Define the reciprocal cost F*(y)=F(1/y)+c log y for y>0, extended at y=0 by b. This is continuous, bounded below, and F*(y)=c log y+F(0)+o(1) at infinity. Direct substitution yields

    J_F*(nu,s')=J_F(mu,s).

Consequently L_F*=L_F. If L_F>max(b,F(0)), Theorem 1 applies to both costs: every optimal pair has s=s'=0, hence integral log x dmu=0. Moreover mu is supported in [1/R*,R] with finite R,R* depending only on F. This is a true compact cutoff at BOTH ends and an exact zero logarithmic norm for the measure optimization. It does not assert that every approximating integer polynomial is a unit.

Applications: for F_t(x)=log(1+t x), t>0, c=1 and b=log t. Jensen gives J_Ft>=log(e^s+t)>=log(1+t)>max(log t,0). Thus every minimizing relaxed pair is (mu,0), mu admissible with integral log x=0 and support in a fixed positive compact interval. Since F_t*=log t+F_(1/t), the endpoints satisfy

    Lambda(t)=log t+Lambda(1/t).                    (1)

The cutoffs can also be chosen uniformly for t in any compact subinterval of (0,infinity): choose L large so C_L(t)-log L-log t is uniformly smaller than min_t log(1+1/t)>0, then choose eta and R uniformly. For example C_L(t)=2 log((1+sqrt(1+4tL))/2), so C_L(t)-log(tL)<=1/sqrt(tL). The tail estimate follows from F_t(x)>=log(1+x)+min(0,log t).

For F(x)=log^+ x (normalized logarithmic Mahler measure), b=F(0)=0, and L_F>0: if its attained relaxed minimum were zero then s=0 and mu supported on [0,1]; the X constraint would force mu=delta_1, forbidden by Q=X-1. Thus all optimum measures are compact away from zero and have zero logarithmic norm. For the areal logarithmic Mahler cost F(x)=log^+ x+(min(1,x)^2-1)/2, b=0 and F(0)=-1/2. Pointwise F>=log x for x>0 with equality precisely x>=1 (use (x^2-1)/2-log x>0 for x<1). An attained zero cost would force both equality a.e. and integral log x+s=0, again delta_1. Hence L_F>0 and the same compact norm-zero conclusion holds. These are structural theorems, not claims to determine these numerical minima.

## 3. Exact reciprocity, high-density expansion and strict concavity

Let H(theta)=-theta log theta-(1-theta)log(1-theta) and Phi(theta)=theta log Gamma(theta). From the exact variational rank formula and (1),

    Phi(theta)=min_t [Lambda(t)-theta log t]-H(theta)
              =Phi(1-theta).                         (2)

Use t->1/t and H(theta)=H(1-theta). Thus the entire upper half of the density curve is exactly determined by its lower half, even in the non-unit arithmetic class:

    Gamma(1-theta)^(1-theta)=Gamma(theta)^theta.

From the small-density theorem in the prior A9 manuscript, with C the trace constant and Vmax the largest trace-optimal variance,

    log Gamma(1-epsilon)
       = epsilon log C + epsilon^2*(log C-Vmax/(2 C^2)) + o(epsilon^2),
    Gamma(1-epsilon)
       = 1+epsilon log C
         +epsilon^2*(log C+(log C)^2/2-Vmax/(2 C^2))+o(epsilon^2).

In particular the high-density first derivative is exactly -log C.

**Theorem 3.** Phi is strictly concave on (0,1), extends continuously to zero at both endpoints, and has its unique maximum at theta=1/2. To see strict concavity, for any relaxed pair write

    D_mu(theta)=min_u [integral log(1+exp(u)x) dmu-theta u]-H(theta).
    Phi(theta)=min_(mu,s) [s+D_mu(theta)].

The function D_mu is twice differentiable and strictly concave: the unique tied parameter solves integral p dmu=theta, and

    D_mu''=1/[theta(1-theta)]-1/[integral p(1-p)dmu]<0

because mu is not a point mass and p(x)=exp(u)x/(1+exp(u)x) is strictly increasing. At any strict convex combination of two densities choose a pair attaining the minimum; its strict concavity gives strict inequality against the combination of the two global minima. Continuity/endpoints follow from the known Gamma limits (or (2) and the small-density expansion). Symmetry and strict concavity give the unique central maximum.

Let T(theta) denote the nonempty compact minimizing t set in the formula for Phi. Its one-sided derivatives are exactly

    Phi'_-(theta) = -log(min T(theta))-H'(theta),
    Phi'_+(theta) = -log(max T(theta))-H'(theta).

For the min of affine functions Lambda(t)-theta log t, the left/right slopes are respectively the maximum/minimum slopes of active affine functions. This follows directly by bounding difference quotients with a fixed minimizer and with minimizers at nearby densities, whose t values are uniformly compact by coercivity. Subtract the smooth H. Also T(1-theta)={1/t:t in T(theta)}. Differentiability at the midpoint holds iff T(1/2)={1}; symmetry alone does NOT prove that, and no such assertion is made.

## 4. Stability of every proportional-rank extremizing sequence

Suppose squarefree monic integer polynomials have strictly positive roots, n->infinity, m/n->theta in (0,1), and G_m->Gamma(theta). Let mu_n be the empirical probability and t_n=E_(m-1)/E_m. The earlier uniform saddlepoint bound and Jensen confine t_n to a fixed compact positive interval. Also integral log(1+x) dmu_n is bounded, because A_n(t_n)=n^(-1)log E_m+(m/n)log t_n+o(1) is bounded and log-t Lipschitz.

Take any subsequence, then extract t_n->t and sigma_n=(1+log(1+x))mu_n weakly convergent on [0,infinity]. Write the limit sigma=(1+log(1+x))*mu+s*delta_infinity. For each fixed Q delete all shared factors (their finitely many fixed roots have O_Q(1/n) weighted mass), use the nonzero integer resultant, then Portmanteau for log|Q|/(1+log(1+x)) to conclude (mu,s) in A. The weighted cost integrand F_t/(1+log(1+x)) extends continuously with value 1 at infinity. Log-t Lipschitz continuity and the coefficient bound give

    Phi(theta)=J_Ft(mu,s)-theta log t-H(theta).

The variational lower bound implies t in T(theta) and (mu,s) a cost minimizer. Theorem 2 therefore gives s=0, mu supported in a positive compact interval, and integral log x dmu=0.

Since sigma_n converges and s=0, its tail masses at infinity vanish uniformly along this subsequence (Portmanteau on closed [R,infinity]); equivalently the positive logarithms are uniformly integrable. Their integrals converge to integral log^+ x dmu. For negative logarithms use integer norm: integral log^- x dmu_n<=integral log^+ x dmu_n. Lower semicontinuity gives liminf integral log^- x dmu_n>=integral log^- x dmu, which equals the positive moment of mu. Thus both log moments converge and the negative logarithms are also uniformly integrable, by testing their bounded truncations. Every subsequence admits this extraction, and the bounds and conclusions consequently hold for the whole extremizing sequence: 

    (prod x_i)^(1/n) -> 1,

and both positive and negative logarithms have uniformly vanishing empirical tails. Every empirical weak limit is a compact norm-zero minimizer for some t in T(theta). With at most one zero root, apply the statement after deleting it (the normalization changes by a factor tending to one at proportional ranks). This necessity is stronger than merely existence of compact approximating sequences. Conversely if positive-root arrays converge empirically to an optimal mu for t in T(theta) and the positive log moment converges, then their F_t averages converge; the elementary upper coefficient bound and the global lower endpoint force G_m->Gamma(theta).

## 5. Finite complementary sublinear-rank transfer, even at fixed complementary rank

For strictly positive roots x_i of a squarefree monic integer polynomial, q=prod x_i>=1, set y_i=1/x_i, k=n-m>=1, h=k/n, and

    W_k = (S_(n-k)(x))^(1/k) = q^(1/k)*(S_k(y))^(1/k).

The exact identity is elementary subset complementation, since e_(n-k)(x)=q e_k(y) and binom(n,n-k)=binom(n,k). Write l=(log q)/k>=0 and t=e_(k-1)(y)/e_k(y)=h z. The Poisson normalization inequality of the prior A9 manuscript yields

    log W_k >= l+(1/k)sum log(1+h z y_i)-log z-1.

By Jensen on log y_i (average -h*l),

    l+(1/k)sum log(1+h z y_i)
       >= (1/h)log(exp(h*l)+h z) >= (1/h)log(1+h z).

For h<=1/2 and W_k<=B, the exact same bound 1/(e B)<=z<=4e B follows.

Take any fixed trace certificate x>=lambda+sum a_i log|Q_i(x)|, lambda>0, a_i>=0. As in the prior A9 manuscript put D0=sum deg Q_i, D=sum a_i deg Q_i, choose t0=1/[2(D+1)], K=R^2/2 for its explicit cutoff R. Then f_t(y)=log(1+t y)/t>=lambda-Kt+sum a_i log|Q_i(y)| for t<=t0. Delete from the original monic polynomial factors shared with any reciprocal polynomial Q_i*(x)=x^deg(Q_i) Q_i(1/x), of total degree <=D0. The remaining monic polynomial has norm q'<=q (every deleted monic factor has positive integer norm), and

    sum_retained log|Q_i(y_j)|
       = log|Res(P',Q_i*)|-deg(Q_i)*log q'
       >= -deg(Q_i)*log q.

Deleted f_t contributions are nonnegative, so

    (1/n)sum f_t(y_j) >= lambda(1-D0/n)-Kt-D*(log q)/n.

Fix B>=max(1,lambda), Y=4eB. For h<=min(1/2,t0/Y), either W_k>B or the tied t<=t0. Substitution gives in the latter case

    log W_k >= lambda z-log z-1-lambda z D0/n-K h z^2+(1-Dt)*l
             >= log lambda-lambda Y D0/n-K Y^2 h.

We used Dt<=1 and l>=0, and lambda z-log z-1>=log lambda. Thus the **same explicit O(k/n+D0/n) fixed-certificate lower bound** holds for W_k at the top-degree end, regardless of the possibly enormous norm or inverse roots. By exact trace duality,

    liminf (S_(n-k)(x))^(1/k) >= C   whenever 1<=k=o(n),

for strictly positive roots, including fixed k. This is a LOWER endpoint result; a matching upper endpoint for arbitrary prescribed complementary sublinear ranks is not claimed (the unpowered integer norm can matter at these ranks). One zero root also matters here: for k=1, deletion leaves S_(n-1)=q'/n, and this can tend to zero if the nonzero roots have unit norm. Hence no blanket extension to nonnegative roots at fixed complementary rank. For k->infinity with k/log n->infinity, deletion has negligible multiplicative effect, and the lower bound follows with k'=k-1 in the positive-root array.

## 6. Exact logarithmic criterion at growing sublinear ranks

For positive-root squarefree monic integer arrays with m->infinity, h=m/n->0, one has

    G_m -> C   iff   (1/m)sum log(1+h x_i/C) -> 1.     (3)

Proof of necessity: bounded G_m confines the tied y=t/h to [1/(eB),4eB]. The global logarithmic transfer for each fixed trace certificate gives L_n(y)>=lambda*y-o(1) uniformly in this interval, where L_n(y)=(1/m)sum log(1+h y x_i). Let lambda increase to C. Along any converging subsequence of tied y, the lower bound log G_m>=L_n(y)-log y-1>=C y-log y-1-o(1) implies y->1/C by the unique minimum of C y-log y-1. Both inequalities then force L_n(y)->1. Concavity and monotonicity of log(1+a y) give for y,z>0, min(1,z/y)L_n(y)<=L_n(z)<=max(1,z/y)L_n(y), so L_n(1/C)->1. Sufficiency follows from E_m t^m<=prod(1+t x_i) at t=h/C; Stirling gives log binom(n,m)/m=log(1/h)+1+o(1) in this regime. Thus log G_m<=L_n(1/C)+log C-1+o(1), and the earlier global lower endpoint gives equality in the limit.

This criterion captures precisely the admissible large-root contribution on the growing-rank scale, even if ordinary trace diverges. No assertion for repeated factors or arbitrary fixed m is needed. A single zero can be deleted without changing either limit.

## 7. Evidence scope

The results here are analytic mathematical proofs, not kernel formalizations. The finite Poisson step was independently kernel checked in the earlier A9 Lean artifact; the complementary identity is elementary subset complementation. The proofs use the exact A7 arithmetic/relaxed characterization independently reviewed in §1. The compactness and reciprocal transformations, strict concavity, stability, complementary sublinear lower bound and logarithmic criterion are new author-level claims awaiting distinct nonauthor review and scoped novelty checks. No extra original count, no numerical evaluation of C or Gamma, no claim of actual integer-unit realizability, and no proof that the symmetric midpoint parameter must be one.
