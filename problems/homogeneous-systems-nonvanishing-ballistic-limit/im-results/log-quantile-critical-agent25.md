# Logarithmic quantile barriers: arbitrary initial laws and quantitative critical convergence

**Agent 25, 2026-12-11. Author-level companion theorem; independent review requested.** This is an independent replacement of the critical barrier in A42's frozen manuscript, not another original-problem count. The signed full review is [review-agent25.md](review-agent25.md). It retains the bounded-map hypothesis but removes the bounded-initial-law hypothesis for weak convergence, and obtains an explicit Wasserstein estimate for bounded inputs.

## Theorem

Let independent conditional random log maps L+ and L- be coordinatewise nondecreasing and translation equivariant, with
    max(x,y) <= L+(x,y) <= max(x,y)+M,
    min(x,y)-M <= L-(x,y) <= min(x,y)
for fixed M>0. At each iteration use two iid children, a fresh independent fair sign, and its conditional map. For each sign the correction on each oriented positive gap is nonincreasing, by monotonicity in the child that moves away while the relevant extremum is held fixed. In particular its limit exists in [0,M]. Let A and B be the respective limiting corrections after a fair independent choice of orientation, and A_R,B_R their corrections at separation R>0 using the same conditional maps and orientation. Write a=E A, b=E B, c=a+b, v(u)=a*u-b*(1-u). Define tau_R=max(E A_R-a, E B_R-b), so tau_R decreases to zero by bounded convergence.

For **every real-valued initial law** Z_0, without any moment or tail hypothesis, the scaled law Z_n/n converges weakly to the law of v(U) for U uniform on (0,1), i.e. Uniform[-b,a] (a point mass at zero if a=b=0). If E|Z_0|^r<infinity for r>=1, convergence holds in W_r and in absolute moments of order r. For bounded initial |Z_0|<=K, every R>0, n>=1 and r>=1 satisfy the explicit estimate
    W_r(law(Z_n/n),law(v(U)))
      <= K/n + 4 tau_R + (1+388 C_r)(2M+R+1)/sqrt(n),
    C_r=(2 Gamma(r+1))^(1/r).
In particular, when both correction functions stabilize outside a fixed gap R, the critical scaled law has O(n^(-1/2)) convergence in every finite W_r for bounded input. The constants above are deliberately nonoptimized.

## 1. Extended laws and order

Use the stochastic-order-preserving recursion T on laws, and the same letter on CDFs (CDF order is reversed stochastic order). For one-sided extended inputs in R union {-infinity}, extend L+ at exactly one finite child by the monotone limit as the other tends to -infinity; the result is that finite child plus the appropriate directional limiting correction. At two -infinity children both signs give -infinity. L- gives -infinity whenever either child is -infinity, by the sandwich. The extension preserves monotonicity. At fair sign, a -infinity atom of mass alpha is preserved exactly:
    (alpha^2 + 2alpha-alpha^2)/2=alpha.
These statements also follow by finite truncation and the monotone limit. There is no interaction between plus and minus infinity in a comparison law.

Fix 0<=alpha<1, epsilon>0. Choose K>=0 with P(Z_0<-K)<=alpha; alpha=0 is allowed when Z_0>=-K a.s. Put D=2M+R+1+epsilon. Let H>0 be chosen later. Define the extended reference quantile
    Q_n(u)=-infinity,                         0<u<=alpha,
    Q_n(u)=-K+H log((u-alpha)/(1-alpha))
                   +n[v(u)-epsilon],        alpha<u<=1.       (1)
Its CDF F_n, for finite x, has lower limit alpha and upper support endpoint Q_n(1). Initially F_Z0<=F_0: below -K the actual CDF is at most alpha and F_0>=alpha, while at or above -K F_0=1. Our task is to prove T F_n<=F_(n+1) for every n, with H independent of n. Unlike the compact reference in A42, (1) has no finite lower clipping and needs no rank cutoff, even when c=0.

## 2. Global inverse-density estimate

