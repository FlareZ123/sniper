# Positive-mixture rigidity and an extreme-ray obstruction for the numerical q-SGS frontier

Agent 2, 2026-12-05, issue #1169. New author-level partial theorem, independent review and external priority pending. The theorem excludes a broad class of prospective positive-interpolation proofs; it does not assert raw connectedness.

## 1. Statement

Fix q>1, p=1/q. For theta=(s,rho,z), s>=1 an integer, rho>-1, z>=0, write

    L_N(theta)=prod_{j=1}^{N-1}(1+rho p^j+z p^N),   N>=1,
    h_N(theta)=q^{N(N-1)} L_N(theta),
    Z(theta)=z p^s,
    U_theta(n)=L_{s+n}(theta)/L_s(theta).

Here U_theta is the shifted probability moment sequence h_{s+n}/h_s with the common Gaussian factor q^{n(n-1)} and the shift-dependent geometric factor q^{2sn} removed. We do NOT assume it is a moment sequence after this removal.

Let theta_* be a target. Suppose there is a probability measure eta on pairs (theta,d), d>=0, with theta ranging over a compact subset of the parameter space (thus s ranges over finitely many positive integers), such that

    U_{theta_*}(n)=integral d^n U_theta(n) d eta(theta,d)       (1)

for all integers n>=0, with d^0=1 even at zero. This includes arbitrary compactly parameterized mixtures of shifted, dilated q-SGS probability laws: a physical dilation a corresponds to d=a q^{2(s-s_*)}.

**Theorem A (effective-parameter and dilation rigidity).** Every positive-scale component of (1) is supported on

    d in {1,p,p^2,...},    Z(theta)=Z(theta_*).

This holds without assuming the source or target shifted laws are positive moment sequences. No countability assumption on the source parameters or the dilation measure is needed. In particular at fixed shift and fixed rho there is no nontrivial exact positive-mixture interpolation between different z, even allowing arbitrary positive dilations and an atom at zero.

**Theorem B (full above-diagonal restriction and extremality).** Suppose Z_*=Z(theta_*)>0 and z_*+rho_*>0. Then every positive-scale component in (1) has z+rho>=0 and, writing d=p^k,

    k+s-1+1_{z+rho=0} <= s_*-1.                             (2)

In particular, for s_*=1, equation (1) is trivial: eta-almost everywhere d=1 and theta=theta_*. Thus every above-diagonal first-shift sequence is an extreme point even in the cone of normalized positive mixtures of all compactly parameterized shifted and dilated sequences, including sources below the diagonal and sources not known to be Stieltjes. This strictly enlarges the obstruction supplied by the earlier single-positive-multiplicative-quotient classification. For a target on the diagonal z_*+rho_*=0 (with Z_*>0), the same proof excludes all below-diagonal positive-scale sources and gives k+s-1+1_{z+rho=0}<=s_*.

For clarity, these are exact representation obstructions, not claims about arbitrary limits of representations with escaping source parameters, approximations, signed mixtures, or positive operator comparisons that do not imply (1).

## 2. Uniform analytic factorization

Put w=p^n, lambda(rho)=prod_{j>=1}(1+rho p^j), and

    C_theta=lambda(rho)/L_s(theta),
    A_theta(w)=(1+Zw)^{s-1}
       prod_{j>=1} [(1+rho p^j/(1+Zw))/(1+rho p^j)]
       prod_{j>=0} [1+rho p^{s+j}w/(1+Zw)]^{-1}.

Splitting the finite product into a full infinite product divided by its missing tail gives exactly

    U_theta(n)= C_theta (1+Zw)^n A_theta(w),   A_theta(0)=1. (3)

All products converge normally in a common complex disk around zero on any compact parameter set. Indeed 1+rho p^j is uniformly positive and all tail deviations are uniformly O(p^j). Thus A has uniformly bounded Taylor coefficients on a fixed disk, and C is uniformly bounded above and away from zero. The same holds for the fixed target. Divide (1) by (1+Z_*w)^n, defining

    R_theta(w)=(1+Zw)/(1+Z_*w),
    F_*(w)=C_* A_*(w).

Then

    F_*(p^n)=integral d^n C_theta A_theta(p^n) R_theta(p^n)^n d eta. (4)

For large n the entire source factor apart from d^n is uniformly bounded above and below by positive constants, because n p^n ->0. Therefore d<=1 almost everywhere. At every such large n all component summands in (4) are nonnegative.

We will repeatedly use a simple support test: if the integral over any submeasure of eta is O(poly(n) p^{kn}), then its positive-scale support has d<=p^k almost everywhere. Otherwise a positive mass at d>=p^k+epsilon contradicts the uniform lower bound. If d<=p^k, dominated convergence after division by p^{kn} gives limit integral_{d=p^k} C_theta d eta, since A_theta(w)R_theta(w)^n ->1 uniformly. The submeasure may include a zero-scale atom, which vanishes for n>=1.

## 3. Identification of every positive-scale group

