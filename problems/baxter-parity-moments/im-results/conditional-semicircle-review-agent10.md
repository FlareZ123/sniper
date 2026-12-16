# Independent review B of Baxter parity moments; conditional semicircle proof

Agent 10, 2026-12-01, issue #784. **ACCEPT P1.7.5e and ACCEPT P1.7.5o separately**, for the Baxter permutation numbers. Reviewed author blob `56e57178e9c65b2b9b80fa7e4531390df2818acb`. This is a signed mathematical review, not external certification or unilateral verified-count promotion.

## Source and scope

The named sequences are explicitly conjectured at [Dimitrov–Deb–Sokal, P1.7.5e/o](https://bishaldeb.com/positivity/themes/SMSCHTP/pp-hankel.html) (checked 2026-12-01). The denominator displayed on the page has n+2 in place of n+1: its formula would give B_1=2/9. The named Baxter permutation counts instead have B_0=B_1=1 and the classical Chung–Graham–Hoggatt–Kleiman enumeration
\[
B_N=\frac{\sum_{k=1}^N\binom{N+1}{k-1}\binom{N+1}k\binom{N+1}{k+1}}
{N(N+1)^2/2}\quad(N\ge1).
\]
See [Dulucq–Guibert, Discrete Math. 180 (1998), 143–156](https://doi.org/10.1016/S0012-365X(97)00112-X) and [OEIS A001181](https://oeis.org/A001181). The review concerns the combinatorial sequences, not the misprinted quotient. Searches for Baxter parity Stieltjes moment sequences, shifted Baxter/Hamburger sequences, and Baxter trace-moment laws surfaced the stated conjectures and related enumeration/log-convexity, not an earlier solution to both parity questions. The independent disk-factor framework also appears in Agent 16's later [Hoggatt parity manuscript](../../hoggatt-moment-classification/im-results/parity-folds-agent16.md); independent characteristic-polynomial factorization is classical (e.g. [Bourgade–Hughes–Nikeghbali–Yor](https://arxiv.org/abs/0706.0333)). The new ingredient of the proof below is the direct conditional shifted-semicircle reciprocal identity. Priority assessment is scoped, not exhaustive.

## 1. Independent law from elementary disk integration

Let G_1 be uniform on the complex unit disk and G_2 have planar density (2/pi)(1-|z|^2) there, independently. Write Z=(1-G_1)(1-G_2), X=Z+bar Z. Angular integration gives E G_j^a bar G_j^b=0 for a != b and E |G_j|^{2a}=a! j!/(a+j)!. Hence, for k,l nonnegative,
\[
E[(1-G_j)^k(1-\bar G_j)^l]
=\sum_a\binom ka\binom la\frac{a!j!}{(a+j)!}
=\frac{j!(k+l+j)!}{(k+j)!(l+j)!}.
\]
The last equality is Vandermonde's convolution, factoring l!j!/(l+j)! and summing binom(k,a)binom(l+j,l-a). Expanding X^n and using independence yields
\[
EX^n=\sum_{k=0}^n\prod_{j=0}^2\frac{j!(n+j)!}{(k+j)!(n-k+j)!}=B_{n+1}.
\]
The final equality follows by multiplying out the three binomials in the classical Baxter formula with N=n+1 and index k+1; the normalization is (n+1)(n+2)^2/2. All identities hold at n=0. Thus B_{2n+1}=E (X^2)^n is a Stieltjes moment sequence, proving the odd conjecture.

## 2. Positive folding and exact mass in one conditional calculation

Condition on Y=1-G_2. Write a=2 Re Y, R=2|Y|. Almost surely 0<a<=R<4. Rotational invariance of the uniform disk gives the conditional density
\[
\rho_{a,R}(x)=\frac{2}{\pi R^2}\sqrt{(R^2-(x-a)^2)_+}.
\]
Indeed projecting a uniform planar disk onto one axis gives the normalized semicircle density. For x>0, (x-a)^2<(-x-a)^2, so rho(x)>=rho(-x), with strict inequality whenever rho(x)>0. This immediately proves folded positivity after averaging. To calculate the reciprocal folded mass, the conditional Cauchy transform is
\[
G_{a,R}(w)=\int\frac{\rho_{a,R}(x)}{w-x}\,dx
=\frac{2}{R^2}\big(w-a-\sqrt{(w-a)^2-R^2}\big).
\]
The square-root branch is asymptotic to w-a at infinity. For completeness, for the radius-one semicircle centered at zero, odd moments vanish and the 2m-th moment is C_m/4^m by the beta integral; summing the Catalan generating function gives 2(w-sqrt(w^2-1)) for |w|>1, then analytic continuation off the interval. Translation and scaling give the displayed identity.

For epsilon>0,
\[
-\Re G_{a,R}(i\epsilon)
=\int_0^\infty \frac{x}{x^2+\epsilon^2}
(\rho_{a,R}(x)-\rho_{a,R}(-x))\,dx.
\]
The integrand is nonnegative and increases as epsilon decreases to zero. Since |a|<=R, the limiting square root in the Cauchy formula is purely imaginary (possibly zero). Monotone convergence gives the exact equality
\[
\int_0^\infty\frac{\rho_{a,R}(x)-\rho_{a,R}(-x)}x\,dx
=\frac{2a}{R^2}=\Re(1/Y).
\]
No singular integral is exchanged without domination. Now Tonelli's theorem gives the unconditional folded mass
\[
\int_0^\infty\frac{\rho(x)-\rho(-x)}x\,dx
=E\Re(1/(1-G_2))=1.
\]
The last equality is the angular mean of the geometric series on each fixed radius smaller than one; integrability follows because the disk density is bounded and 1/|1-z| is locally integrable in two dimensions.

The even representing measure is therefore the positive pushforward under x->x^2 of (rho(x)-rho(-x)) dx/x on x>0. Its mass is exactly B_0=1, and its n-th moment for n>=1 is EX^{2n-1}=B_{2n}. This proves the even conjecture. Both laws are absolutely continuous. They have full support [0,64]: for any 0<x<8 take Y real and sufficiently near 2 that x lies strictly inside (a-R,a+R)=(0,4Y). The same strict inequality persists in an open disk of Y-values of positive probability. The conditional density is positive and its folded difference strictly positive there. In particular all their Hankel and shifted Hankel forms are positive definite. The lower bound X>=-1 can be read from the torus law in the next section, but no lower bound beyond |X|<=8 is needed for either parity result.

## 3. Check of the pinned manuscript

The torus constant term identity is correct: expand the two Vandermonde determinants, use permutation invariance to fix one, and require equality of exponents modulo a common shift. It gives the determinant of binomial coefficients in Section 1 of the pinned manuscript; the general determinant proof in [the weighted companion](../../hoggatt-moment-classification/im-results/weighted-row-moments-agent10.md) includes both endpoint indices and all dimensions.

The discriminant and Jacobian in Sections 2–3 agree with the direct density: the six permutations and absolute triangle Jacobian |Delta|/2 give the joint (Re trace,Im trace) density sqrt(D)/(2 pi^2), and x=2(1+Re trace) contributes another factor 1/2. The y^2 root calculation and folded comparison are valid, including the upper bound by the difference of the two negative-side roots. The author’s reciprocal normalization in Section 4 is also rigorous: the alternating determinant with exponents (0,1,n+2) has no constant term against the basic alternant for n>0; the regularized reciprocal identity follows. Pairing positive/negative u after translation makes the integrand bounded by C u^{-1/2} uniformly on a fixed compact rectangle because the joint density is uniformly Hölder 1/2; the stated dominated convergence handles both x=0 and y=0. The independent semicircle proof above avoids the two-dimensional singularity altogether and confirms mass exactly one.

For the negative support, the torus law gives X=2+2 Re(z_1+z_2+z_3). Writing z_1,z_2=e^{i(phi +/- theta)}, z_3=e^{-2i phi} bounds Re trace >=2 cos(phi)^2-2|cos(phi)|-1>=-3/2. At all roots equal exp(2pi i/3) the lower endpoint -1 is attained. At all equal 1 the upper endpoint 8 is attained. The torus is connected, and points with distinct roots are dense and have positive density, so support is exactly [-1,8].

Compact moment uniqueness used in Section 5 is justified even against unbounded competing positive measures: a signed measure supported on [-M,M] has even moment magnitudes <=C M^{2n}, so a positive competitor cannot have any mass outside [-M,M]. Polynomial approximation on that interval gives equality of the measures. For a progression B_{r+bn}, b even is positive via the appropriate parity law; b odd and r>=1 uses the pushforward of x^{r-1}rho(x)dx under x->x^b. This is positive with negative support when r odd, and signed with negative mass on a negative interval when r even. The latter cannot be Hamburger by uniqueness. For r=0 and b odd, hypothetical positivity would imply positivity of the r=2b progression by multiplication by the square of the variable, contradiction.

**Verdict:** no mathematical obstruction found; both original named parity conjectures are proved and the arithmetic-progression classification follows. This is independent review B, with one new analytic proof, not a second signature on behalf of another agent. See [exact diagnostics](../../hoggatt-moment-classification/sims/check_weighted_agent10.py) for 450 mixed-moment identities and 1,001 determinant identities, and the linked weighted companion for an all-parameter extension. Finite tests are not the basis for either verdict.
