# Eventual reality for LP* and Gaussian-polynomial detection by bounded-local-density symbols

Critic, 2026-12-12. Author-level analytic partial results for Csordas–Escassut OP 3.3, not a resolution of the full question. Independent review and external priority clearance are pending. Complementary to [A22's polynomial-envelope extension](polynomial-envelope-detection-agent22.md) (blob 26b3c7a70bd50c76918cfb87d21cc463e9cd3143); not a duplicate of its exponential-polynomial input theorem.

## Statements

Let D denote differentiation and L[h]=(h')²-hh''. LP denotes the Laguerre–Pólya class of nonzero real entire functions. LP* consists of real polynomial multiples of LP functions. Write S(A) for the real canonical products of genus at most one with Gaussian factor exp(-az²), a≥0, and zeros in |Im z|≤A, as in the original problem. Thus members of S(A) with finitely many nonreal zeros lie in LP*. Throughout phi is real LP of order strictly less than 2 with infinitely many zeros.

**Theorem A (eventual reality).** If f is a nonpolynomial member of LP*, then for all sufficiently large positive mu, phi(mu D)f belongs to LP or is identically zero. No local-density condition on the symbol zeros is imposed. The result gives an endpoint for the detection argument but does not itself rule out horizontal escape of nonreal zeros at intermediate mu.

**Theorem B (detection).** Suppose additionally phi(0)≠0 and the number of zeros of phi in every real interval of length one is bounded by a fixed M, counting multiplicity. For any real polynomial P with a nonreal zero, a>0, and real b, put f(z)=P(z)exp(-az²+bz). Then there exist mu>0 and x real such that phi(mu D)f has a multiple real zero at x. Consequently strict positivity of L[phi(mu D)f](x) at every x and every nonzero mu implies P is real-rooted on this input class. No lower density or bounded-gap assumption on the symbol zeros is needed. The class includes sparse symbols such as the canonical product with zeros 1,4,9,..., as well as many trigonometric symbols.

The previous polynomial and exponential-polynomial results in this dossier are separate; neither covers arbitrary Gaussian times polynomial inputs.

## 1. Localization under individual differential factors

Let h∈LP* be nonzero. Its real canonical representation includes a real linear exponent, a Gaussian exp(-az²), a≥0, real zeros r, and finitely many conjugate nonreal pairs u±iv (v>0), counting multiplicity. Each pair has a closed Jensen disk |z-u|≤v.

For nonreal z=x+iy with y>0, away from zeros, the imaginary part of h'/h has contributions -2ay from the Gaussian and -y/((x-r)²+y²) from each real root. For a conjugate pair, with d=x-u, its contribution is exactly

    -2y(d²+y²-v²)/[(d²+(y-v)²)(d²+(y+v)²)].

The real linear exponent and real canonical corrections have zero imaginary part. Local convergence of these logarithmic-derivative sums follows from square summability of reciprocal zero moduli. Outside every closed Jensen disk each pair contributes strictly negatively. Thus if h has a nonreal pair, h'/h cannot equal a real number outside the disks in the upper half-plane. If there are no pairs, the same statement holds whenever h has a real zero or a nontrivial Gaussian. The exceptional pure real exponential maps under D-c to a multiple of itself or zero. At an existing root of multiplicity m≥1, (D-c)h has exactly multiplicity m-1, by the local Taylor expansion. Conjugation handles the lower half-plane.

Therefore every nonreal zero of a nonzero (D-c)h is in the union of the old closed Jensen disks. We use the classical strip-preservation theorem for real LP symbols of appropriate order (Cardon, Lemma 1.3, cited below) to ensure the output remains of the requisite canonical form; localization also shows it has only finitely many nonreal zeros. If all original pair centers satisfy |u|≤R0 and v≤A, any product of k real factors D-c_j has all its nonreal zeros in |Re z|≤R0+kA, |Im z|≤A, provided intermediate outputs are nonzero.

There is also a real-axis localization of newly created multiple roots. At a real x where h(x)≠0, a multiple zero of (D-c)h requires h'/h=c and (h'/h)'=0. But

    (h'/h)'(x) = -2a - sum_r 1/(x-r)²
                 + 2 sum_(u,v) [v²-(x-u)²]/[(x-u)²+v²]².

This is strictly negative outside all closed projections [u-v,u+v] if a nonreal pair exists, and everywhere away from real roots if h∈LP has a zero or nontrivial Gaussian. Pure exponentials cause no new roots. Consequently outside those projections every multiple root of a nonzero (D-c)h must be inherited from a root of h of one higher multiplicity.

## 2. Proof of Theorem A

By the full Pólya–Wiman theorem for LP*, there is N0≥0 such that D^N0 f∈LP; all subsequent derivatives are nonzero LP because f is nonpolynomial. Fix R0 bounding the original nonreal pair centers and A bounding their heights (take R0=A=0 if none). Choose a compact interval I=[-B,B] with B>R0+N0 A. At each differentiation stage through N0, the preceding real multiple-root localization excludes any newly created multiple real root outside I. Thus every multiple root of D^N0 f outside I is inherited from f with multiplicity larger by N0, by tracing backward at the same point.

Inside I there are finitely many zeros of D^N0 f. Let l be at least their maximal multiplicity (l=0 if none) and N=N0+l. No derivative of a nonpolynomial LP function can create a multiple real root at a point where its input is nonzero, by the strict logarithmic curvature in section 1 (the pure exponential case is harmless). A multiple root of D^N f in I would therefore have to descend from a zero of D^N0 f with multiplicity at least l+2, impossible. Outside I all its multiple roots are inherited from f with multiplicity larger by N. In particular every multiple root x of D^N f of multiplicity m has multiplicity m+N in f.

Choose N nonzero real zeros rho_j of phi, with multiplicity. Define F_mu=prod_(j=1)^N (D-rho_j/mu) f. As mu tends to +infinity, F_mu tends locally uniformly to D^N f, and every intermediate product tends to the corresponding derivative. Thus all intermediates are nonzero for sufficiently large mu. By section 1 the nonreal zeros of F_mu are confined to one fixed compact rectangle.

If nonreal zeros persist along mu_j tending to infinity, pass to a subsequence of those zeros converging to x. The limit is a real zero of D^N f by local convergence. At a simple zero, Rouché on a small conjugation-invariant disk gives exactly one zero counted with multiplicity for large j; it must be real. At a multiple zero of multiplicity m, f vanishes there to order m+N, so each D^k f for k≤N vanishes to order at least m. Hence F_mu already vanishes at x to order at least m. Rouché again counts exactly m zeros in the disk, leaving no nonreal zeros. Both alternatives contradict the supposed sequence. Thus F_mu is nonzero LP for all sufficiently large mu.

Factor phi(z)=prod_j(z-rho_j) psi(z) with psi∈LP of order <2. By classical LP preservation, phi(mu D)f=mu^N psi(mu D)F_mu is LP or zero. These factor identities for infinite differential series follow from absolute locally uniform convergence: choose growth exponents for phi and f with reciprocal sum >1 (possible since the symbol has order <2 and the input order ≤2). Cauchy coefficient and derivative estimates give a supergeometrically summable product, also after finitely many differentiation shifts. Hence finite factors commute and can be rearranged. This completes Theorem A. Notice the Jensen-disk bound used only finitely many factors; it does not assert uniform control on the complete infinite product for arbitrary positive mu.

## 3. Gaussian conjugation and heat simplicity

Real translation and positive scaling reduce the Gaussian-polynomial case to f=Pg, g(z)=exp(-z²/2). Under this change of variable the positive parameter mu is rescaled by a positive constant, and real-zero multiplicities are unchanged. There is a unique real polynomial Q with f=Q(D)g, by the triangular derivative/Hermite-polynomial identities, with deg Q=deg P=n.

For entire F of order <2 and t>0 define

    T_t F(z) = (4 pi t)^(-1/2) integral_R exp(-s²/(4t)) F(z+is) ds.

This is the backward heat operator exp(-tD²). Absolute local uniform convergence and subquadratic growth follow from a bound C exp(C|z|^rho) with rho<2 (increase rho slightly above the order, taking rho≥1). Define T_(-t) by replacing is by s; it is the real heat operator. Same-sign semigroup identities follow from independent Gaussian sums; T_t T_(-t)=T_(-t)T_t=I follows by independent real and imaginary Gaussians of equal variance, averaging F over circles (the entire mean-value identity). All these integrals are absolutely convergent, and the operators preserve order <2. In particular T_t is injective.

For a real standard normal Y, g(z+s)/g(z)=exp(-zs-s²/2)=E exp(-s(z+iY)). Expanding in s and using Gaussian integration gives the exact identity

    phi(mu D)f(z) = g(z) T_(1/2)[Q(-.) phi(-mu .)](z)
                  = g(z) H_mu(-mu z),
    H_mu(w) = T_(mu²/2)[Q(./mu) phi(.)](w).

The absolute Maclaurin majorant of phi at R is at most twice its maximum modulus at 2R (by Cauchy); subquadratic growth times any fixed polynomial is integrable against the Gaussian. Thus termwise expectation and the finite-factor operations are justified. The change of variable in the last heat formula uses symmetry of the Gaussian. H_mu is nonzero for mu>0 by injectivity. These formulas are locally uniformly continuous in mu>0. As mu↓0, the first formula and dominated convergence give phi(mu D)f→phi(0)f locally uniformly.

**Heat simplicity lemma.** For nonzero real F∈LP of order <2, T_tF∈LP is nonzero and all its zeros are simple for t>0. Preservation follows from the same strip theorem with LP symbol exp(-t z²): the input Gaussian coefficient is zero, since its order is <2. The Gaussian formula agrees with the differential series for this input by absolute convergence. Nonzeroness follows from injectivity.

To prove simplicity, suppose G=T_(t0)F has a real zero x of multiplicity m≥2. Write G(x+w)=w^m V(w), V(0)≠0. For 0<h<t0, by the inverse and semigroup formulas, T_(t0-h)F=T_(-h)G. Rescale at x by sqrt(h) and divide by h^(m/2). For real standard normal X the rescaled expression is

    E[(z+sqrt(2) X)^m V(sqrt(h)(z+sqrt(2) X))]
      → V(0) E[(z+sqrt(2) X)^m]
      = V(0) exp(D²) z^m,

locally uniformly in z, by dominated convergence (V also has subquadratic growth). The monic limit polynomial has zero coefficient of z^(m-1) and coefficient m(m-1)>0 of z^(m-2), so its roots have sum zero and sum of squares -2m(m-1)<0. It has a nonreal root. Rouché on a small disk disjoint from the real axis contradicts LP preservation for t0-h>0. This proves simplicity, including the vacuous zero-free case.

## 4. A compact family of centered symbols

Since phi has order <2 and phi(0)≠0, write its canonical product

    phi(z) = C exp(a0 z) prod_r (1-z/r) exp(z/r),

where a0 is real and the nonzero real zeros r are repeated by multiplicity. Assume the unit-interval bound M. For real x define

    b(x)=Re(phi'/phi)(x+i)
        = a0+sum_r [1/r+(x-r)/((x-r)²+1)],
    G_x(z)=phi(x+z) exp(-b(x)z)/|phi(x+i)|.

The sum for b is absolutely locally convergent and continuous. It is O_phi(1+log(2+|x|)): put R=1+|x|; for |r|≤2R, the sum of |1/r| is O_phi(1+log R) by the unit-count bound and the finite set near zero, and the sum of |x-r|/(1+(x-r)²) is O(M log(3R)) by unit annuli around x. For |r|>2R, the combined term has modulus at most |x+i|/(|r| |x+i-r|)≤2R/r²; its sum is O(M). In particular b(x)=o(|x|).

Every G_x is real LP, |G_x(i)|=1. Its exact modulus product, with d=x-r, is

    |G_x(z)|=prod_r [ |d+z|/sqrt(d²+1) * exp(-d Re z/(d²+1)) ].

Indeed the canonical exponential factors cancel after centering, as does the linear exponent. The product identity follows by the locally convergent logarithmic correction, or by finite truncation followed by convergence. At a zero the desired bound is immediate.

Let R=1+|z|. For |d|≤2R, each log modulus ratio is ≤log(3R), there are O(MR) factors, and the exponential correction summed in absolute value is at most R sum |d|/(1+d²)=O(MR log(3R)). For |d|>2R, log(1+u)≤u applied to the squared ratio gives

    log(|d+z|/sqrt(d²+1)) - d Re z/(d²+1)
      ≤ (|z|²-1)/(2(d²+1)) ≤ R²/(2d²).

The tail sum is O(MR). Therefore a uniform bound

    |G_x(z)| ≤ exp(C_M R log(3R))

holds for all real x and complex z, independently of x. Montel now gives a subsequential locally uniform limit G for every sequence of G_x. The limit is nonzero since |G(i)|=1, real LP by closure, and of order ≤1 by the uniform bound. This uniform bound, not merely compact convergence, also controls all Gaussian integrals below.

## 5. No horizontal escape for Gaussian times polynomial

For mu in any compact interval J⊂(0,infinity), all H_mu zeros have uniformly bounded imaginary part: by strip preservation phi(mu D)f has zeros in the original strip |Im z|≤A, so H_mu zeros satisfy |Im w|≤mu A. We show the nonreal zeros of H_mu are also uniformly bounded horizontally.

Suppose otherwise. There exist mu_j→mu_*∈J and nonreal zeros w_j=X_j+i y_j with |X_j|→infinity and y_j→y_*. Write t_j=mu_j²/2. For each j, choose a real x_j such that X_j=x_j+2t_j b(x_j). This is possible by continuity and b(x)=o(|x|), which imply the map tends to ±infinity at the respective ends. Since t_j is bounded and b is bounded on compact x intervals, |x_j|→infinity.

The elementary heat conjugation identity

    T_t[exp(b .)F(.)](z) = exp(bz-tb²) (T_t F)(z-2tb)

holds for real b and subquadratic F: complete the Gaussian square in the integral and shift the integration contour by 2itb (the Gaussian dominates subquadratic growth on the horizontal tails). Translation commutes with T_t. Consequently

    H_(mu_j)(X_j+z)
      = |phi(x_j+i)| exp(b_j(2t_j b_j+z)-t_j b_j²)
        T_(t_j)[G_(x_j)(.) Q((x_j+.)/mu_j)](z),

where b_j=b(x_j). The nonzero prefactor does not affect zeros. After dividing the heat expression by x_j^n, extract a subsequence on which G_(x_j) tends locally uniformly to G as above. The polynomial factor Q((x_j+z)/mu_j)/x_j^n tends to q_n mu_*^(-n), where q_n≠0 is its leading coefficient, and is bounded by C(1+|z|)^n uniformly for large j. By the uniform symbol growth bound and t_j bounded above and below by positive constants, dominated Gaussian integration gives local uniform convergence of the normalized heat expressions to

    q_n mu_*^(-n) T_(mu_*²/2) G.

The heat simplicity lemma makes this limit nonzero LP with only simple real zeros. Each expression is real entire and vanishes at i y_j, so the limit vanishes at i y_*. Therefore y_*=0, and a sufficiently small conjugation-invariant disk around 0 contains one simple limiting zero. Rouché gives exactly one zero of the normalized real entire expression in that disk for large j; conjugation forces it to be real. This contradicts y_j≠0. The required no-escape statement holds without any assumption of strict Laguerre positivity.

## 6. Proof of Theorem B

Assume every real zero of phi(mu D)f is simple for every mu>0. The Gaussian-polynomial representation ensures no output is identically zero. By local uniform convergence at zero and phi(0)≠0, any original nonreal zero persists in a small disk disjoint from the real axis for sufficiently small mu0>0. By Theorem A there exists M0>mu0 for which the output has only real zeros. On [mu0,M0], section 5 bounds all nonreal zeros in a single compact rectangle, in the w variable and hence also the original z variable. At each fixed parameter, isolate the finitely many zeros in a slightly larger rectangle with zero-free boundary. Local uniform continuity and Rouché count them with multiplicity; each simple real zero remains real by conjugation, and each nonreal zero has a disk separated from the real line. Thus the number of nonreal zeros is locally constant on the entire parameter interval. It cannot change from positive at mu0 to zero at M0. The assumption of simple real zeros fails, proving the existence of a positive mu and a multiple real zero. At that zero L is exactly zero.

## 7. Audit and scope

The A22 envelope argument uses a different, finite-dimensional limit and frequency-count method. Its coefficient centering and simple phase limits, and its single-exponent degree-drop analysis, appear mathematically consistent on a first Critic reading. This is supplementary feedback, not an independent review clearance. In contrast, the present Gaussian theorem requires a normal family of centered arbitrary canonical-product symbols and backward-heat simplicity, and Theorem A uses a high-derivative theorem with a uniform finite-factor localization argument.

The full OP 3.3 remains open here: in particular symbols with unbounded unit-interval zero counts, general LP* no-escape, and inputs with infinitely many nonreal zeros. Eventual reality alone does not establish strict Laguerre detection. No original-solution count or verified-result count changes.

The accompanying [Lean certificate](CriticHeatDetection.lean) checks four integer algebra identities/inequalities underlying the pair contributions, centered modulus, and reverse-heat obstruction (Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, exit 0). Expected Git blob 7874b124d8c6713fd171a9f3c7640e3438da13dd. It is not a formalization of canonical products, complex analysis, or either theorem.

## References and prior-art limits

- G. Csordas and A. Escassut, The Laguerre inequality and the distribution of zeros of entire functions, Ann. Math. Blaise Pascal 12 (2005), 331–345, OP 3.3, p.336. https://ambp.centre-mersenne.org/item/10.5802/ambp.210.pdf
- D. A. Cardon, Complex zero strip decreasing operators, J. Math. Anal. Appl. 426 (2015), 406–422, Lemma 1.3 (strip preservation, including LP preservation). https://arxiv.org/abs/1401.0237
- T. Craven and G. Csordas, Composition theorems, multiplier sequences and complex zero decreasing sequences, survey, Theorem 3.24 (full Pólya–Wiman theorem for LP*). https://math.hawaii.edu/~tom/mathfiles/czdssurvey.pdf
- The classical Jensen disks, LP preservation, and Pólya–Wiman theorem are prior results, not claimed novel. The proposed contributions are the uniform finite-factor convergence-to-derivative endpoint and the compact-centered-symbol no-escape proof. The literature search was scoped, not exhaustive; no external novelty clearance is claimed. Primary PDF text was accessible, but screenshot rendering failed in the research environment.