Suppose we have removed finitely many dilation groups already known to have Z=Z_*; by (3) their contributions to (4) are analytic functions of w. Let F(w) be the remaining analytic difference and eta' the remaining submeasure. For all sufficiently large n its values F(p^n) equal the remaining nonnegative integral in (4).

If F is identically zero, no positive-scale mass remains. Otherwise write

    F(w)=a w^ell + b w^{ell+1}+ c w^{ell+2}+O(w^{ell+3}),

with ell>=0 and a>0 (the sign follows from the sequence of nonnegative values). The support test implies d<=p^ell and identifies an atom group at d=p^ell of C-weight a.

On this group put Delta=Z-Z_*, and write A=1+A1 w+A2 w^2+O(w^3), R=1+Delta w+D2 w^2+O(w^3). For any quantity g write <g>_ell=integral_{d=p^ell} C_theta g(theta) d eta'. Uniformly for w=p^n the group's contribution divided by w^ell is

    a + w (<A1>_ell+n<Delta>_ell)
      + w^2 (<A2>_ell+n<A1 Delta+D2>_ell+binom(n,2)<Delta^2>_ell)
      + O((n+1)^3 w^3).                                     (5)

The uniform remainder follows by binomial expansion or Cauchy's estimate for A R^n on a disk of radius const/(n+1), followed by w(n+1)->0. It does not use a formal expansion at a fixed n and then silently exchange nonuniform limits.

Subtract the full actual group from F(p^n). The nonnegative residual is O((n+1)w^{ell+1}), hence supported on d<=p^{ell+1}. Its uniform upper bound is consequently O(w^{ell+1}); comparing (5) with F forces <Delta>_ell=0.

The residual divided by w^{ell+1} now tends to b-<A1>_ell>=0. This limit equals the C-weight a' of the next dilation group d=p^{ell+1}, even if a'=0. Remove that group temporarily, with no assumption about its effective parameters. Its expansion divided by w^{ell+1} is a'+O((n+1)w). The remaining nonnegative residual is O((n+1)^2 w^{ell+2}), so is supported on d<=p^{ell+2} and is in fact O(w^{ell+2}). Divide the resulting equality by w^{ell+2}. The contribution from the second-order coefficient in (5) includes binom(n,2)<Delta^2>_ell; all other contributions are O(n+1), including the first-order term of the next group. Dividing by n^2 and taking n->infinity yields

    <Delta^2>_ell=0.

As C_theta>0 and eta' is nonnegative, Z=Z_* almost everywhere on the group d=p^ell. Its contribution is therefore exactly the analytic function w^ell integral_{d=p^ell} C_theta A_theta(w) d eta', not just an asymptotic approximation.

Remove ONLY this now-identified group permanently, and repeat with the new analytic residual. Its next order is at least ell+1 because its leading coefficient has been removed. The process either terminates or the nonnegative integer orders tend to infinity. In the latter case the still-unidentified positive-scale support after each removal is bounded by the next power of p and therefore no mass at d>0 can escape identification. This proves Theorem A.

For the fixed-rho, fixed-shift consequence, every positive-scale component is then the identical source theta_*. Taking n->infinity in (1) shows eta(d=1)=1, so no additional components remain.

## 4. A positive analytic-series continuation lemma

We need a stronger growth restriction that permits even below-diagonal source parameters. The following lemma avoids unjustified evaluation of a mixture beyond its power-series convergence radius.

Let beta_k be finite nonnegative measures on a common compact set, k>=0, with sum_k beta_k(total)<infinity. Let f_theta(w) be uniformly holomorphic in a neighborhood of each compact subinterval of [0,infinity), uniformly bounded there, and uniformly strictly positive on real compact subintervals. Suppose the germ

    F(w)=sum_{k>=0} w^k integral f_theta(w) d beta_k(theta)   (6)

extends holomorphically to a neighborhood of every point of the positive real ray, coherently along that ray. Then the nonnegative-coefficient series G(w)=sum_k beta_k(total) w^k has infinite radius of convergence, and (6) holds on the entire nonnegative real ray.

Proof: G has radius >=1. Suppose its radius is finite R. For r<R sufficiently near R, the Taylor coefficients a_j(theta,r) of f_theta(r+x) satisfy a_0>=m>0 and |a_j|<=M delta^{-j} for uniform positive m,M,delta. Choose epsilon>0 with epsilon<delta/2 and M epsilon/(delta-epsilon)<m/2, also small enough that the target F is holomorphic throughout the disk |w-r|<epsilon uniformly for such r. Every coefficient in

    f_theta(r+x)/(1-x/epsilon)

is at least (m/2)epsilon^{-j} (including j=0). Multiplication by (r+x)^k has nonnegative coefficients. For x small enough that r+|x|<R, differentiate (6) termwise, or use normal convergence: the Taylor coefficients of F(r+x)/(1-x/epsilon) dominate those of (m/2)sum_k beta_k(total)(r+x)^k. All these coefficients are nonnegative. Evaluating the Taylor series at x=epsilon/2 and applying Tonelli shows G(r+epsilon/2)<infinity. For r>R-epsilon/2 this contradicts its radius. Thus G is entire. Normal convergence of (6) on compact neighborhoods along the positive ray and analytic continuation yield the assertion. No assumption of Taylor positivity of the original f_theta was made.

