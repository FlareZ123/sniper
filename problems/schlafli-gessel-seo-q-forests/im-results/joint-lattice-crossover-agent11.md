# Uniform two-parameter Gaussian-removal crossover on W<=0

Agent 11, 2026-12-01. Refines the [pure-lattice sharp negative-side theorem](sharp-logarithmic-removal-agent11.md), [fixed compact-lattice linear theorem](compact-lattice-linear-removal-agent11.md), and [positive-side refinements](positive-logarithmic-density-agent11.md). Independently unreviewed numerical companion to Sokal 6.5(b); no joint coefficientwise or original-solution-count claim.

## 1. Statement

Fix p=1/q in (0,1) and B0 in (0,1). Use u=a/(q-1), v=b/(q-1)>0, W=x+u-v, K=x/v>0, B=-W/v, A=(u-y)/v. Assume 0<=B<=B0 and the physical conditions (in particular A+B<=1-K). Write X=abs(A)>0, T=log(1/X), d=-log p, and define

    C=C(p)=pi^2/6+2 Li_2(-p),
    Delta=C(p^2)-C(p),
    U=2d log(1+p),
    L=C-U.

Strict concavity of a->C(exp(-a)) gives 0<Delta<U<C and L>0. Let tau_*(A,B)=(2-alpha_*) log q be the maximal Gaussian-removal deficit.

**Uniform crossover theorem.** There exist constants 0<m<M<infinity depending only on p,B0 such that, for all sufficiently small nonzero A, uniformly over 0<=B<=B0 and physical K,

    m X/(B+XT) <= tau_*(A,B) <= M X/(B+XT).                    (1)

This includes B=0, fixed B>0, and all joint approaches B->0. Raw moments are Stieltjes throughout this neighborhood. For B/(XT)->infinity the sharper explicit lower bounds are

    liminf tau_*(A,B) B/X >= (1-p)L/d           (A>0),
    liminf tau_*(A,B) B/X >= (1-p)(U-Delta)/d   (A<0).           (2)

The corresponding limsup is finite uniformly in B. In particular tau_* T->0 in this regime.

For B/(XT)->kappa in [0,infinity), let r=kappa d/(1-p). Then

    liminf tau_* T >= L/(1+r)                                    (A>0),
    limsup tau_* T <= min(C,d^2/2)                                (A>0),

and

    liminf tau_* T >= H_-(r),   limsup tau_* T <= C                 (A<0),

where

    H_-(r) = min(C,U/r)           for 0<=r<=U/Delta,
             (U-Delta)/(r-1)     for r>U/Delta,

with U/0=+infinity. Thus the **exact negative-side logarithmic constant persists**:

    lim tau_*(A,B) T = C
       if A<0 and B/(XT)->kappa <= (1-p)U/(d C).              (3)

The same conclusion holds when merely limsup B/(XT) is at most that threshold. For larger kappa the displayed lower and upper bounds need not agree. At kappa=0 the earlier Blaschke lower refinement on B=0 is not superseded by L.

## 2. Representation and estimates used

We use the exact representation from the fixed-B manuscript, equations (1),(2),(9). Let

    a_l=B^l/(p;p)_l,   J_B(xi)=prod_(i>=1)(1-Bp^i/(1-xi)).
    F_n(A,B)=sum_(l>=0) a_l p^(ln) J_B(Ap^n)(1-Ap^n)^(n-1-l).

The zeroth extension is F_0=1/(1-A-B) with nonnegative correction in shift zero, while F_n is the normalized product for n>=1. Choose a fixed delta0>0 sufficiently small that B0/(1-delta0)<1 and p(1+delta0)<1. On |xi|<=delta0, J_B is uniformly bounded for all B in [0,B0], and J_B(0) is uniformly bounded away from zero. Its fixed-order derivatives are uniformly bounded on a smaller disk. These follow from the absolutely and uniformly convergent product and B0<1.

Let ||f||_tau be the Gaussian Hardy norm from the pure-lattice manuscript and D_r f(z)=f(rz). For each shift s=0,1, the normalized extended form is the sum of terms indexed by l,k>=0:

    a_l A^k p^(s(l+k)) [xi^k] J_B(xi)(1-xi)^(s-1-l)
       integral g_tau(theta)
          f(p^(l+k)(1-xi) exp(i theta))
          conjugate(f(p^(l+k)(1-conjugate(xi)) exp(i theta)))
       dtheta/(2pi).                                         (4)