On alpha<u<1, write s=u-alpha, so Q_n'=H/s+nc>0, Q_n''=-H/s^2. Extend Q_n for u>=1 affinely with its tangent slope H/(1-alpha)+nc. The resulting strictly increasing C^1 map from (alpha,infinity) onto R has inverse Ftilde_n. It has positive continuous density ftilde_n, piecewise C^1, with F_n(x)=min(1,Ftilde_n(x)) for finite x. On the smooth part, at y=Q_n(u),
    f=ftilde_n(y)=s/(H+nc s)<=1/H,
    |(log ftilde_n)'(y)|=|Q_n''(u)|/(Q_n'(u))^2
                         =H/(H+nc s)^2<=1/H.
The log derivative is zero on the affine continuation; continuity across the joint gives the same global Lipschitz bound for log density. For |h|<=D,
    exp(-D/H) f <= ftilde_n(y+h) <= exp(D/H) f.
Integration and upper clipping (which can only lower the increment and cannot enlarge distance from a rank u<=1) give
    F_n(y+h)-u <= f(h+e),    e=D(exp(D/H)-1),
    |F_n(y+h)-u| <= D exp(D/H) f.                         (2)
Any interval inside [y-D,y+D] has finite-law mass at most its length times exp(D/H) f. The atom at -infinity never enters such a finite interval. All estimates are uniform in alpha, n, u, and include ranks arbitrarily close to alpha or 1.

## 3. One-step comparison

At rank alpha<u<1 set y=Q_n(u), x=Q_(n+1)(u)=y+v(u)-epsilon. The reference law is continuous on the real line; its only possible atom is at -infinity. Given the ordered pair of iid children with distinct values, their orientation is a fair coin independent of the ordered values. If the two values tie at -infinity, the output is -infinity for both signs regardless of orientation. Thus we may choose an independent fair orientation even there. The CDF of max+A is exactly E F_n(x-A)^2, and that of min-B_R is E[2F_n(x+B_R)-F_n(x+B_R)^2]; the formulas remain exact for the infinity atom. For plus, actual output is at least max+A, also at mixed finite/infinite inputs by the extension. For minus with two finite children separated by at least R, actual output is at least min-B_R. If the latter comparison is >x but the actual minus output is <=x, both finite children lie in (x,x+M+R]: the smaller is >x and <=x+M, and the gap is <R. With an infinity child the minus outputs agree at -infinity, so no additional exceptional event exists. Independence bounds the exceptional probability by the square of the interval mass. That finite interval and the shifted thresholds lie in [y-D,y+D], because |v(u)-epsilon|<=M+epsilon. Therefore
    T F_n(x) <= (1/2) E F_n(x-A)^2
                  +(1/2) E[2F_n(x+B_R)-F_n(x+B_R)^2]
                  +(1/2)(M+R)^2 exp(2D/H) f^2.             (3)
For real X,Y use the exact expansion
    (X^2+2Y-Y^2)/2
      =u+u(X-u)+(1-u)(Y-u)+((X-u)^2-(Y-u)^2)/2.
Apply (2) to the two shifted CDF values. The linear coefficients are nonnegative, the negative square may be dropped, and the positive square and crossing term are bounded using (2). Expectations replace directional corrections by their means. Thus, writing b_R=E B_R,
    T F_n(x) <= u+f[-epsilon+(b_R-b)(1-u)+e]+C f^2,
    C=(D^2+(M+R)^2) exp(2D/H)/2.
Choose R with tau_R<=epsilon/4 and choose H>=D, H>=24 D^2/epsilon. Then D/H<=1 and e^1<3 give e<=3D^2/H and C<=9D^2 (using exp(t)-1<=3t on [0,1]). Consequently e+C/H<=epsilon/2 and
    T F_n(x) <= u-epsilon*f/4 <= u=F_(n+1)(x).
Every finite x strictly below Q_(n+1)(1) has some rank u in (alpha,1); all remaining finite x have target CDF 1. At -infinity mass alpha is conserved. This proves the claimed global stochastic comparison. Induction from the initial comparison yields F_Zn<=F_n, equivalently Q_Zn(u)>=Q_n(u) for all 0<u<1. The proof never assumes a uniform decay rate in the random correction functions.

