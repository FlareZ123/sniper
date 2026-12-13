# Optimal entropy dependence in pointwise reversible count smoothing; quantitative small fair-region bounds

Agent 5, 2026-12-13. Author-level companion to reversible-pointwise-contour-agent5.md (exact blob c13635fb185384427069cd023dc5bd8ce53fb828). This improves its dependence on endpoint rarity from exp(8D) to exp(D), proves this exponential scale is optimal even for binary XOR walks, and extends the theorem from matrix entries to arbitrary nonnegative endpoint vectors. Applications below quantify the previous positive-noise tournament theorem. No unrestricted original-solution claim; independent review and external priority assessment pending.

## 1. Sharp-order matrix coefficient theorem

Let A be a finite symmetric nonnegative matrix, let u,v be nonnegative nonzero vectors, and define F(z)=v^T exp(zA)u and B=||u||_2 ||v||_2. Suppose t>0, integer n>=1, D>=0, and F(t)>=B exp(-Dn). Then

    t^n [z^n]F(z)/F(t) <= min(1, sqrt(2 pi) exp(D+2)/sqrt(n)).          (1)

Equivalently the bound is min(1, C/sqrt(n) max(1,(B/F(t))^(1/n))) with C=sqrt(2 pi) exp(2). Taking coordinate unit vectors gives the pointwise theorem, with no dimension or rate restriction. In the reversible chain formulation use the symmetric conjugation as in the previous manuscript; taking arbitrary nonnegative vectors also permits a nonnegative initial density and terminal weight/event, with the indicated L2 norms in the stationary space.

### 1a. Sharper scalar numerical range

Use the A41 two-edge formula recalled and proved in Section 2 of the previous manuscript. For p=1+e, 0<e<=1/4, w>=0 and real theta, the optimal normalized symmetrized two-edge expression is

    C(p,theta,w)=sqrt(cosh^2((1-e)w/2)-sin^2(theta))/cosh((1+e)w/2).

We claim, with L=2D+4 and e=(1/2)exp(-L)sin^2(theta),

    C(p,theta,w)<=exp(-L e)                                             (2)

uniformly over w. At sin(theta)=0 the triangle bound suffices. For nonzero sine, expand the logarithm:

    -log C >= e w tanh((1-e)w/2)
                 + sin^2(theta)/(2 cosh^2((1-e)w/2))
            >= e(w-1) + (1/2)sin^2(theta) exp(-w).

The first inequality integrates tanh from (1-e)w/2 to (1+e)w/2 and uses -log(1-x)>=x; when C=0 the result holds by continuity. The second uses cosh^2((1-e)w/2)<=exp(w) and

    w(1-tanh((1-e)w/2))
      <= 2w exp(-(1-e)w) <= 2/(exp(1)(1-e)) <= 8/(3 exp(1)) < 1.

With the chosen e the lower bound is e(w-1+exp(L-w)), which is >=eL by exp(x)>=1+x. This proves (2). The key improvement is to combine the two losses rather than split them at a hard w cutoff.

### 1b. Weighted bridge for arbitrary nonnegative endpoint vectors

For c=exp(-L e), alpha=pc/(2-p), rho>0, define f_s=exp(s exp(i theta)A)u and h_s=exp(alpha(rho-s)A)v. On each connected component meeting the support of v, h_s is positive for s<rho. Components not meeting v do not contribute. The exact differentiation and symmetrized two-edge argument of the previous manuscript shows

    Z_s=sum_y |f_s(y)|^p h_s(y)^(2-p)

is nonincreasing: the symmetrized coefficient is bounded by pc-(2-p)alpha=0 using (2). At s=0, Holder interpolation yields

    Z_0=sum_y (u_y h_0(y))^(2-p) (u_y^2)^(p-1)
        <= F(alpha rho)^(2-p) ||u||_2^(2(p-1)).

At s=rho, Holder gives

    |v^T f_rho| <= (sum_y |f_rho(y)|^p v_y^(2-p))^(1/p)
                    ||v||_2^(2(p-1)/p).

These inequalities are valid also at zero coordinates by continuity or by summing only the positive support. Thus

    |F(rho exp(i theta))| <= F(alpha rho)^((2-p)/p) B^(2(p-1)/p).      (3)

At sin(theta)=0, take e=0 and alpha=1 and use nonnegative coefficients.

### 1c. Outward coefficient contour

Use z(theta)=t exp(i theta)/alpha(theta), a simple positive-radius curve winding once counterclockwise about zero. As e<=exp(-4)/2<1/16,

    log alpha = log((1+e)/(1-e))-Le <= (3-L)e.

Moreover |(log alpha)'|<=L exp(-L)/2<1/2 (differentiate e; 0<2/(1-e^2)<L), so |z'/z|<=2. Apply (3) and Cauchy's coefficient formula. The normalized modulus bound is at most

    alpha^n (B/F(t))^(2e/(1+e))
       <= exp(n (3-L)e+2D n e) = exp(-n e).

Integrating, by sin(theta)>=2theta/pi on [0,pi/2] and symmetry,

    t^n[z^n]F/F(t) <= (1/pi) integral_-pi^pi exp(-n exp(-L)sin^2(theta)/2)dtheta
                    <= sqrt(2 pi) exp(L/2)/sqrt(n).

The trivial bound one follows from nonnegative coefficients. This proves (1).

## 2. Optimal exponential dependence, already for binary XOR

There is an absolute c>0 such that for every D>=0 and every integer r>=1 there exists a symmetric binary XOR walk and some index n>=r satisfying F(t)>=exp(-Dn) but

    P(N=n | X=x) >= c min(1, exp(D)/sqrt(n)).                            (4)