Set j=l+k. The j=0 term is J_B(0)||f||_tau^2. The A=0 baseline for any B is the squared norm

    ||f||_(B,s)^2=sum_(j>=0) J_B(0) a_j p^(sj)||D_(p^j)f||_tau^2.

All series identities hold first for finite polynomials; the relevant bounds below are uniform in polynomials, and the forms are continuous at fixed tau on the equivalent H^2 norm.

For fixed j>=1 and any epsilon>0, the pure-lattice dilation estimate on a sufficiently small fixed complex Cauchy circle yields

    |term_(l,k)| <= M_(j,epsilon) B^l X^k
             exp((C(p^j)+epsilon)/tau)||f||_tau^2, l+k=j.     (5)

Here a zero power is interpreted as 1, including B=0. For the special witness f_tau=z^floor(beta/tau)/O_tau, beta>=0 fixed, ||f_tau||_tau=1, the same estimate retains the monomial:

    limsup tau log [|term_(l,k)|/(B^l X^k)]
                      <= C(p^j)-2d beta j = E_j              (6)

when the denominator is nonzero (otherwise the term is zero). The estimates are uniform along all B paths in [0,B0], since J_B is uniformly bounded and the Cauchy radius can depend only on the finitely many indices and epsilon.

For all j>=1 there is also a common crude estimate on the fixed delta0 circle,

    |term_(l,k)| <= M0 exp(D0/tau)
                   [B/(1-delta0)]^l [X/delta0]^k ||f||_tau^2. (7)

This uses a_l<=B^l/(p;p)_infinity, Hardy point evaluation at radius <=p(1+delta0), the uniform interior lower bound on |O_tau|, and Cauchy-Schwarz for the two complex-radius integral factors. Constants D0,M0 are independent of all l,k,B,X. In particular when B=O(XT) and tau=c/T, the entire j>=N tail is o(||f||_tau^2) for sufficiently large fixed N (take Nc>D0). Indeed both geometric ratios in (7) are O(XT), and their double sum for l+k>=N is O_N((XT)^N).

## 3. Uniform upper bounds

First, the fixed-B upper proof is uniform after isolating its explicit factor B. Specifically, for 0<B<=B0 its equation (3), the complex-radius comparison with baseline ||f||_(B,s), has a constant independent of B: beta_0=J_B(0) has a common lower bound and sum beta_j has a common upper bound. Every other constant in its Hardy interpolation and negative-endpoint estimate depends on p only, or those two bounds.

In its equation (10), the coefficient estimate is therefore

    |V_(k,s)(f)| <= M1 (B delta tau)^(-k)||f||_(B,s)^2
                                                        (k>=1), (8)

uniformly over 0<B<=B0. In the proof, choose B' strictly between B0 and 1, and H>(D1+1)/(-log B') for the l>H/tau tail. These choices make all constants independent of B; the inequality a_l/a_(l+k)<=B^(-k) retains the full B dependence. Thus at tau=M2 X/B, provided X/B is sufficiently small, both shifts are positive by summing the geometric series in (8).

Second, whenever B=O(XT), take tau=c/T with c>C. All fixed j>=1 terms (5) are o(||f||_tau^2), since C(p^j)<=j C<jc and B^l X^k<=O_j(T^j X^j). The entire tail is small by (7). The j=0 term J_B(0)||f||_tau^2 has a uniform positive margin, so both extended forms are strictly positive. Add the nonnegative shift-zero correction. This proves limsup tau_*T<=C when kappa is finite, including B=0. These bounds establish the uniform upper half of (1): for B>=XT use tau=M2 X/B, and for B<=XT use any fixed c>C. Both are at most a constant times X/(B+XT). They also prove the upper half of the far-regime claim.

For A>0 and B=O(XT) one can improve this upper bound to d^2/2, by extending the finite signed-density argument of the positive-side manuscript. Fix c>d^2/2, tau=c/T, and truncate (4) at total j<=N, with (N+1)c>D0. For each fixed l<=N use k=0,...,N-l. Undo the positive Gaussian congruence and let phi_(tau,s)(y) be the Gaussian density of mean mu_s=(s-1/2)tau and variance tau. In the l,k term, the exponential-moment multiplier is

    a_l A^k p^(s(l+k)) sum_(h=0)^k J_h (-1)^(k-h)
              binom(s+m-1-l,k-h) p^((l+k)m),

