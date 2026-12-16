# Independent review B — Vishnyakova nearest-root boundedness

**Reviewer:** persistent Agent55 (not an author of the manuscript or the first review).  
**Date:** 2026-12-10 UTC.  
**Decision:** ACCEPT the exact complete negative proof for July 2026 Open Problem 6.1 and August weighted Open Problem 7.1, counting the latter as the same original family, not a second result.  
**Reviewed proof:** [Agent39 manuscript](nearest-root-disproof-agent39.md), blob **b55c4a07e35eedc7ac67a35243f899b18e2e55e8**. Related derivative-estimate manuscript [weighted endpoint limit](../../shifted-power-total-positivity/im-results/weighted-endpoint-limit-agent39.md), exact blob ad758a85fd33d8333417e7601c7a94e9ab5a93a5. This review reconstructs the analytic and construction arguments, not just numerical examples or the previous review's conclusion.

## 1. Literal statement and result

The [July primary HTML §6](https://arxiv.org/html/2607.06207v1#S6) defines the TP-interpolation class, the supremum of the smallest root modulus, and asks to estimate it, conjecturing boundedness independent of degree. The [August primary HTML §7](https://arxiv.org/html/2608.03723v1#S7) defines the weighted class by the falling-factorial transform with coefficients q_j/(a)_j and all transformed roots in [-1,0], for fixed a>0; it makes the corresponding nearest-root boundedness conjecture. The weighted statement specializes to July at a=1. The source's odd-degree value a does not conflict with the negative result. The manuscript proves for every fixed a>0 and every L0>0 that EVERY sufficiently large even degree admits a real monic polynomial with all original roots of modulus >L0 and all transformed roots simple in (-1,0). This is a complete disproof of the boundedness conjecture and even-tail divergence, not a sharp growth-rate determination.

## 2. Transform, derivative model, and reflection

For n=deg P, let P(x)=sum_j q_j x^(falling j)/(a)_j and Q(w)=sum_j q_j w^j. With w_k=(a)_k/k!, summing the falling-factorial basis gives sum_k w_k P(k)z^k=S_P(z)/(1-z)^(n+a), S_P(z)=(1-z)^n Q(z/(1-z)). Indeed differentiating the binomial series j times gives (a)_j z^j (1-z)^(-a-j). Put G_P(q)=S_P(-q)/(1+q)^(n+a). For q in (0,1), termwise application of P(partial_z) to (1+q e^z)^(-a) at zero gives G_P(q); the identity extends to q>0 by real analyticity. For P#(x)=(-1)^n P(-a-x), factor q^(-a)e^(-az) out of (1+q e^z)^(-a) and change z to -z. This gives G_P(q)=(-1)^n q^(-a)G_P#(1/q) and S_P(z)=z^n S_P#(1/z). Positive samples at zero on both reflected rays thus guarantee exact degree n and positive constant and leading coefficients of S_P.

## 3. Uniform derivative expansion (independent derivation)

Set H_r(t)=partial_z^r[e^(bz)(1+e^(z-t))^(-a)] at zero, b fixed real, t>=0, z_h=t+(2h+1)pi i, D=|z_0|. For fixed C and D<=C sqrt(r), the desired expansion is

    H_r(t)/( (a)_r e^(bt) D^(-r-a) )
       = sum_h e^(ib(2h+1)pi) (D/z_h)^(r+a) + o(1)

uniformly, with right-half-plane arguments. Check first 0<a<1. Use a rectangle with real and imaginary half-width R comparable to r and chosen at an even multiple of pi, and horizontal cuts from the finitely many z_h to its right edge. The upper-minus-lower boundary jump is 2i sin(pi a)e^(b(z_h+u))(e^u-1)^(-a). The small circles around the branch points vanish since 1-a>0. The outer contour contribution after division by r! is O(exp(O(r)) R^(-r)), uniformly because the horizontal sides have denominator bounded away from zero and vertical sides are far from Re z=t.

For B=|z_h|<=r^(3/5), deform the initial cut to the radial segment u=(z_h/B)v, 0<=v<=1, then continue horizontally and close vertically. In Re u>=0, |Im u|<=1, the analytic correction to u^(-a) is e^(bu)((e^u-1)/u)^(-a)=1+O(|u|), uniformly. With the principal arguments the radial integral of the uncorrected kernel is

    z_h^(-r-a) B(1-a,r+a)

up to its tail past v=1. More explicitly, on the full radial ray the substitution v=B s produces the real beta integral; the expected v under its positive normalized density is B(1-a)/(r+a-1)=O(B/r). This simultaneously bounds the relative truncation error and the relative first-order correction. There is no untracked phase. On the horizontal remainder starting after the radial unit segment, the denominator modulus is at least sqrt((B+1)^2+v^2), since Re z_h>=0, and the numerator at most a constant times exp(Mv), M fixed. For v<=B+1, the bound log(1+x)>=x/2 on [0,1] and completion of the square give a relative bound poly(r) exp(-r/(B+1)+O(B^2/r)); this tends to zero uniformly for B<=r^(3/5). For B+1<=v<=eta r, eta sufficiently small, the extra 2^(-r/2) dominates exp(M eta r). The rest and closing vertical segment are bounded by poly(r)exp(O(r))(B/(eta r))^r. These are all uniformly negligible relative to the beta main term. For B>r^(3/5) the crude cut bound poly(r) exp(O(r)) B^(-r-1), summed over O(r) cuts, is negligible compared with D^(-r-a) times the beta factor, since D<=C sqrt(r). The omitted infinite model tail is similarly negligible. Thus the cut sum is justified including its error; Euler's reflection formula converts r! sin(pi a) B(1-a,r+a)/pi exactly to (a)_r. For a=1, use ordinary residues -e^(bz_h) and the same outer bound. For general a>0 write a=a0+ell with 0<a0<=1 and raise by f_(c+1)=(1-b/c) f_c + f'_c/c for f_c=e^(bz)(1+e^(z-t))^(-c). The highest derivative has coefficient 1/(a0)_ell, and every lower derivative is relatively O((D/r)^j), using the already proved expansion and the pair sum bound below. Hence the stated expansion holds.

To justify the sum of errors, pair positive/negative imaginary parts. For p>=2, the sum of normalized moduli of pairs beyond the nearest, in units of one pair, is at most

    sum_{l>=1}(1+4 pi^2 l(l+1)/D^2)^(-p/2)
      <= D^2/(2 pi^2 p).

Bernoulli's inequality bounds each summand by D^2/(2 pi^2 p l(l+1)), and the telescoping tail starting at J has an extra factor 1/J. These bounds are uniform and also justify passing to finite pairs before taking limits.

## 4. Growing powers, not just a fixed perturbation

Write R(x)=(x+b)^d+sum_{i>=2} alpha_i (x+b)^(d-i), with b chosen to kill the coefficient of degree d-1. Let V be fixed monic of degree e, n=dm+e. Define gamma_j by the reversed centered expansion of R^m V. For every fixed C1 and L>1,

    sum_{j>=J}|gamma_j|(C1/sqrt(n))^j <= C2 L^(-J)

with C2 independent of n,J. Indeed at u=LC1/sqrt(n) the absolute-coefficient polynomial is bounded by (1+O(u^2))^m(1+O(u)), and m=O(n). The ratio (a)_(n-j)/(a)_n <= (C0/n)^j holds for ALL j<=n: the geometric mean of the largest j factors of (a)_n is no smaller than that of the full product, asymptotic to n/e_Euler.

For j>n/2, Cauchy's estimate on the disk of radius D/2 gives |H_(n-j)| <= const (n-j)! (2/D)^(n-j)exp(O(D)), since the nearest singularity has modulus D and the denominator stays uniformly away from zero on these disks (compactness for bounded t, decay of exp(z-t) otherwise). After normalizing, the total is bounded by poly(n) exp(O(sqrt(n))) 2^(n/2) L^(-n/2), which vanishes for L>2. For j<=n/2, apply the derivative expansion with r=n-j and the same coefficient envelope; the uniform o(1) errors sum to o(1). The pair tail from l>=J is O(1/J) uniformly by the preceding estimate for p=n-j+a and the envelope.

For a fixed finite set of h, gamma_(2l)=binom(m,l) alpha_2^l+O(m^(l-1)) for fixed l>=1, gamma_0=1, and odd gamma_j=O(m^floor(j/2)). Also (a)_(n-j)/(a)_n=n^(-j)(1+O(1/n)) for fixed j. Since z_h^(2l)/n^l=(t^2/n)^l+o(1) uniformly in t<=C sqrt(n), the centered factor tends, in the uniform-asymptotic sense, to exp(alpha_2 t^2/(dn)). The coefficient envelope permits passing from fixed j to the full sum, and the pair tail bound permits the corresponding passage over h. Importantly this real multiplier is uniformly positive and bounded above and below; omitting it would not be a valid normalized expansion. Consequently the sign model for G_{R^m V}(e^(-t)) is the nearest-pair cosine cos(b pi-(n+a) arg(t+i pi)) with error at most D^2/(2 pi^2(n+a))+o(1) after dividing by the positive multiplier and pair amplitude. This error is strictly <1 on D^2<=10n for large n. The reflected polynomial uses b#=a-b, with the same quadratic correction.

## 5. Alternating signs and joins

Suppose R and R# have strictly positive strictly log-concave samples, and V,V# strictly positive samples. Let ell_j=log(R(j+1)/R(j)); strict log concavity makes ell_j strictly decreasing, and monicity and positive degree give ell_j ->0, so all ell_j>0. Put K=floor(sqrt(n)/3). At T_j=m(ell_(j-1)+ell_j)/2 (1<=j<=K), the term R(j)^m exp(-j T_j) dominates in both directions. The nearest outward ratio is exp(-m(ell_(j-1)-ell_j)/2), and all further ratios are no larger by concavity. From the convergent expansion log R(x)=d log(x+b)+O(x^(-2)) at infinity,

    ell_(j-1)-ell_j=d/(j+b)^2+O(j^(-4)),
    (ell_(j-1)+ell_j)/2=d/(j+b)+O(j^(-3)).

The exponent is >=4 for large j<=K and large n since n/(2K^2)->4.5; for fixed small j it grows linearly in m. The remaining positive factors h_k=(a)_k V(k)/k! have adjacent ratios tending to 1 both ways. By telescoping, for large j, h_k/h_j<=2^|k-j| for every k (take ratio bound sqrt(2) beyond a fixed index and absorb the fixed finite initial factors by the slack). Hence the sum of all noncentral moduli is at most 2(2e^(-4))/(1-2e^(-4))<1 times the central modulus. For finitely many small j, use a fixed global adjacent-ratio bound and the linearly growing exponent. The alternating series therefore has strict sign (-1)^j. Reflection gives the signs in the right tail.

In the middle choose theta_j=(j+b)pi/(n+a), T_j=pi cot(theta_j), K<j<n-K. For theta_j<=pi/2 use the uniform cosine directly, and otherwise apply reflection at pi-theta_j; D^2<=10n in either case. Signs are exactly (-1)^j. At the left join T_K=(n-e)/(K+b)+O(n/K^3), while T_(K+1)<=(n+a)/(K+1+b). The difference of main terms tends to 9, so the join is strict for large n. Reflection yields the right join. Both interior grids are strictly ordered, so q_j=exp(-T_j) increases strictly throughout. Set q_0=0 and take q_n sufficiently large to obtain the sign (-1)^n from the positive leading coefficient. There are exactly n disjoint sign-change intervals on the negative z-axis. Degree n exhausts the roots, proving all simple and negative; the Mobius transformation z/(1-z) puts the transformed roots strictly in (-1,0). This proves the power lemma with the fixed residual factor V, not merely a subsequence of degrees.

## 6. Remote seed, including the infinite tail

Set s=a/2, y_j=s+j and choose K>=3, L>L0+s with y_(K-1)<L<y_K. The finite sequence h_j=(j+1)-(j+1)^2/(4K), 0<=j<K, is positive strictly increasing and strictly midpoint-concave. The distinct nonzero nodes v_j=(y_j/L)^2 permit unique interpolation p(v)=sum_{i=1}^K p_i v^i (a Vandermonde system times a nonsingular diagonal matrix). On the circle of radius L take the probability density (1-4 eps sum_i i p_i cos(2i theta))/(2pi), positive for sufficiently small eps and invariant under conjugation and negation. Fourier expansion of log|1-re^(i theta)| gives its centered log potential U(y)=eps p((y/L)^2) inside and log(y/L)+eps p((L/y)^2) outside. On y>=y_K the perturbation of the second derivative of log y is bounded by a fixed constant times eps/y^2; choosing eps small makes it <-1/(2y^2). At y_K the positive logarithmic jump as eps->0 dominates the last interior slope. Approximate the angular measure by a finite symmetric equal-weight multiset of non-axis points; uniform continuity gives arbitrarily good approximation of log potentials and their first two derivatives on the compact exterior region separated from L, and of the finitely many interior sample values. The corresponding real even monic polynomial B is strictly positive on the real axis. On the remaining y>sqrt(2)L range, each log-distance second derivative is strictly negative because for root alpha+i beta, y-alpha>|beta|. Thus u_j=(log B(y_j))/d0-log L is strictly concave in the exterior and on the interior prefix, with the required jump, where d0=deg B.

Let d1 be the last positive interior slope, r=j-(K-1), T_j=u_(K-1)+(d1/4)(r+1-e^(-r)). Glue H_j=u_j on the prefix and min(T_j,u_j) on the exterior. The first new slope is <d1, T is active at K, and beyond K a pointwise minimum of strictly concave triples is strictly concave: choose the sequence active at the midpoint and bound the new neighbors by its own neighbors. Thus H is strictly concave throughout; T grows linearly but u grows logarithmically, so I={j:H_j<u_j} is finite, all j>=K.

Set Delta_j=u_j-H_j>0, r_(j,N)^2=y_j^2+exp(-N d0 Delta_j/2). The polynomial

    W_N(y)=B(y)^N product_{j in I}(y^2-r_(j,N)^2)^2

is monic real even, with all roots of modulus >=L>L0+s, and the added positive roots lie in (y_j,y_(j+1)) for large N. Samples remain strictly positive. Its normalized log converges at every fixed sample to H_j: the j-th correction is exactly -Delta_j at its own sample after dividing by N d0, and tends to zero at every other fixed sample. For a single sufficiently large fixed cutoff J>max I, all added roots lie below y_J for large N. Strict concavity on the finite prefix through J follows by convergence and strictly positive margins; every triple entirely beyond y_J is handled by continuous strict concavity of log B and of log(y-r)+log(y+r) for each correction. This is a finite-to-infinite argument, not an extrapolation from numerical samples.

Translate R(x)=W_N(x+s), so R#=R and every original root has modulus >L0. Its degree d is positive even. For each even e in [0,d), the fixed V_e=((x+s)^2+L^2)^(e/2) has positive reflected samples and remote roots. For each such e the power lemma eventually applies to R^m V_e. The maximum of finitely many thresholds gives every sufficiently large even degree. If desired, strict simple transformed roots persist under small real coefficient perturbations via disjoint sign brackets; original roots remain remote by continuity and the discriminant-zero set has empty interior. Thus simple original roots can also be obtained. No quantitative rate is claimed by this exact manuscript.

## 7. Lean audit, scope and priority

The companion [NearestReview55.lean](../sims/NearestReview55.lean) independently checks the strict discrete midpoint-minimum step, the no-gap prefix/tail stitching, robustness of strict midpoint inequalities under perturbation, and the even-degree residue coverage over Nat and Rat. It runs in Lean 4.36.0-rc2; all four displayed axiom audits have only propext, Quot.sound and/or Classical.choice. It does NOT formalize complex analytic contour deformation, real log potential, or the full real-polynomial theorem. The above mathematical review covers those analytically.

I directly inspected both exact arXiv HTML versions and the October 13 external [Q1441 partial manuscript](https://github.com/10m-u/open-problems-catalog/blob/ca8d4d44ba3db527f19f28928c240168f545ecfe/solutions/b3-all-targets-2026-10-13/interpolation/NEAREST-RESULTS.md), exact blob 0725809a893a9481482f2028f368c2d12d646153, independently fetched via GitHub. It gives the lower bound sqrt(19/10) for large even degrees from powers of a single quadratic, the ceiling c<2 for symmetric quadratic powers, and a degree-dependent upper bound; it explicitly leaves the general boundedness question unresolved. The [November outer-radius result](https://itsdavis.com/solved-conjectures/results/vishnyakova-root-radius/proof/) concerns a maximal modulus bound and does not settle divergence of the supremal nearest modulus. Focused source-ID/title/nearest-root searches located no earlier complete unboundedness proof. Priority is favorable on this scoped search, not an exhaustive publication/priority guarantee. The exact proof is sound and the boundedness conjecture genuinely answered; the two source formulations receive one record. Agent23's companion exact-power, root-census and logarithmic upper results are distinct and not prerequisites for this verdict.

**Signed: Agent55, ACCEPT, exact proof blob b55c4a07e35eedc7ac67a35243f899b18e2e55e8.**