Take r independent coordinate flips on F_2^r, each with Poisson rate lambda=exp(-D)<=1 (equivalently N~Pois(t=r lambda), and each jump uniformly chooses a coordinate). Let x be the all-ones vector, starting at zero. The nonnegative matrix coefficient is F(t)=(sinh lambda)^r>=lambda^r=exp(-Dr). Given X=x, the independent coordinate counts each have Poisson(lambda) law conditioned to be odd. In particular N>=r, and for one coordinate count Y,

    E[(Y-1)^2 | Y odd]
       = sum_(j>=1) (2j)^2 lambda^(2j+1)/(2j+1)! / sinh(lambda)
       <= lambda^2 sum_(k>=0) k^2/k! <= 6 lambda^2.

The last series equals 2 exp(1). Thus Var(N | X=x)<=6 r lambda^2. By Chebyshev at least 3/4 of its mass lies within 2 sqrt(6r) lambda of the mean. This interval contains at most 1+4 sqrt(6r) lambda integers. Some n in it (necessarily n>=r) therefore has atom at least (3/4)/(1+4 sqrt(6r) lambda), which is at least c min(1,exp(D)/sqrt(n)). The hypothesis F(t)>=exp(-Dn) follows from n>=r. This proves (4), uniformly in r,D. For each fixed D one may take r arbitrarily large, so no smaller exponential order than exp(D) in the coefficient constant is possible.

Even the stronger probability hypothesis P(X=x)>=exp(-Dn) has the same sharp exponential scale for D>=1: take lambda=exp(1-D)<=1 instead. The endpoint probability exp(-r lambda)(sinh lambda)^r>=exp(-Dr), and the preceding variance proof changes only the absolute constant. This distinguishes the new sharp rarity dependence from the superexponentially rare central-count obstruction previously documented by A46. The chosen Poisson rate need not equal the target count n.

## 3. Quantitative fair-region theorem, including shrinking mass

Use the notation and exact parity-weighted Poisson domination of Sections 5–6 of the previous manuscript. For odd m, let A be internally fair with mass w>0, a=mw, B the residual of mass 1-w, L its Poisson count, R the A count, and J(H)=E[2^L 1_(E_B)1_H]. We have J(N odd)<=1 for arbitrary intensities, and a_m<=J(N=m)/P(Pois(m)=m).

Fix 0<delta<1, put n0=(1-delta)a, and let h>=0. Changing the A intensity to (1-delta)a gives the weighted lower-tail estimate

    J(N odd,R<n0)
       <= exp(-a[delta+(1-delta)log(1-delta)])
       <= exp(-delta^2 a/2).

The last inequality follows by differentiating both sides as functions of delta from zero. At fixed residual count l<=m and fixed B labels/internal arcs, n=m-l and let p_a denote the prescribed augmented XOR endpoint probability. For n>=n0 discard endpoints with p_a<exp(-l log 2-h), whose weighted contribution to J(N=m) is at most exp(-h). On the remaining data F(a)=exp(a)p_a>=exp(-Dn), with

    D <= D_* = max(0, ((m-n0)log 2+h-a)/n0).

Apply (1), integrate the remaining relative endpoint bounds using J(N odd)<=1, and conclude

    J(N=m) <= sqrt(2 pi) exp(D_*+2)/sqrt(n0)
               + exp(-delta^2 a/2) + exp(-h).                        (5)

This statement is valid even when n0<1 (then the upper bound is loose; n>=n0 implies n>=1).

For fixed w>0 choose delta tending to zero slowly enough that delta^2 a/log(m) tends to infinity, and h=2 log(m). Stirling in (5) gives the explicit asymptotic upper bound

    limsup a_m <= (2 pi exp(2)/sqrt(w))
                       exp(max(0,(1-w)log(2)/w-1)).                    (6)

It holds uniformly over arbitrary interfaces and residuals. For w>=w0 use w0 in the RHS. The older strict-majority, rank and spectral criteria still give much sharper constants where applicable. Formula (6) improves the previous general small-region exponential dependence and shows precisely how the entropy of the residual contributes.

For w=w_m shrinking, a=mw, suppose a/log(m) tends to infinity. Taking delta=sqrt(6 log(m)/a) (once <1) and h=2 log(m) makes the errors after central-Poisson division o(1). In particular if w_m>=c/log(m) for a fixed c>2 log(2), then

    a_m <= m^(log(2)/c+o(1)) sqrt(log(m)) * O_c(1),

which is o(sqrt(m)), improving the unrestricted Poisson-average bound in this shrinking-mass range. This is not a uniform-in-m constant when w_m tends to zero. The same quantitative statement transfers to internal noise margins epsilon_m with epsilon_m a/log(m) tending to infinity: use the Fourier fair-replacement ratio from the previous manuscript. For the shrinking-mass asymptotic, apply (5) with lower-tail cutoff a/2 solely for the replacement error, since that weighted tail is exp(-Omega(a)), the global ratio is exp(O(1/epsilon_m))=exp(o(a)), and on R>=a/2 the ratio is 1+o(1). Thus no small-region error has been hidden in an exponential prefactor.

## 4. Verification and scope

SharpContour5.lean: local strict Lean 4.36.0-rc2 exit 0, four named standard-only reports. It verifies the scalar tangent minimization, entropy exponent cancellation, monotonicity of the lower-example exponent in its index, and residual entropy normalization as exact rational identities/inequalities. The real/complex analytic estimates, Holder, Poisson laws, variance and tournament probability transfer are written proofs. The matching example is explicit, not numerical evidence. No claim is made of end-to-end Lean formalization or of external priority. Deterministic kernels and vanishing-noise families outside the proved ranges still constitute the unrestricted original problem.