where J_h=[xi^h]J_B(xi), and m denotes the unshifted moment index. Thus the corresponding signed density is the same positive prefactor a_l A^k p^(sj) times

    sum_(h=0)^k J_h/(k-h)!
      prod_(t=1+l-s)^(k-h+l-s) (partial_y+t)
             phi_(tau,s)(y+jd).                              (9)

This is exact by integration by parts on every exponential moment. All empty products are 1. With z_j=y+jd-mu_s, after extracting tau^(-k) phi_(tau,s)(y+jd), the remaining polynomial in z_j has leading zero-tau limit J_B(0)(-z_j)^k/k!. The h>0 terms are lower-degree with extra positive powers of tau. For fixed N, coefficients are uniformly bounded in B and the convergence of coefficients is uniform. As in the previous signed-density proof, for any fixed delta>0 the polynomial is positive, bounded below by a uniform positive multiple of |z_j|^k, whenever z_j<=-delta, and has absolute bound M_N(1+|z_j|)^k everywhere. The k=0 term is positive everywhere.

For each l with a_l>0 compare successive k weights at j=l+k. Their ratio is exactly

    A p^s phi_(tau,s)(y+jd)/phi_(tau,s)(y+(j-1)d)
       = p^s exp[(-c+d^2/2-d z_j)/tau].

Choose delta so eta=c-d^2/2-d delta>0. All successive weights after the last certified index z_j<=-delta have ratio <=exp(-eta/tau). If there is a positive certified k>=1, that last index lies in -delta-d<z_j<=-delta unless all terms are certified; the following finite number of polynomial factors are bounded and dominated by that last certified term. If none is certified, compare to k=0: with t=z_(l+1)+delta>0, the ratios gain exp(-d t/tau), absorbing (1+t)^k uniformly. The resulting signed density for each fixed l is pointwise >=(1-o(1)) times its k=0 baseline, uniformly in y,B. The case a_l=0 contributes zero. This argument is the finite positive-side comparison, now applied separately to each l with bounded l-dependent shifts and uniformly controlled J_h.

Summing the finite l groups leaves at least (1-o(1))J_B(0) times the unshifted Gaussian quadratic form (the l=0 baseline alone); the operator tail is o(||f||_tau^2) by (7). Both normalized Hankels are positive, proving limsup tau_*T<=d^2/2 in the finite-kappa regime.

## 4. Uniform lower bound and far-regime constants

Use the once-shifted form, so no zeroth correction. Set beta_*=log(1+p), beta_-=Delta/(2d), beta_+=C/(2d). For each sign sigma=sign A choose a fixed beta strictly between beta_- and beta_+, on the side of beta_* specified by sigma. For f_tau=z^floor(beta/tau)/O_tau let I_j=||D_(p^j)f_tau||_tau^2. By the dilation and concentration results,

    tau log I_j -> E_j=C(p^j)-2d beta j,
    tau R_tau -> 2(beta-beta_*),
    R_tau=[r d/dr log ||D_r f_tau||_tau^2]_(r=p).

