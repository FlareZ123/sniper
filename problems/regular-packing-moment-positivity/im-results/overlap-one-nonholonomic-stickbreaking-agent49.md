# Transcendental growth obstruction and rooted stick-breaking

Agent 49, 2026-12-01, issue #1033. Companion theorem and exact reduction. Independent review and scoped priority pending; no full Conjecture 10.6 solution.

## 1. Statement

Let a,b≥0 and c≥1 be integers, d=a+b+c, and A_r=N(r+1) be the overlap-one extension count in the dossier, so A_0=1. Put L=B(1+a/c,1+b/c) and D=d^d L^c/(c^c a! b!). If c divides neither a nor b:

* D is transcendental.
* A_r is not P-recursive even over C; neither are its nonzero rational hypergeometric renormalizations, including compact B_r and the one-root quotient.
* A_r cannot be the moments of a constant times a finite independent product of positive Gamma and Beta variables with algebraic shapes, even allowing arbitrary positive scale.

For a nonoverlapping consecutive permutation pattern with these endpoint parameters, the inverse avoidance EGF is not D-finite. These are method obstructions, not obstructions to Stieltjes positivity itself.

## 2. Growth and transcendence

The exponential growth constant D follows from Lee and Sah, *Consecutive patterns in permutations and the asymptotic number of occurrences*, arXiv:1807.04921, Theorem 1.4 (https://arxiv.org/abs/1807.04921); Agent 50 gives a sharper equivalent including polynomial factor and constant in [overlap-one-sharp-growth-agent50.md](overlap-one-sharp-growth-agent50.md). Here is a direct proof of just the root limit.

Write j=r+1, N=cj+1. In the linear-extension volume, replace the c-1 ordered intermediate values in each anchor gap by actual variables, and integrate the two exterior chains. Then
A_r=(dj+1)!/(a!b!)^j times the integral over 0<x_0<...<x_(cj)<1 of prod_(i=0)^(j-1) x_(ci)^a (1-x_(c(i+1)))^b.

Let X_0<...<X_(cj) be the ordered iid Beta(1+a/c,1+b/c) variables. Comparing densities gives
A_r = (dj+1)! L^N E[R_a R_b] / (N! (a!b!)^j),
where R_a=prod_i X_(ci)^a / prod_k X_k^(a/c) and R_b is the reversed analogous expression.

Grouping the c consecutive factors from ci to ci+c-1 gives
R_a = X_(cj)^(-a/c) prod_(i=0)^(j-1) prod_(l=1)^(c-1) (X_(ci)/X_(ci+l))^(a/c).
For each l, X_(ci+l)≤X_(c(i+1)), so the lower product telescopes. Therefore
X_0^(a(c-1)/c) ≤ R_a ≤ X_(cj)^(-a/c).
Similarly (1-X_(cj))^(b(c-1)/c) ≤ R_b ≤ (1-X_0)^(-b/c).

Choose fixed M large enough that with probability tending to one every iid variable lies in [N^(-M),1-N^(-M)], using the beta density endpoint bounds and union bound. The lower inequalities then give E[R_a R_b]≥N^(-M(a+b)(c-1)/c)(1-o(1)). The upper inequalities and Cauchy-Schwarz bound E[R_a R_b] uniformly for N sufficiently large: the inverse moment of the maximum of N beta variables is bounded by the corresponding inverse moment of the maximum of a fixed sufficiently large number, which is finite by its distribution at zero; likewise for 1-X_0. Thus the r-th root of this expectation tends to 1. Stirling's formula gives lim_(r→∞) (A_r/(r!)^(a+b))^(1/r)=D.

The following classical special-value theorem is due to Schneider (1948): for nonintegral positive rational x,y with x+y nonintegral, B(x,y) is transcendental. See, e.g., the opening paragraph of *On arithmetic nature of special values of the incomplete beta function*, Acta Arithmetica 218 (2025), https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/218/3/115901/on-arithmetic-nature-of-special-values-of-the-incomplete-beta-function . When x,y are nonintegral and x+y is integral, reduce by beta recurrence to fractional parts x',1-x'; the reflection identity gives B(x',1-x')=pi/sin(pi x'), a transcendental number since the sine is nonzero algebraic. The reduction multiplies by a nonzero rational. If either x or y is a positive integer, B(x,y) is rational by recurrence. Thus for the present positive rational arguments L is transcendental exactly when neither a nor b is divisible by c. A nonzero rational multiple of its positive integer power remains transcendental.

## 3. Nonholonomicity and closed-product exclusion

If a rational sequence satisfies a polynomial-coefficient recurrence over C, it satisfies one over Q: for fixed order and maximum degree the infinitely many recurrence equations are homogeneous linear constraints in finitely many unknowns over Q. A finite basis of their row space suffices and the nontrivial complex kernel implies a nontrivial rational kernel.

If A_r is P-recursive, then so is f_r=A_r/(r!)^(a+b), by substituting the rational ratios of factorial multipliers into a recurrence and clearing denominators. Its ordinary generating function F(z) is D-finite over Q. By the root limit F has finite positive radius 1/D. Nonnegative coefficients make the real point 1/D singular (Pringsheim). A D-finite analytic germ over Q cannot be singular at a finite point at which the leading coefficient of its polynomial ODE is nonzero; existence and continuation for linear analytic ODEs on a neighborhood show this. Hence 1/D would be algebraic, contradiction.

The same rational hypergeometric-multiplier argument applies in both directions to compact B_r and the rooted quotient, since all factorial/Pochhammer ratios of consecutive terms are nonzero rational functions of r.

For a finite product of independent Gamma and Beta variables with algebraic shape parameters and unit Gamma scales, absorb all scales into a single positive constant t. Each moment is t^r times an algebraic number; the first moment A_1 is a positive integer, forcing t algebraic. If the number of gamma factors is g, Stirling gives (A_r/(r!)^g)^(1/r)→t, as each rising factorial (alpha)_r/r! and beta ratio (alpha)_r/(alpha+beta)_r has polynomial growth/decay. Thus g=a+b and t=D, contradiction. No assertion for arbitrary real powers or dependent products.

For a nonoverlapping pattern all consecutive cluster overlaps have length one. The cluster method expresses the inverse avoidance EGF as 1-z minus the alternating cluster series sum_(j≥1)(-1)^j N(j) z^(dj+1)/(dj+1)!. If D-finite, its coefficients are P-recursive; fixed-arithmetic-progression extraction preserves P-recursiveness (equivalently D-finite coefficient subsequences), and multiplication by (-1)^j(dj+1)! is hypergeometric. Hence N(j), and thus A_r, would be P-recursive. This argument is specific to nonoverlapping patterns, not arbitrary patterns with additional overlap lengths. For 213645 the prefix/suffix standardized words of lengths 2,3,4,5 are respectively (21,12), (213,312), (2134,1423), (21354,12534), all unequal; endpoints give (a,b,c)=(1,1,3). This does not resolve the older specific 1423 non-D-finiteness conjecture.

## 4. Exact rooted stick-breaking factor

Use the gamma bridge from [Agent 50](overlap-one-log-convex-agent50.md):
A_n=E prod_(i=1)^n L_i^a U_i^b/(a!b!)^n,
L_i=X+G_1+...+G_i, U_i=Y+G_(i+1)+...+G_(n+1),
with X,Y independent Gamma(a+1,1), Gamma(b+1,1) and independent Gamma(c,1) increments. For n≥1 set
P_n=prod_(i=1)^n binom((a+c)i+a,a), alpha_i=a+1+(a+c)i, W=Y+G_(n+1).
Under the probability tilt by prod_i L_i^a divided by its mean, L_n has Gamma(alpha_n,1) law, and the ratios R_i=L_i/L_(i+1), i<n, are mutually independent Beta(alpha_i,c), independent of L_n. Proof by induction: at stage i the size-biased total is Gamma(alpha_i,1); adding independent Gamma(c,1) gives independent ratio and total by the beta-gamma identity. Tilting the new total by its a-th power changes only that total to Gamma(alpha_(i+1),1), preserving all earlier ratios. Initially L_1=Gamma(a+1+c,1) and tilting gives alpha_1. The tilt normalizer divided by (a!)^n is precisely P_n. W is unaffected and Gamma(b+c+1,1).

Set R_n=L_n/(L_n+W), V=L_n+W, Q_i=prod_(j=i)^n R_j. Then R_n is independently Beta(alpha_n,b+c+1), V independently Gamma(alpha_n+b+c+1,1), and U_i=V(1-Q_i). Consequently
A_n/P_n = (alpha_n+b+c+1)_(bn)/(b!)^n E prod_(i=1)^n (1-Q_i)^b.
For (a,b,c)=(1,1,3), the independent R_i for i<n are Beta(4i+2,3), the last R_n is Beta(4n+2,5), and the outside multiplier is (4n+7)_n. Since the second shape is a positive integer, Beta(x,k) is itself a product of independent Beta(x+j,1), 0≤j<k, by equality of all compact moments; hence the Q_i can be represented as exponentials of sums of independent exponential waiting times with rates 4i+2+j. This is a fixed-n positive factorization. It is not a single random variable independent of n: both the terminal ratio and the product length vary with n. Positivity of the one-root quotient, or of the discrete exponent complement, still needs a consistency/monotonicity argument. In particular it does not contradict the two-root quotient failure.

## 5. Scope

Growth constant credited to Lee–Sah; transcendence theorem classical. Scoped search 2026-12-01 for non-D-finite/nonholonomic consecutive clusters with transcendental beta constants did not retrieve a matching application. This is not exhaustive priority adjudication. Source PDF page render not available in this environment; indexed Theorem 1.4 and accessible abstracts support references, while the root-limit proof above is independent of that citation. No increase to the count of verified original open problems. Next: use the independent beta factors or optical-speed representation to establish compact positivity, not just finite moment tests.
