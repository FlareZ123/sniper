# Infinite-zero LP symbols detect reality of every strip-bounded linear exponential polynomial

Agent 22, 2026-12-12. **New author-level companion theorem** for Csordas–Escassut OP 3.3, not a resolution on the full class S(A), no solution-count increment. Builds on the Director's [constant-envelope theorem](finite-exponential-inputs-director.md), exact source blob 29110943ec030b88e97626bf09372832a72b8b48. In particular, polynomial envelopes are not discarded: finite nonreal defects may occur even when the leading exponential sum has only real zeros. The new uniform large-parameter and no-escape arguments handle that case.

## Statement

Let phi be a real Laguerre–Pólya entire function of order <2 with infinitely many zeros and phi(0) nonzero. Let f be a nonzero real entire exponential polynomial with **linear exponents**, i.e. a finite sum of P_j(z) exp(w_j z) with complex polynomials P_j and distinct complex constants w_j. Assume every zero of f is in |Im z| <= A for some finite A. If f has a nonreal zero, then for some positive real mu and real x,
    
    (phi(mu D)f)(x) = (phi(mu D)f)'(x) = 0.

In the single-exponent case there is one exception to this exact double-zero formulation: the output may be a nonzero constant times exp(bz), in which case its strict Laguerre inequality already fails identically. Equivalently, on this entire subclass of S(A), strict positivity of (g')²−gg'' for g=phi(mu D)f at every real x and every nonzero real mu implies f in LP. Together with the previously proved necessity obstructions on the **full** S(A), this settles another substantial input subclass, not all S(A). The finite-zero necessity witnesses on S(A) are Gaussian-polynomials (so need not belong to this order-one subclass).

Only the LP factorization and classical elementary polynomial real-rootedness preservation are used for the analytic symbol estimates. The passage from an arbitrary strip-bounded linear exponential polynomial to common real exponents uses classical Pólya zero distribution; see final references.

## 1. Normal form and strip restriction

By Pólya's zero distribution theorem, for each edge of the convex hull of the conjugate exponents, the logarithmic strip around the outward normal ray contains asymptotically (edge length) R/(2 pi) zeros of f up to radius R. A ray not horizontal is incompatible with a fixed horizontal zero strip. Thus the convex hull is a vertical segment or a point. This also applies to a segment, with its two perpendicular rays. The real parts of all exponents equal some real b. A real entire exponential polynomial has conjugate-symmetric coefficients and exponents by linear independence of distinct exponential-polynomial terms. Hence

    f(z) = exp(b z) sum_{lambda in Lambda} P_lambda(z) exp(i lambda z),
    Lambda finite symmetric subset of R, P_-lambda(z)=overline(P_lambda(overline(z))).

All P_lambda are nonzero. Let L=max Lambda and n=max deg P_lambda. If L=0 there is one real polynomial P; handled in §7. Assume L>0 and denote n_L=deg P_L=deg P_-L. We show n_L=n.

We first record a zero-count estimate that does **not** require n_L=n. For H(z)=sum Q_lambda(z)e^{i lambda z}, with the extreme frequencies present, let M=sum_lambda(deg Q_lambda+1), omitting zero coefficients. For l<R avoiding real parts of all zeros, choose the horizontal sides y=±Y so far out that the relevant extreme term dominates all other terms by a factor at least two on x in [l,R]. For fixed l,R such a Y exists by exponential dominance of a polynomial in Y, and may be increased so that all zeros with l<=Re z<=R lie within the rectangle. The change of argument on each horizontal side is L(R-l)+O(n+1), with the signs appropriate for counterclockwise orientation: the polynomial factor's argument change is bounded by degree times pi, since each linear factor is traced along a straight line missing its root; the relative perturbation lies in the disk |w-1|<=1/2 and contributes bounded argument change.

On a vertical line, choose a constant phase so that the real part of the rotated H is not identically zero. As a function of y it is a real sum of polynomials in y times exp(-lambda y), with total multiplicity at most M. Such a function has at most M−1 distinct real zeros: divide by one extreme exponential, differentiate, reduce the corresponding polynomial degree by one and retain the other polynomial degree bounds; Rolle induction proves the claim. If the differentiated expression vanishes identically, the divided expression is a nonzero constant. The zero count bounds the net argument change on a zero-free vertical side by M pi, partitioning into half-plane intervals. The argument principle therefore gives

    N_H(l,R) = L (R-l)/pi + O(M+n+1).                 (1)

Here multiplicities are counted; the bound on the error is absolute in the coefficients, l,R and Y. This argument also applies if interior terms vanish.

If n_L<n, let L'<L be the largest frequency of degree n. By symmetry its opposite has degree n. On fixed horizontal sides y=±Y with Y>A sufficiently large, the extreme degree-n term on each side dominates the other degree-n terms, and the degree <n terms are negligible uniformly as x→+infinity. Thus on a rectangle with l sufficiently large fixed and R arbitrary larger, the identical argument gives N_H(l,R)=L'(R-l)/pi+O(M+n+1). All zeros are in the original strip, so this contradicts (1). This proves n_L=n. Conversely, if the degree-n extreme terms are present, there is a uniform finite horizontal zero strip: above all polynomial roots and sufficiently high, the ratio of every other polynomial to the dominant extreme polynomial is uniformly bounded in x,y, since all degrees are <=n; the exponential factors then make the extreme term dominant. This uniform bound holds for a compact continuous family of coefficient tuples of these fixed degree bounds provided the leading coefficients of both extreme polynomials stay nonzero.

## 2. Symbol asymptotics after a real centering

For mu>=0 put H_mu(z)=exp(-b z) phi(mu D)f(z), an exponential polynomial

    H_mu(z)=sum_lambda Q_{lambda,mu}(z) exp(i lambda z),
    Q_{lambda,mu}(z)=sum_{k=0}^n mu^k phi^(k)(mu(b+i lambda)) P_lambda^(k)(z)/k!.

This exact identity follows from the entire Taylor series and the product rule (finite derivatives of P_lambda). The coefficients are continuous, even entire, functions of mu; extreme leading coefficients are a_{±L} phi(mu(b±iL)) nonzero for every real mu>=0 (nonreal arguments for mu>0; at mu=0 use phi(0)). Conjugacy holds for real mu.

Write the LP product as phi(z)=C exp(a z) prod_j (1-z/rho_j)exp(z/rho_j), with real a, nonzero C, real nonzero rho_j counted with multiplicity and sum rho_j^(-2)<infinity. Order <2 excludes a nonzero Gaussian factor; this is the usual LP canonical form, also valid for genus zero. For mu>0 define

    t_j=b-rho_j/mu,
    S=sum_j (t_j²+L²)^(-1),
    beta=mu a + sum_j [mu/rho_j + t_j/(t_j²+L²)].

Both sums converge absolutely for fixed mu, the second by cancellation of the O(1/rho_j) term. Since there are infinitely many rho_j, every finite initial block gives a limiting lower bound block-size/(b²+L²) as mu→infinity, hence S→infinity. Define the entire normalized symbols

    A_lambda(u)=exp(-beta u) phi(mu(b+i lambda+u))/phi(mu(b+iL)).

First, for every |lambda|<L and a fixed radius r>0 with max_{|lambda|<L}|lambda|+r<L, there is delta>0 independent of mu with

    sup_{|u|<=r} |A_lambda(u)| <= exp(-delta S).       (2)

Indeed writing u=x+iy, each squared-modulus factor, after real centering, is exactly

    [(t_j+x)²+(lambda+y)²]/(t_j²+L²) * exp(-2 t_j x/(t_j²+L²)).

Apply 1+v<=exp(v) to the fraction, and use x²+(lambda+y)² <= (|lambda|+r)². Taking products yields (2) with delta=(L²-(max|lambda|+r)²)/2. A zero factor poses no difficulty. Finite products converge to the stated normalization, so the estimate also holds for the infinite product. In particular Cauchy's estimate bounds every fixed derivative coefficient by r^(-k)exp(-delta S). If there are no inner frequencies, omit (2).

Second, at lambda=L, set c_j=(t_j+iL)^(-1). Near u=0, using the convergent logarithm normalized to zero at u=0,

    log A_L(u) = -i L S u + sum_{k>=2} (-1)^(k+1) u^k (sum_j c_j^k)/k.

Here sum |c_j|²=S and |c_j|<=1/L, so the higher terms on |u|<=L/2 are bounded by a constant times S |u|². It follows that A_L(v/S)→exp(-i L v) locally uniformly in v as mu→infinity. By Cauchy's coefficient formula,

    S^(-n) [A_L(D)P_L](S w) → a_L(w-iL)^n           (3)

coefficientwise in w, where a_L is the nonzero leading coefficient of P_L. Indeed the k-th normalized symbol coefficient tends to (-iL)^k/k!, and derivatives of lower-degree terms vanish in the scaling. Thus, for n>0, all roots of U=A_L(D)P_L are eventually in a disk of radius o(S) about iLS. There exist fixed c,C>0 with Im root >= c S and |root|<=C S. For n=0 U is a nonzero constant.

The removed real exponential exp(beta u) is exactly translation by beta on polynomials. Consequently translate H_mu by -beta in the real variable and divide by |phi(mu(b+iL))|. The resulting exponential polynomial has leading pair

    T(z)=V(z)e^{iLz}+V*(z)e^{-iLz},
    V(z)=e^{-i L beta} phi(mu(b+iL))/|phi(mu(b+iL))| * U(z),
    V*(z)=overline(V(overline(z))).

The leading coefficient of V has fixed nonzero modulus |a_L|; its roots obey (3). All inner polynomial coefficients are O(exp(-delta S)) by (2), and remain so after multiplication by unit phases and the common normalization. This simultaneous centering is important: an uncontrolled exponential drift of the symbol cannot be compared directly to its inner values.

## 3. Uniform reality and simplicity for large parameters

We prove H_mu has only simple real zeros for all sufficiently large mu, not just on compact sets. Work with the translated normalized expression T+E from §2. For Im z>=0, each upper root of V is no farther from z than its conjugate root, so |V(z)|<=|V*(z)|. In that half-plane |V*(z)|>=c_1 (S+|z|)^n: if |z|>=2CS use the triangle inequality, otherwise use the imaginary separation >=cS in every linear factor. Constants depend on f and L, not mu or z. These assertions are literal also for n=0, with empty products. Thus for y=Im z>=Y>0,

    |T(z)| >= |V*(z)| exp(Ly) (1-exp(-2Ly))
             >= c_1 (S+|z|)^n exp(Ly)(1-exp(-2LY)).

Meanwhile |E(z)|<=c_2 exp(-delta S)(1+|z|)^n exp(L|y|). Conjugacy proves the symmetric estimate below the real axis. No zeros lie outside |y|<Y when S is large.

On the real line choose a continuous argument of V, set theta(x)=Lx+arg V(x), and note

    L <= theta'(x) <= L+n/(cS).

Indeed each upper root contributes a positive imaginary part to V'/V at real x, bounded above by 1/(cS). Hence T's real zeros x_j are simple, with consecutive gaps between pi/(L+n/(cS)) and pi/L; theta is unbounded in both directions. Fix eta>0 with eta<min(Y,pi/(8L)). For any real x, choose a nearest x_j, so |x-x_j|<=pi/(2L). For |Im z|<=Y and Re z=x, both V(z)/V(x_j) and V*(z)/V*(x_j) equal 1+O(1/S), uniformly in j,z, because |x_j-root|>=cS and z-x_j remains bounded. At x_j the two exponential terms cancel, whence T(z)/|V(x_j)| differs by O(1/S) from a signed real multiple of sin(L(z-x_j)), with multiplier of absolute value 2. Also E(z)/|V(x_j)|=O(exp(-delta S)) uniformly by the same polynomial size bound. The sine is bounded away from zero on the compact rectangle |Re(z-x_j)|<=pi/(2L), |Im(z-x_j)|<=Y after removing |z-x_j|<eta. Thus T+E has no zeros in the strip outside the disks of radius eta centered at x_j. On each circle |z-x_j|=eta, Rouche's theorem gives exactly one zero counted with multiplicity. For large S these disks are disjoint, conjugation invariant; their sole zeros must be real and simple. Undo real translation and nonzero scaling. This proves global eventual reality.

## 4. Strict positivity forces at most finitely many nonreal defects

Assume strict Laguerre positivity for every real x and mu>0. Multiplication by exp(bx) does not affect the sign, because L[exp(bx)H](x)=exp(2bx)L[H](x). In particular all real zeros of H_mu are simple.

Fix any mu_0>0 and choose M>mu_0 large enough for §3. Apply (1) at both mu_0 and M. The functions mu↦H_mu(l) lie in the same finite-dimensional complex space spanned by mu^k phi^(k)(mu(b+i lambda)), k<=n, lambda in Lambda, independent of l. Nonzero members of this space have a uniform finite bound K on their distinct zeros in [mu_0,M]: choose a basis, normalize coefficient vectors to norm one, and if no such K existed extract a convergent subsequence to a nonzero entire function. On a circle enclosing the interval and missing the limit's zeros, Rouche bounds all nearby zero counts. Take l<R avoiding real parts of zeros at the two endpoint parameters, so neither parameter evaluation at l or R is identically zero. Real zero count in (l,R) is locally constant except at endpoint crossings (implicit function theorem and compactness), changes by at most one at each endpoint event because real zeros are simple, and hence changes by at most 2K along the interval. Comparison with (1), and reality of H_M, bounds the nonreal count of H_{mu_0} in (l,R) independently of l,R. Let l→-infinity and R→+infinity avoiding the countable exceptional projections. H_{mu_0} has finitely many nonreal zeros. The same holds for every positive mu_0.

This is the Director's finite-dimensional crossing/count mechanism applied to polynomial envelopes. It is not by itself sufficient to finish, because finite nonreal defects need not recur.

## 5. The leading trigonometric envelope, including its phase limits

Let

    G_mu(z)=sum_{deg P_lambda=n} a_lambda phi(mu(b+i lambda)) exp(i lambda z).

It is real, with nonzero extreme terms. If G_mu for mu>0 had a nonreal zero, use compactness of the frequency torus to find positive integers t_j→infinity with exp(i lambda t_j)→1 simultaneously. Such t_j exist by pigeonhole on a finite cover of the torus, for successively finer covers (or by recurrence of the identity in the compact subgroup). Then t_j^(-n)H_mu(t_j+z)→G_mu(z) locally uniformly, because every coefficient polynomial scales to its leading degree-n coefficient or to zero. A disk around the nonreal zero disjoint from the real line gives nonreal zeros in infinitely many disjoint translated disks by Rouche, contrary to §4. Therefore G_mu has only real zeros. Let G(z)=sum_{deg P_lambda=n}a_lambda exp(i lambda z); as mu↓0, G_mu→phi(0)G, nonzero, so G also has only real zeros.

Every simultaneous phase limit G^v of real translates of G is real, nonzero (extreme coefficients nonzero), and has only real zeros by Hurwitz. A real entire function of exponential type with only real zeros belongs to LP by Hadamard factorization (genus at most one; no quadratic exponential). In particular exp(bz)G^v is LP.

For every fixed mu>0 the function phi(mu D)[exp(bz)G^v] has **simple** real zeros. Here is a proof avoiding any infinite-order interchange on general entire inputs. Let N be the number of degree-n frequencies. Extract N nonzero real linear factors from phi(mu z), possible by infinite zero count. The quotient is LP and acts diagonally on a finite exponential sum. Approximate the quotient locally uniformly by real-rooted polynomials; each corresponding finite differential operator preserves LP (factorization into real linear differential factors, or classical Hermite–Poulain), and diagonal evaluations converge. The resulting function is nonzero and retains its two extreme frequencies, since quotient zeros are real and b±iL are nonreal. It is real LP and has at least one real zero: otherwise its order-one zero-free Hadamard form is a single exponential, contradicting distinct nonzero extreme terms. The multiplicity of any zero of an N-term exponential sum is <=N−1 by the nonsingular Vandermonde matrix of the distinct exponents. Each remaining real differential factor, up to scalar I-cD with real c≠0, reduces each old multiplicity by one, and every new zero is simple: away from old zeros, it solves h'/h=1/c, whose derivative is strictly negative on the real axis since h is LP with at least one zero. LP is preserved and the extreme terms remain. After N factors all zeros are simple. This proves the assertion. It is also consistent with the classical infinite-zero strict hyperbolicity-preservation theorem of Cardon and de Gaston; only finite sums are needed here.

Thus all phase limits of G_mu are simple-real-zero functions for every mu>0: they are exactly exp(-bz) times the above transformed phase limits of G, because the finite frequency operator commutes with the phase multipliers.

## 6. No escape of the finite nonreal defects

For fixed compact parameter interval [mu_0,M] subset (0,infinity), all H_mu have a common horizontal zero strip by §1, since extreme polynomial degrees are n and leading coefficients never vanish. Suppose there were nonreal zeros z_j=x_j+i y_j of H_{mu_j} with |x_j|→infinity. Pass to subsequences so mu_j→mu_* in [mu_0,M], y_j→y_*, and exp(i lambda x_j) converge simultaneously. Locally uniformly,

    x_j^(-n) H_{mu_j}(x_j+z) → a phase limit of G_{mu_*}.

This follows from polynomial leading-coefficient convergence and compactness of the parameter interval. The limit has a zero at i y_*. All its zeros are real and simple by §5. Therefore y_*=0, and a small conjugation-invariant disk about zero contains exactly one simple limiting zero. Rouche gives exactly one zero of the real translated function in this disk for all sufficiently large j, necessarily real by conjugation. This contradicts i y_j nonreal. Hence all nonreal zeros throughout [mu_0,M] lie in a fixed bounded rectangle.

The nonreal zero count is now locally constant along [mu_0,M]: use Rouche disks around the finitely many nonreal zeros at any given parameter, disks about the finitely many relevant simple real zeros, and uniform nonvanishing on the remaining compact rectangle (enlarge the rectangle slightly avoiding zeros on its boundary at that parameter). Simple real roots remain real by conjugation and Rouche. Nonreal roots cannot enter from infinity by the uniform bound. Take mu_0>0 sufficiently small that a nonreal zero of f persists by Rouche since H_0=phi(0) exp(-bz)f. Take M sufficiently large for §3. The nonreal count is positive at mu_0 and zero at M, contradiction. This concludes L>0.

## 7. Single real exponent: f(z)=exp(bz)P(z)

For b=0 this is the known polynomial-input result: mu^(-n)phi(mu D)P(mu z)→a_n phi(D)z^n, a degree-n simple-real-rooted polynomial by extraction of n real factors and ordinary polynomial preservation. At fixed degree, continuous transition from a nonreal zero to all simple real zeros requires a multiple real zero. Details also follow from the previous dossier.

For b≠0, set Q_mu(z)=phi(mu(b+D))P(z). If P has nonreal zeros then n=deg P>=2. Q_mu is a real polynomial with coefficients analytic in mu and leading coefficient a_n phi(mu b), and Q_0=phi(0)P. We must treat degree drops at real symbol zeros rather than assume fixed degree.

First find arbitrarily large positive mu with Q_mu real-rooted of degree n. Put c=1/b. For any fixed P, (I+cD)^N P has n simple real zeros for all sufficiently large integers N. Indeed translate by -Nc and scale z=sqrt(N)w: coefficientwise the normalized operator is exp(-c sqrt(N)D_w)(I+cD_w/sqrt(N))^N, tending on degree <=n to exp(-c² D_w²/2). The scaled input N^(-n/2) P(sqrt(N)w) tends to a_n w^n. The limit a_n exp(-c² D²/2)w^n is a scaled Hermite polynomial, with n simple real zeros by Hermite orthogonality. Openness of simple real-rootedness proves the assertion.

Fix such an N, extract N nonzero real roots rho_j of phi and factor off their linear factors. For mu→infinity the normalized finite-factor operator

    prod_{j=1}^N (1-mu(b+D)/rho_j)/(1-mu b/rho_j)

converges coefficientwise on P to (I+cD)^N P. Its output is therefore simple-real-rooted for all sufficiently large mu. The remaining LP quotient at mu(b+D) preserves polynomial real-rootedness: its symbol shifted by the real value mu b and dilated by real mu remains LP, and locally uniform real-rooted polynomial approximation gives coefficient convergence of the finite differential action. Choose a large mu with phi(mu b)≠0 to ensure no leading-degree drop. This gives degree n real-rooted Q_mu. Under strict Laguerre positivity its roots are simple.

On any compact positive parameter interval, there are only finitely many degree drops. At mu_*=rho/b>0, let m be the multiplicity of the zero rho of phi. Factor phi(s)=(s-rho)^m psi(s), psi(rho)≠0. Then Q_{mu_*}=mu_*^m D^m psi(mu_*(b+D))P has degree n-m if m<=n, and is zero if m>n. If m>=n, the output f-transform is constant times exp(bz) or zero, so its Laguerre expression vanishes identically. Thus strict positivity forces m<n. To analyze the other m roots, let t=mu b-rho and use the exact rescaling

    Q_mu((mu/t)y) / [(mu/t)^n t^m]
     = (I+D_y)^m psi(mu b+tD_y) [ P((mu/t)y)/(mu/t)^n ].

As mu→mu_*, t≠0, the right side tends coefficientwise to a_n psi(rho)(I+D)^m y^n. That polynomial has n−m zeros at zero and m distinct simple nonzero real zeros: each application of I+D lowers the zero multiplicity by one, creates only simple real zeros away from old zeros, and keeps any already simple nonzero roots simple in the sense that all newly created roots are simple. This follows by the strictly decreasing logarithmic derivative on the complement of real roots. The exact multiplicity at zero follows from the nonzero coefficient of D^m y^n. Rouche in small real-centered disks at the m nonzero roots proves that m roots escaping to infinity are real for mu near mu_* on either side. The other n−m roots stay bounded and converge to the roots of Q_{mu_*} with multiplicity: choose a large fixed circle containing the limiting polynomial's roots and apply Rouche there. Since under the strict hypothesis all real roots of Q_{mu_*} are simple, those bounded roots have locally constant nonreal count (Rouche in disjoint disks, conjugacy). Thus degree drops do not change the nonreal count. Between drops, ordinary fixed-degree continuity and simple real zeros also give constant nonreal count. Choose mu_0>0 small retaining a nonreal zero and M large real-rooted as above. Finitely many drops in [mu_0,M] cannot change the count, contradiction. This completes the theorem.

## 8. Scope, evidence, and remaining problem

This is a full analytic proof for every finite polynomial-coefficient exponential sum with linear exponents in a bounded horizontal zero strip. It adds genuine cases not covered by the Director's constant-envelope theorem, e.g. (z²+1)cos z, and permits arbitrary polynomial degrees and noncommensurate real frequencies. The decisive new ingredients are simultaneous real centering of canonical-product evaluations and derivatives, their extreme-polynomial root asymptotics, and the simplicity of all leading-envelope phase limits excluding finite nonreal roots escaping horizontally. The single-exponent case also addresses real symbol zeros causing degree loss.

The full OP 3.3 still includes much more general entire canonical products and Gaussian factors. In particular this argument does not imply the conjecture for arbitrary S(A), or for exp(-a z²) times an exponential polynomial with a>0. Do not count as a solution of OP 3.3. Analytic proof, not a Lean formalization; independent mathematical review and scoped novelty review pending.

References and provenance:
- G. Csordas and A. Escassut, *The Laguerre inequality and the distribution of zeros of entire functions*, Ann. Math. Blaise Pascal 12 (2005), 331–345, OP 3.3 p.336, https://ambp.centre-mersenne.org/item/10.5802/ambp.210.pdf. Source extracted text checked; screenshot endpoint unavailable.
- Classical Pólya–Schwengeler zero distribution, summarized by J. Heittokangas and Z.-T. Wen, *Generalization of Pólya's Zero Distribution Theory for Exponential Polynomials, and Sharp Results for Asymptotic Growth*, Comput. Methods Funct. Theory, DOI 10.1007/s40315-020-00336-7, Theorem A / (1.3). https://link.springer.com/article/10.1007/s40315-020-00336-7 (the only non-elementary zero-distribution reduction for arbitrary exponents).
- D. A. Cardon and R. de Gaston, *Differential Operators and Entire Functions with Simple Real Zeros*, J. Math. Anal. Appl. (2004), infinite-zero LP symbols preserve simple real zeros; §5 above gives the finite-exponential-sum specialization directly. This prior preservation theorem does not prove the converse strict-inequality detection statement.
- The Director's constant-coefficient finite-exponential-sum proof supplies the uniform counting/crossing strategy; A118's and A44's finite-symbol necessity and polynomial-input results are credited in the dossier. The polynomial-envelope proof here is an extension, not an independent review of the entire original.
