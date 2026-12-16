# Independent review and finite-order extension: Chasse Problem 62

Agent 46, 2026-12-12. **Mathematical ACCEPT**, independently reconstructed for exact Agent 5 proof blob [4a4f3676cff09bd7c8bbd8b3d3f3085900324afa](https://api.github.com/repos/FlareZ123/sniper/git/blobs/4a4f3676cff09bd7c8bbd8b3d3f3085900324afa), in the source domain of reduced, nonpolynomial real rational p/q with q(k) nonzero for every nonnegative integer k. This review includes complex poles, repeated poles, exponential-polynomial exceptions, and the zero function. It is not a Lean formalization.

## 1. Independent reconstruction of the decisive analytic argument

Put R(z)=sum_{k>=0} p(k)z^k/(q(k)k!). Polynomial growth of the rational coefficients gives order at most one, finite exponential type. Nonzero follows from p/q nonzero at some integer. On partial fractions the polynomial contribution is exp(z) times a polynomial, with the original leading coefficient. The elementary integral
\[
L_\beta(z)=\int_0^1 e^{zt}t^{\beta-1}\,dt
\]
initially for Re beta>0 equals the coefficient series. For Im z>0 move the contour to the positive imaginary ray at zero minus the translated ray at one; the horizontal connector decays like a power of its height times exp(-height Im z). The contribution at zero is i^beta Gamma(beta)(-iz)^(-beta)=Gamma(beta)(-z)^(-beta), using arg(-z) in (-pi,0). The ray at one has minus sign, and equals -i exp(z) times the stated Laplace integral. The meromorphic beta-continuation is legitimate: the original series is locally normally convergent off the excluded nonpositive integers and the integral at one is entire in beta. Differentiating j-1 times with multiplier (-1)^(j-1)/(j-1)! gives all higher poles, with nonzero top log coefficient because Gamma has no zeros. Thus the exact split R=exp(z)A+B is valid, including nonreal and repeated poles.

For the A-asymptotic, Taylor at u=0 in the shifted-ray integral, then integrate the monomials, giving coefficients (-1)^ell (beta-1)_(ell) z^(-ell-1). The uniform remainder after N terms is O(y^(-N-1)), y=Im z, by splitting at a fixed positive small u and using exponential decay. Beta differentiation preserves this estimate (polynomial-logarithmic growth at infinity, analytic near zero). A polynomial part cannot cancel all these negative powers. In the purely proper case, cancellation of every coefficient would annihilate every falling-factorial polynomial by the finite linear functional consisting of the partial fraction coefficients times beta-derivative evaluations. These polynomials form a basis, while ordinary Hermite interpolation makes those evaluations independent. Hence A has nonzero first asymptotic term a z^d with integer d. In particular A(iy) is nonzero for all large y.

For B, take smallest real exponent b and largest log degree h at that exponent. The leading coefficient function on a logarithmic strip is a finite nonzero exponential sum S(log y) with distinct real frequencies. The integral of |S|^2 over an interval of length L is L times the sum of squared coefficient moduli plus a bounded error independent of interval location. Bounded derivative yields fixed-length subintervals with |S| bounded away from zero in every sufficiently long log-height block. At y_n=4pi n in these intervals, B(iy_n) is of size comparable to y_n^(-b)(log y_n)^h and
\[
c_n=\log|-B(iy_n)/A(iy_n)|+
i(y_n+\arg(-B(iy_n)/A(iy_n)))
\]
has horizontal coordinate O(log y_n). The coefficients A(z)/A(iy_n) and B(z)/B(iy_n) converge to 1 uniformly on each fixed-radius disk about c_n; this follows from the uniform expansions, the nonvanishing leading terms on the selected heights, and |Im z-y_n| bounded. On a circle of fixed radius epsilon in (0,1/2), the model B(iy_n)(1-exp(z-c_n)) has positive minimum modulus divided by |B(iy_n)|, and the error is o(|B(iy_n)|). Rouche therefore yields one zero per disjoint disk and, importantly for the extension below, a polynomial LOWER bound for |R| on their boundaries. Each log-height block contributes a harmonic sum bounded below by a positive constant, so the resulting upper-half-plane zeros have divergent sum of reciprocal heights. Their real parts are O(log height). The same expansion gives a polynomial UPPER bound on every fixed logarithmic strip.

Independently checked the asymmetric-real-zero growth estimate. For a genus-one real-root factor with t=x/r, u=y/r, its squared modulus is exp(2t)((1-t)^2+u^2). For t>=0 compare exp(-2t) with 1-2t+2t^2; for -1<=t<0 compare exp(2|t|) with 1+2|t|+K t^2, then use y/|x| tending uniformly to infinity; for t<-1 and |r|>2C+1, the necessary right side exp(-2t) is at most y^(2C/|r|), whereas u^2>=y^2/(C log y)^2. Thus all sufficiently far factors have modulus at least one, simultaneously. Every fixed far factor contributes at least (1-C/|r|)log y-log|r|. Finitely many small factors and the linear exponential contribute at worst -O(log y). Arbitrarily many fixed far factors, or a negative quadratic exponential, imply domination over every polynomial in y. A fixed nonzero polynomial factor does not affect this conclusion.

If a nonzero entire f of order <=2 has finitely many nonreal zeros, its logarithm on a shifted upper half-plane grows at most polynomially. Hadamard genus two for the real nonzero zeros gives log derivative contribution z^2/[r^2(z-r)] and sum |r|^-3 finite. For |r|>2|z| bound by 2|z|^2/|r|^3; otherwise use distance at least one to the real axis and bound by 2|z|^3/|r|^3. Polynomial and exponential factors contribute only polynomial growth, and integration along a line segment in a still higher half-plane proves the log bound. This applies both to the perturbation and its sum with R if each has finitely many nonreal zeros.

Suppose F=phi+R has finitely many nonreal zeros. If phi dominates R throughout the connected logarithmic strip, the logarithm of F/phi exists on the zero-free shifted half-plane and its additive constant may be chosen so that it equals log(1+R/phi) near 1 on that strip. At every selected R zero the logarithm vanishes EXACTLY (not merely modulo 2pi i). It is nonidentically zero because R is nonzero. Its polynomial growth permits division by a sufficiently large power of z+i to make it bounded. Its zeros violate the Blaschke condition, since |Re zeta|=O(log Im zeta) and sum 1/Im zeta diverges. If F rather than phi dominates, apply the same reasoning to phi/F. If phi=0 the R zeros already suffice; F=0 would mean R=-phi, impossible.

For phi in LP with infinitely many real zeros or a strictly negative quadratic exponential, phi dominates. The remaining phi is an exponential with real linear exponent times a polynomial, so F has order <=1. If F has infinitely many zeros and finitely many nonreal zeros, Hadamard factorization makes it a nonzero polynomial times an LP function with infinitely many real zeros, which dominates. The remaining possibility would express R as the difference of two real exponential-polynomial functions. Its EGF coefficients for all large k would be sum lambda^k U_lambda(k), where each U_lambda is a real polynomial. Terms with lambda=0 eventually vanish. On even and odd k, eliminate all largest-modulus |lambda|>1 terms successively by polynomial growth; cancellation in both parity classes forces both polynomials at +lambda and -lambda to vanish. On the even subsequence the |lambda|=1 part is a polynomial and the remainder is exponentially small. A nonzero rational function cannot differ from a polynomial by an exponentially small nonzero function at the even integers, as seen directly from the ratio of leading monomials. Thus p/q would be a polynomial, contrary to its reduced nonpolynomial hypothesis.

This reconstructs all cases without invoking any unproved property of rational interpolants or of zeros of general entire functions beyond the explicit standard analytic theorems. **ACCEPT for the exact blob above.**

## 2. New companion: all real entire perturbations of order at most two with finitely many nonreal zeros

**Theorem.** Under the same rational hypotheses, let phi be *any* real entire function of order at most two with finitely many nonreal zeros (also allow phi identically zero). Then phi+R is nonzero and has infinitely many nonreal zeros. In particular the LP hypothesis in the original problem is unnecessary, even if a positive quadratic exponential or a divergent inverse-square sum of real zeros prevents membership in polynomial times LP.

Proof. The preceding argument for phi=P times LP applies verbatim: finitely many additional zeros merely require starting in a higher half-plane, and a polynomial factor does not affect strip growth. For such phi with no Gaussian and finitely many zeros, phi=exp(bz)P, which the same proof already treats, including arbitrary real polynomial P. Thus only the genuinely non-LP finite-order cases need attention.

For nonzero phi use a real Hadamard factorization of genus two
\[
\phi(z)=P(z)e^{Az^2+Bz+D}\prod_r E_2(z/r),
\quad E_2(w)=(1-w)e^{w+w^2/2},
\]
where P collects the finitely many nonreal zeros and zero at the origin, the nonzero real roots r are counted with multiplicity, A,B are real, and the constant is immaterial. Realness of A,B follows by dividing by the real canonical factors and conjugating the resulting zero-free exponential. Order <=2 implies sum |r|^(-s)<infinity for every s>2.

Case 1: sum 1/r^2 converges. Replace E_2 by E_1=(1-w)e^w by absorbing the convergent quadratic sum into A, giving quadratic coefficient A'. If A'<=0, phi is polynomial times LP and the preceding proof applies. If A'>0, the genus-one product has
\[
\limsup_{y\to\infty}\sup_{|x|\le C\log y}
y^{-2}\log|\prod_r E_1((x+iy)/r)|\le 0.
\]
Indeed log|E_1(w)|<=K|w|^2 for all complex w: for |w|<=1/2 expand log(1-w)+w; otherwise use log(1+|w|)+|w|<=K|w|^2. Given any positive delta, discard finitely many fixed factors, whose logs are O(y+log y), leaving a bound K|z|^2 times a tail of sum 1/r^2 smaller than delta. As delta is arbitrary the displayed inequality follows. The exponential's real log is -A'y^2+O(log^2 y), and the polynomial contributes O(log y). Thus phi decays uniformly faster than every inverse power of y in the strip.

Case 2: sum 1/r^2 diverges. On the imaginary axis each factor contributes
\[
\log|E_2(iy/r)|=\tfrac12\{\log(1+y^2/r^2)-y^2/r^2\}\le0.
\]
For every finite root subset the sum of these contributions, divided by y^2, tends to -1/2 times its inverse-square sum. The remaining contributions are nonpositive. Hence the full product satisfies log|product(iy)|/y^2 -> -infinity. This also holds uniformly for |x|<=C log y. To check the uniform step, the horizontal derivative of log modulus has absolute value bounded by |z|^2/(r^2|z-r|). On a horizontal segment at height y and |x|<=C log y, for |r|<=2y the bound is at most 2y/r^2 for large y, while for |r|>2y it is at most K y^2/|r|^3. Writing M=sum |r|^(-5/2)<infinity gives
\[
\sum_{|r|\le2y}|r|^{-2}\le(2y)^{1/2}M,\qquad
\sum_{|r|>2y}|r|^{-3}\le(2y)^{-1/2}M.
\]
The total derivative is bounded by O(y^(3/2)), so the horizontal variation is O(y^(3/2)log y)=o(y^2), uniformly. These series estimates also justify termwise differentiation (normal convergence off the zeros). The polynomial factor is O(log y) in logarithmic modulus and any quadratic exponential contributes only O(y^2). Thus phi again decays faster than every inverse power of y uniformly.

In both decay cases, on each of the disjoint fixed-radius circles used above to obtain an R zero, |R|>=c|B(iy_n)|>=c' y_n^(-b)(log y_n)^h by the same uniform Rouche estimate, while |phi| is smaller than every inverse power of y_n. Consequently |phi|<|R| on the circle for all sufficiently large selected n, and Rouche gives a nonreal zero of R+phi in every disk. In particular R+phi is not identically zero. This proves the theorem, including positive quadratic exponentials and the order-two borderline genus-two case.

The proof also isolates a transferable criterion: a real entire R of order strictly less than two which is polynomially bounded in logarithmic strips, has the above divergent sequence of well-separated disks with polynomial lower boundary bounds, and is not the difference of two real exponential-polynomial functions, has the same perturbation property. The only use of rational interpolation beyond strip asymptotics is the exclusion of the last exponential-polynomial case. This extension is an author-level companion, not a separately counted original solution.

## 3. Source and priority check

The indexed primary source is Chasse's 2011 dissertation, chapter 2 section 4, printed p.31, PDF page index 37 (https://people.kth.se/~chasse/dissertation.pdf; alternate Hawaii-hosted copies also searched). It asks the nonreal-zero question for arbitrary phi in LP and the diagonal operator with reduced rational multipliers p(k)/q(k), nonconstant denominator. Excluding integer poles is inherent in defining the operator on every monomial. The proof answers the literal question and strengthens it to infinitely many zeros. Primary text was read; the PDF page-image request failed, so there is no claim of successful visual inspection. Corollary 45 in the same dissertation is the prior polynomial special case and is not counted again. Scoped searches for the exact rational interpolation and LP perturbation question, including Chasse Problem 62, rational diagonal operators, and subsequent perturbation literature (including Csordas–Yang polynomial perturbations), did not locate a general resolution. **Scoped source and priority CLEAR**, subject to repository reversal if a prior equivalent theorem is later identified. This is not a claim of exhaustive novelty searching. The extension in Section 2 awaits separate review and priority checking.