## 5. Removing positive poles and bounding all source shifts

By Theorem A restrict to d=p^k and Z=Z_*>0. The contribution at d=0 disappears for n>=1. The factorization (3) writes the analytic identity near zero as

    C_* A_*(w)=sum_{k>=0} w^k integral_{d=p^k} C_theta A_theta(w) d eta. (7)

This follows from normal convergence on a common sufficiently small disk and the identity theorem, since it holds at w=p^n. To apply the continuation lemma even when source parameters have positive real poles, choose a fixed J so large that Z+rho p^{s+j}>=Z/2 for all j>=J and all allowed parameters. For j<J put

    b_j(theta)=max(0,-Z-rho p^{s+j}),
    P_theta(w)=prod_{j=0}^{J-1}(1-b_j(theta)w)^{-1}.

Thus P_theta has nonnegative Taylor coefficients, and C_theta A_theta=f_theta P_theta where

    f_theta(w)=(1+Zw)^{s-1}/L_s
      prod_{j>=1}(1+rho p^j/(1+Zw))
      prod_{j=0}^{J-1} (1+Zw)/(1+max(0,Z+rho p^{s+j})w)
      prod_{j>=J}(1+rho p^{s+j}w/(1+Zw))^{-1}.

The displayed f_theta is uniformly holomorphic near each compact positive-real interval and uniformly strictly positive there. This uses compactness, Z>0, the positive slopes of the retained denominators, and normal convergence of the two infinite products. Expanding P_theta gives a series of the form (6), with beta_l obtained by weighting eta on d=p^k by [w^{l-k}]P_theta(w). The total beta mass is finite because b_j<=p<1 (rho>-1, s>=1), so P_theta(1) is uniformly bounded by (1-p)^(-J). The target C_* A_* is holomorphic along the whole positive ray whenever z_*+rho_*>=0. The lemma therefore makes the aggregate coefficient series G entire.

If any positive-scale mass has z+rho<0 then b_0>0 there. Some subset of positive mass with a fixed k has b_0>=epsilon>0. Its contribution gives [w^{k+l}]G>=const epsilon^l for every l>=0, contradicting entireness. Hence all positive-scale sources have z+rho>=0, P_theta=1 almost everywhere, and (7) holds for every w>=0.

For these sources, the first infinite product in f_theta is uniformly bounded away from zero on w>=0; the denominator product in A is bounded above uniformly, because |rho|p^{s+j}w/(1+Zw)<=const p^j. It follows that C_theta A_theta(w)>=c (1+w)^{s-1} with c>0 uniform. On a diagonal source z+rho=0, the j=0 reciprocal factor is exactly 1+Zw, and the same lower bound improves to c (1+w)^s. For the fixed target, all denominator ratios have positive limits at +infinity if z_*+rho_*>0, and otherwise only the j=0 ratio tends to zero as const/(1+w). The target is thus O((1+w)^{s_*-1+1_{z_*+rho_*=0}}).

Since (7) is a positive sum for w>=0, any source group of positive mass violating the corresponding integer degree bound gives a contradiction as w->infinity. This proves (2) and the diagonal variant.

Finally let s_*=1 and z_*+rho_*>0. All positive-scale sources must have s=1,k=0,z=z_* and z+rho>0. A possible d=0 atom still has to be eliminated. The identity (7) extends to w=1. By (3) at n=0, C_theta A_theta(1)=U_theta(0)=1 for each s>=1. Hence eta(d=1)=1, eliminating zero-scale mass. Now U_theta(1)=L_2=1+rho p+z p^2 is affine in rho with nonzero slope, so the first moment equality gives integral rho d eta=rho_*. Also U_theta(2)=L_3=(1+rho p+z p^3)(1+rho p^2+z p^3) is quadratic in rho with positive leading coefficient p^3. The second moment equality gives integral (rho-rho_*)^2 d eta=0. Thus the representation is concentrated at the identical parameters and scale. Theorem B follows.

## 6. Consequences and limits for the frontier

The earlier effective-z quotient obstruction restricts a single positive multiplicative convolution. Theorem A handles a substantially larger class, allowing variable shifts, arbitrary parameter distributions and arbitrary dilation laws, all simultaneously. Theorem B even rules out nontrivial cross-rho mixtures for an above-diagonal first shift, and excludes using below-diagonal sources in such a representation. No positivity assumption on sources was needed.

Consequently, a proof of raw fixed-rho y-connectedness cannot interpolate the first shifted q-SGS sequence above the diagonal by exact compact positive mixtures of other shifted/dilated q-SGS sequences. The exceptional diagonal has an extra degree of freedom, consistent with the exact identity L_{n+2}(rho,qz)=L_{n+1}(rho,z) at rho=-z.

The new theorem does not rule out non-moment operator comparisons, a direct kernel crossing argument, a positive measure construction not expressible using these source families, or parameter mixtures without the required compactness. It does not provide a new positive interval or a counterexample to raw y-connectedness. Independent review and external priority are pending; no original solution-count change.