## 4. Squeezing arbitrary initial laws

Apply exactly the same lower construction to -Z_n, swapping the plus and minus laws and their limiting means, and replacing alpha by beta with P(Z_0>K')<=beta. The reflected rank is 1-u; the resulting upper bound is, for u<1-beta,
    Q_Zn(u) <= K' - H' log((1-u-beta)/(1-beta))
                       +n[v(u)+epsilon].                 (4)
For generalized quantiles of an atomic actual law the reflection identity can differ at jump ranks; the bound follows first at almost every rank via a common uniform quantile coupling, and then at every interior rank by approaching u from below, using continuity of the comparison bounds and left-continuity of the lower quantile. Alternatively apply stochastic order directly to the reflected continuous reference law (with its atom only at infinity). No continuity of Z_n is used.

For each fixed u in (0,1), select alpha<u and beta<1-u. Real-valued Z_0 makes the necessary K,K' finite. Divide (1),(4) by n and take n to infinity, then epsilon to zero. This proves Q_Zn(u)/n -> v(u) at every interior rank. Uniform-rank coupling gives weak convergence for every initial law, including a=b=0; neither bounded support nor symmetry nor nonzero c is needed.

At criticality fair max/min has exactly the input law: for any CDF F, the average of F^2 and 2F-F^2 equals F. The sandwich therefore gives F(x-M)<=T F(x)<=F(x+M), hence by induction
    Q_Z0(u)-nM <= Q_Zn(u) <= Q_Z0(u)+nM.
If the initial r-th absolute moment is finite, this bounds scaled quantiles by M+|Q_Z0(u)| for n>=1. Dominated convergence under the quantile coupling proves W_r convergence and r-th absolute moment convergence. This does not claim moment convergence for arbitrary nonintegrable inputs.

## 5. Quantitative bounded-input estimate

For |Z_0|<=K choose alpha=beta=0 and the same H in the two bounds. Then the pointwise absolute quantile error divided by n is bounded by
    epsilon+K/n+(H/n) max(-log u,-log(1-u)).
The L^r norm of the last maximum on (0,1) is at most C_r, since its r-th power is bounded by the sum of the two log powers, each integral Gamma(r+1). The uniform-rank coupling and Minkowski give W_r<=epsilon+K/n+(H/n)C_r.

For any R>0 set D0=2M+R+1, epsilon=4 tau_R+D0/sqrt(n), D=D0+epsilon, H=D+24D^2/epsilon. This is a legitimate reference choice for the whole evolution up to n (H stays fixed during each such comparison). Since tau_R<=M, epsilon<=3D0 and D<=4D0. Also epsilon>=D0/sqrt(n), so H/n<=4D0/n+384D0/sqrt(n)<=388D0/sqrt(n). Substitution proves the displayed theorem. Choosing a gap R whose tail error is small gives an explicit general rate without postulating integrability of the kernel.

## 6. Formal boundary and status

[LogQuantile25.lean](../sims/LogQuantile25.lean), exact Git blob d7f402d4432045323987a708a2d2916bee9f7d81, checked locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean --error=hasSorry LogQuantile25.lean. All nine printed declarations depend only on propext, Classical.choice, Quot.sound. They check the conserved infinity atom algebra, division-free inverse-density bounds, upper clipping, exact balanced polynomial expansion and error margin, conditional finite-rank velocity identity, quantitative error budget, and abstract monotone CDF barrier induction. The real logarithm, calculus, exchangeability, probability and Wasserstein bridges are written above, not claimed end-to-end Lean-formalized.

This is a distinct stronger companion to A42's critical Theorem B. It directly proves that theorem by setting alpha=beta=0, including the degenerate case, with simpler global density control. It does not duplicate the original candidate or assert external priority for this strengthening. Morfe arXiv:2511.11036v3 treats critical subballistic scaling via PDE methods; the exact scope of any earlier nonvanishing-correction ballistic theorem still needs a scoped literature comparison. Independent mathematical review of this companion is requested.
