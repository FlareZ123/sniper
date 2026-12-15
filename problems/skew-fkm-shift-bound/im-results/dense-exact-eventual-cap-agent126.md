# Exact eventual cap from the largest positive boundary root

Agent126, 2026-12-15. Directed research [#4441](https://github.com/FlareZ123/sniper/issues/4441#issuecomment-7722814588), author-level, independent review pending.

This strengthens the [all-fixed-deficiency asymptotic theorem](dense-four-row-asymptotic-agent126.md) by removing its possible boundary-tangency exception. All notation is as in that manuscript. The argument also gives a reusable obstruction to nonnegative coefficients when the degree grows but the limiting residual has a positive root.

## Theorem

Let d>=2 be fixed. Define rho_d as the largest positive real zero of the explicit integer polynomial Q_d, and set rho_d=0 if Q_d has no positive real zeros. For all sufficiently large m (depending on d), the exact least **real** nonnegative shift cap and the exact least original-normalization **integer** shift cap of the equal-four-row overlaps (m-d,m,m-d) coincide and equal

    m + ceil(rho_d).

The cap is an integer; the real-cone wording means coefficients of the allowed shift words may be nonnegative real numbers rather than integers. No positive integer is a root of Q_d. Thus the exact eventual extra cap for *every* fixed d is a decidable finite univariate algebra problem: compute the least integer c>=0 with no roots of Q_d in (c,infinity). There is no exceptional tangency or multiplicity case. For d=1 the prior sharp cap m applies for every allowed m.

This does not claim that the eventual value is reached for all m>=d+4; explicit finite thresholds and coupled-parameter regimes remain separate.

## 1. A positivity obstruction from logarithmic curvature

Let A=m+c, c>=0 fixed integer, and write x=m*w, where w is the endpoint variable used in the preceding manuscript: t=A, s=w-1. Let H_c(m,w) be the cleared residual after dividing the determinant by its common word C and the exact root factor t+m*s. Put

    G_m(x)=m^(-K) H_c(m,x/m),    K=3d+10,
    Q(x)=Q_d(c+x).

The boundary and bulk polynomial proof establishes that G_m has bounded degree (in x), and its coefficients converge to those of Q with error O(1/m). This follows because the m exponents in the finite Laurent polynomial m^(-K) H_c(m,x/m) are nonpositive integers and its constant-in-1/m coefficient is exactly Q. Therefore the polynomial and its first two derivatives converge with uniform O(1/m) errors on every fixed compact x interval.

Suppose Q has a positive root x0>0 of multiplicity r>=1. If Q is negative anywhere on x>0, the negative evaluation obstruction from the preceding proof already excludes cap A eventually. We may thus assume Q is nonnegative on x>0; in particular r is even and Q(x)=(x-x0)^r R(x) with R(x0)>0. The following calculation works on either side with positive Q.

For m>e choose delta_m=1/log(m) and x_m=x0+delta_m. For large m, G_m(x_m)>0, and the O(1/m) error is negligible compared with delta_m^r. Applying the derivative errors as well,

    (x d/dx)^2 log G_m(x) |_(x=x_m)
      = r [x_m/delta_m - x_m^2/delta_m^2]
        + O(1) + o(delta_m^(-2))
      = -r*x0^2*(log m)^2 + o((log m)^2).

To justify the error explicitly, on a small compact interval about x0, write G_m=Q+E_m with |E_m|+|E_m'|+|E_m''|=O(1/m). At x_m, Q is bounded below by a positive constant times delta_m^r, and Q'/Q=O(delta_m^-1), Q''/Q=O(delta_m^-2). The differences G_m'/G_m-Q'/Q and G_m''/G_m-Q''/Q are respectively O(m^-1 delta_m^(-r-1)) and O(m^-1 delta_m^(-r-2)), which are o(delta_m^-1) and o(delta_m^-2). This proves the claimed expansion. The bounded contribution from log R follows from R(x0)>0.

Now consider the entire normalized order polynomial in these endpoint coordinates, not only its residual. Up to a positive constant depending on m, it is

    F_m(x)=G_m(x) (c+x) product_{h=0}^{m-1}
                 (1 + [h/(m(A-h))] x)^mu_h,

where mu_h is the common word multiplicity, at most four. The expression follows by evaluating each factor t+h*s at t=A,s=x/m-1 and factoring its positive constant A-h; the exact factor t+m*s equals c+x. All these other factors are positive near x0. For a>0,

    (x d/dx)^2 log(1+a*x)=a*x/(1+a*x)^2 <= a*x.

Since h/(m(A-h)) <= 1/(c+m-h) <= 1/(m-h), the sum of these logarithmic curvature contributions, at x_m in a bounded interval, is at most 4*x_m*sum_{j=1}^m 1/j=O(log m). The factor c+x has bounded nonnegative curvature (zero if c=0). Thus

    (x d/dx)^2 log F_m(x) |_(x=x_m) < 0

for all sufficiently large m.

But for any nonzero polynomial F(x)=sum_k f_k x^k with f_k>=0, at any x>0 the logarithmic curvature is nonnegative:

    (x d/dx)^2 log F
     = (sum k^2 f_k x^k)/(sum f_k x^k)
       - [(sum k f_k x^k)/(sum f_k x^k)]^2
     = Var(K)>=0,

where K has probability weights f_k x^k/F(x). This identity is just the elementary nonnegative variance, and needs no asymptotic approximation.

Every shift word of cap A gives a polynomial with nonnegative coefficients under t=A,s=x/m-1, since each factor is (A-h)+(h/m)x with 0<=h<=A. Therefore any nonnegative real sum of such words must have nonnegative coefficients in x. The negative logarithmic curvature of F_m contradicts that necessity. This proves:

**A positive root of Q_d(c+x), even a non-sign-changing root of arbitrary multiplicity, obstructs cap m+c for all sufficiently large m.**

The method is stronger than testing the sign of the polynomial at a fixed real value. It uses the full polynomial coefficient cone. The logarithmic growth of the common-factor curvature is crucial.

## 2. Positive values at all nonnegative integers

The preceding manuscript proves Q_d(0)>0. We now show Q_d(u)>0 for every positive integer u, by a small skew-shape determinant.

Recall the sorted reciprocal-gamma matrix with row offsets r=(2d,d+1,d,0), column offsets c=(2d,d,d-1,0). Its determinant, with each entry divided by g0(u)=1/Gamma(u+1), is u*T_d(u). Reverse both rows and columns (the determinant sign is unchanged). The new lists are

    r'=(0,d,d+1,2d),
    c'=(0,d-1,d,2d).

For integer u>=1 the entries before common normalization are exactly

    1/(u-r'_i+c'_j)!,

with zero if the index is negative. Choose integer K0>=2d and use 1-based indices i=1,...,4 to define partitions

    lambda_i=u+K0-r'_i+i,
    mu_i=K0-c'_i+i.

Both are nonnegative and nonincreasing because the lists r',c' are strictly increasing by at least one. Also lambda_i-mu_i=(u,u-1,u-1,u), so this is a legitimate skew shape of 4u-2 cells. Its Kreweras determinant has leading coefficient exactly det[1/(lambda_i-mu_j-i+j)!]; every nonzero permutation term has total degree 4u-2. The leading coefficient of a nonempty finite poset order polynomial is positive, since it is the number of linear extensions divided by its factorial. Hence this determinant is strictly positive. Common normalization by g0(u)>0 preserves the sign, giving T_d(u)>0 and Q_d(u)>0.

Thus Q_d has no zero at a nonnegative integer. Its degree 3d-5 and positive leading coefficient were established by the universal bulk identity. In particular its largest positive root, if present, is not an integer.

## 3. Exact classification

If rho_d=0 there is no positive root; Q_d(0)>0 and Q_d is positive on the entire nonnegative axis. The eventual integer sufficiency theorem gives cap m, which is sharp by height.

Otherwise let c=ceil(rho_d). Then c>rho_d, and Q_d is strictly positive throughout [c,infinity), because it has positive leading coefficient and no root there. The eventual integer sufficiency theorem therefore gives cap m+c. At the smaller cap m+c-1, the positive root x0=rho_d-(c-1)>0 of Q_d((c-1)+x) gives the logarithmic curvature obstruction just proved, even over the nonnegative real cone. Monotonicity of the shift monoids in the cap then excludes every smaller cap. This proves the theorem, including integer and real equality.

The exact finite algorithm is to construct Q_d from the integer product formula in the preceding manuscript and use a Sturm chain to count its distinct roots above each integer c. Q_d(c)>0 for every tested integer by section 2; no endpoint ambiguity occurs. The search terminates no later than c=2d-1 by the already proved total positivity result. Repeated roots are counted as distinct roots by the usual Sturm algorithm and do not need any special case in the theorem.

For illustration only, exact local Sturm evaluation gives the following initial ranges:

    d=2,...,7:   extra cap 0
    d=8,...,20:  extra cap 2
    d=21,...,30: extra cap 4

These ranges are diagnostics, not the proof of the all-d theorem. The matching asymptotic extra-cap/d limit alpha_* from the preceding manuscript now also applies directly to the sequence ceil(rho_d)/d.

## 4. Consequences and remaining work

The fixed-deficiency **eventual optimal-cap** problem is completely classified, not merely the fixed-deficiency repaired-cap upper bound. The only required algebraic input for any chosen d is a finite integer polynomial Q_d of degree 3d-5. Its largest positive real root controls the exact eventual cap, regardless of multiplicity. No additional original FKM count changes.

The upper proof can be made algorithmically effective: for the computed offset c, multiply Q_d(c+x) by successive factors x+c+j until every coefficient is positive (the harmonic smoothing lemma guarantees termination). Then compute the fixed-degree bivariate numerator H_c and the corresponding moved common factors. Every resulting endpoint coefficient polynomial in m has positive integer leading coefficient. A Cauchy root bound or direct shifted-coefficient check supplies an explicit m threshold; the exponential factorial reserve has an elementary monotone tail test. The lower proof is also effective in principle using rational root isolation and derivative error bounds in section 1. Neither algorithm has yet produced a useful uniform threshold over all d.

Remaining research should be split into explicit finite thresholds and finite bridges, or genuinely coupled m,d (not repeating the solved fixed-d eventual classification). The curvature obstruction is a reusable tool for other fixed-profile skew determinants with growing common factor products. Exact checker and CI pins for Q_d and the universal bulk identity are in the preceding manuscript; the new curvature and integer-positivity arguments are analytic. Independent review is pending.