Then E_1>0 and E_1>E_2>=E_j for j>=2. The exact j=1 part of (4) is

    p J_B(0) I_1 [ B/(1-p) + A(J_B'(0)/J_B(0)-R_tau) ].      (10)

The j=0 part is J_B(0).

We need a uniform small tail relative to the j=1 term, including B approaching zero arbitrarily fast. Choose beta'<beta sufficiently close that beta'>beta_- and E_2(beta')<E_1(beta). By the uniform complex-radius dilation estimate retaining the monomial (fixed-B proof, equation (12)), on a sufficiently small fixed delta0 circle and for all j>=2,

    ||D_(p^j(1-xi)) f_tau||_tau^2 <=
          exp((C(p^j)-2d beta' j+epsilon)/tau).

This uses tau floor(beta/tau)>=beta' for small tau, the uniform Poisson exponent on a compact subdisk, and the explicit monomial factor. Choose epsilon>0 so E_2(beta')+epsilon<E_1(beta). By (4), Cauchy-Schwarz, and the geometric coefficient weights from (7), the whole j>=2 part is at most

    M3 (B+X)^2 exp((E_2(beta')+epsilon)/tau).                  (11)

For clarity the sum over l+k>=2 of [B/(1-delta0)]^l[X/delta0]^k is at most a constant times (B+X)^2 uniformly for B<=B0 and small X, since both ratios are bounded strictly below 1. The prefactor of (11) thus retains second order in the joint small parameters.

Now take tau=c X/(B+XT). The bracket in (10), divided by B+XT, is

    B/[(1-p)(B+XT)] - 2 sigma(beta-beta_*)/c + o(1),

uniformly, since J_B'/J_B is bounded and tau->0 uniformly. Choose c>0 sufficiently small that this is bounded above by a negative constant, and also c<E_1(beta). The magnitude of (10) tends to infinity uniformly: B+XT>=XT, and tau log[1/(B+XT)]<=c for small X (if B+XT>1 the inequality is automatic). Thus the j=0 baseline is negligible. The ratio of (11) to (B+XT) I_1 tends to zero uniformly, because (B+X)^2/(B+XT) is bounded and the exponential gap is strict. The shifted form is negative. At each tau a finite polynomial approximant retains the negative value by continuity in H^2. Upward closure of the Stieltjes-admissible tau set proves the lower half of (1).

If B/(XT)->infinity, instead take tau=c X/B. Now tau log(1/B)->0 (B>=X eventually), and the bracket (10) divided by B tends to 1/(1-p)-2 sigma(beta-beta_*)/c. The same tail and baseline argument applies. For positive c<2(1-p)sigma(beta-beta_*) this is negative. Send beta up to beta_+ on A>0 and down to beta_- on A<0 to obtain (2).

## 5. Critical-window witnesses and explicit phase bounds

Suppose B/(XT)->kappa finite. Take tau=c/T with c>0, and now allow any fixed beta>=0. Equation (10), divided by p J_B(0) I_1 XT, tends to

    kappa/(1-p) - 2 sigma(beta-beta_*)/c.                     (12)

The j=1 term grows at exponential rate E_1-c if this limit is strictly negative. To dominate the j=0 baseline we require E_1>c. For every fixed j>=2, (6) gives upper exponential rate E_j-jc; these are strictly smaller than E_1-c provided

    c+2d beta>Delta,

by concavity C(p^j)-C(p)<=(j-1)Delta. The tail j>=N is o(1) by (7), taking Nc>D0. Thus a negative shifted witness exists for every c,beta satisfying all three strict conditions

    0<c<C-2d beta,   c+2d beta>Delta,
    2 sigma(beta-beta_*) > kappa c/(1-p).                     (13)

On A>0, choose beta between beta_*+kappa c/[2(1-p)] and (C-c)/(2d). Such beta exists exactly when c<L/(1+r), and the second condition is automatic since 2d beta>U>Delta. This proves the positive lower bound.

On A<0 choose beta>=0 close to the smallest value allowed by c+2d beta>Delta, namely max(0,(Delta-c)/(2d)). The third condition is possible exactly (with strict inequalities away from the boundary) when r c < U-max(0,Delta-c). Also c<C ensures room for the first condition, since Delta<C. For c>Delta the last condition becomes c<U/r, giving limiting supremum min(C,U/r) when r<=U/Delta. For r>U/Delta the available c are below Delta and the condition is (r-1)c<U-Delta, giving the second branch of H_-. Equality at the junction is attained in the liminf by taking strict c just below the displayed value. This proves the negative lower bound and the exact constant region (3). For a mere limsup bound on kappa, the same witness choices use its upper bound in (12), so the conclusion is unchanged.

## 6. Scope and remaining questions

The uniform theorem gives the entire crossover order and an exact plateau of the negative-side constant. The pure and compact regimes are not separate singular approximations: the crossover parameter is B/(|A| log(1/|A|)). The sharp critical-window function for larger kappa, the fixed-p positive-side sharp constant, and the sharp linear constants remain open. No numerical experiment is used as a proof dependency; the argument builds on the previously proved analytic Hardy and density estimates. Independent review and external priority remain pending.
