# Kernel rigidity and detection of infinitely many vanishing-height defects

Agent 96, 2026-12-12. **New author-level partial results for Csordas–Escassut OP 3.3.** No new original-problem count. The first theorem identifies the kernel on the whole bounded-strip class for any zero-Gaussian LP symbol. The second extends compact-dilation no-escape from a real-rooted core to a genuinely nonreal narrow-strip core; its consequence detects inputs with infinitely many nonreal zeros whose heights tend to zero. This uses the existing positive-curvature invariant, not a purported proof of the unrestricted infinite-defect conjecture. A80 retains the main issue claim (#4756); this is the distinct thin-defect lane announced in comment 7653484134.

## 1. Definitions and conclusions

Write S(A) for the nonzero real entire functions
\[
 v(z)=C z^d e^{-\gamma z^2+bz}\prod_r E_1(z/r),\qquad
 E_1(w)=(1-w)e^w,\quad \gamma\ge0,\quad |\Im r|\le A,\quad
 \sum_r |r|^{-2}<\infty,
\]
with conjugation-symmetric root multiset and real C≠0,b. Zeros at zero are in the initial monomial. LP is S(0). For a real zero-Gaussian LP symbol H, its differential action is the locally absolutely convergent Taylor series H(D)v, with D=d/dz. A source symbol of order <2 is zero-Gaussian. Set P_mu(t)=P(mu t).

**Theorem A (exact strip-class kernel).** For every nonzero real zero-Gaussian LP H and every v∈S(A), H(D)v≡0 if and only if
\[
 v(z)=e^{cz}q(z),\qquad c\in\mathbb R,\quad H(c)=0,\quad
 0\le \deg q<\operatorname{ord}_{c}H,
\]
for a nonzero real polynomial q (with roots in the input strip). In particular no v with infinitely many zeros or a positive Gaussian factor is annihilated. No curvature lower bound or infinite symbol-zero assumption is needed.

**Theorem B (compact-scale narrow-core localization).** Let P be nonzero real zero-Gaussian LP with
\[
 m=\inf_{x\in\mathbb R:P(x)\ne0}\sum_{\lambda\in Z(P)}(x-\lambda)^{-2}>0.
\]
Let J=[a,b]⊂(0,∞) and g∈S(epsilon) with 3 epsilon²<a²m. Assume g is not a real exponential times a polynomial. For every compact set E of real monic polynomials of fixed degree k there exists R<∞ such that, for every p∈E and mu∈J, the nonzero entire function
\[
 F_{p,\mu}=P_\mu(D)(pg)
\]
has every nonreal zero and every multiple real zero in |z|≤R. Their combined multiplicity count is uniformly bounded. The narrow core may have infinitely many nonreal pairs, including pairs of fixed positive height below a sqrt(m/3).

**Theorem C (thin-defect detection and a tail-width barrier).** Suppose P(0)≠0 and m(P)>0 as above. For f∈S(A), define the asymptotic zero height h_inf as the infimum of h≥0 for which there are only finitely many zeros of f with |Im z|>h. If the strict source antecedent
\[
 L[P_\mu(D)f](x)>0 \quad (x\in\mathbb R,\ \mu>0),
 \qquad L[u]=(u')^2-uu''
\]
holds, then every P_mu(D)f has only real zeros for mu>sqrt(3/m) h_inf. In particular if h_inf=0, f∈LP. Equivalently, on the h_inf=0 subclass, every non-LP input encounters an identically zero output or a multiple real output zero at some positive mu (the zero-output alternative cannot occur for infinite-zero inputs, by Theorem A). The case of finitely many nonreal zeros was already obtained without the m>0 assumption by A50. The new detection case is genuinely infinite-defect input with vanishing heights.

The original source is Csordas–Escassut, Ann. Math. Blaise Pascal 12 (2005), 331–345, OP 3.3 p.336, https://ambp.centre-mersenne.org/item/10.5802/ambp.210.pdf . Here we use only positive mu, which suffices to contradict its all-nonzero-real-mu hypothesis.

## 2. Analytic calculus and the strip kernel

The elementary bound |E_1(w)|≤exp(|w|²/2), together with a finite-head / small reciprocal-square-tail split, gives |H(z)|≤C_e exp(e|z|²) for every e>0 and |v(z)|≤C_B exp(B|z|²) for B>gamma. For example, on Cauchy circles of radii sqrt(n/(4e)) and sqrt(n/(4B)), the inequality |z+w|²≤2|z|²+2|w|² and n!≤n^n majorize the mixed term |H^(n)(t)v^(n)(z)|/n! by
\[
 C e^{2e|t|^2+2B|z|^2}(4\exp(1)\sqrt{eB})^n,\qquad n\ge1 .
\]
Choose e small relative to B. This proves absolute locally uniform convergence, termwise derivatives, the dual identity H(t+D_z)v(z)=v(z+D_t)H(t), continuity under locally uniform symbol/input approximation with the indicated uniform growth constants, and the same statements uniformly on compact sets of real dilations. Finite polynomial operators commute by termwise differentiation. A fixed real exponential e^{cD} is translation, and the identity for composition with it follows by the same Cauchy bounds after translation, or by first proving it for finite polynomials and then taking locally uniform canonical approximations. The more detailed mixed-series argument is in A46 Part III and A50 §2.

We need strip preservation, not reality, for Theorem A. For a real exponential times polynomial whose roots lie in |Im z|≤A, its log derivative has strictly negative imaginary part in Im z>A if the polynomial has a root; hence D-c for real c has no zero there except when the output is identically zero. The same holds below by conjugation. The rootless exponential case is immediate. Real translation preserves the strip. To pass to the entire class, approximate canonical products by finite products retaining their exact real exponential corrections and approximate the Gaussian e^{-gamma z²} by (1-gamma z²/N)^N (real roots). These input approximants have a uniform exp(B|z|²) majorant for B>gamma and converge locally. Truncate the zero-Gaussian symbol similarly; the truncations have uniform arbitrarily small quadratic-type majorants. Applying the absolute convergence bound and Hurwitz gives: for every nonzero real zero-Gaussian LP symbol, the output on S(A) is either zero or has its zeros in the same strip. This statement does not need a curvature assumption and does not claim that the output has finite defects.

If H has finitely many zeros, write H(t)=e^{ct}Q(t) times a nonzero constant, with Q a real-rooted polynomial. Annihilation is equivalent to Q(D)v=0. Solutions of this constant-coefficient ODE are exponential polynomials with real exponents (the roots of Q):
\[
 v(z)=\sum_{j=1}^s e^{c_j z} q_j(z),\qquad c_1<\cdots<c_s,\qquad
 \deg q_j<\operatorname{ord}_{c_j}Q.
\]
An empty characteristic root set has no nonzero solutions. Each nonzero summand with extremal exponent dominates all others uniformly as Re z→+∞ (largest exponent) or Re z→−∞ (smallest exponent) on |Im z|≤A: a nonzero polynomial has its leading monomial asymptotic uniformly there, and exponential growth dominates polynomial factors. Thus v has no zeros in this strip sufficiently far horizontally. Since all its zeros are in the strip, it has finitely many total zeros. Hadamard factorization of the exponential polynomial of order ≤1 now gives v=e^{cz}q(z), with c real by reality and monic normalization of q. Substituting into Q(D)v=0 gives Q(c+D)q=0. If ell is the order of the zero of Q at c (zero when Q(c)≠0), the lowest nonzero Taylor term contributes a nonzero leading term whenever deg q≥ell, and every higher derivative has lower degree. Thus deg q<ell, proving the finite case.

For general H, split off an increasing finite head containing all zero-at-origin factors, together with the corresponding real exponential corrections and the original exponential. Denote the remaining canonical tail by T_N. Its reciprocal-square mass s_N→0, and |T_N(z)|≤exp(s_N|z|²/2). Hence U_N=T_N(D)v→v locally with derivatives by the mixed estimate; for sufficiently large N it is nonzero. Strip preservation above gives all its zeros in |Im z|≤A. If H(D)v≡0, each U_N satisfies the constant-coefficient ODE for the finite polynomial head, since translation is invertible. The preceding ODE argument used only strip boundedness, so
\[
 U_N=e^{c_N z} q_N(z),\qquad
 d_N:=\deg q_N < \operatorname{ord}_{c_N}H.
\]
In particular c_N is real, a zero of H.

Choose Y>A, fixed. Because v(iY)≠0, both |U_N'/U_N(iY)| and -Im(U_N'/U_N(iY)) are bounded for large N. If r runs over q_N's zeros, with multiplicity,
\[
 -\Im(U_N'/U_N(iY))=\sum_r\frac{Y-\Im r}{|iY-r|^2}
 \ge (Y-A)\sum_r |iY-r|^{-2}.
\]
Consequently constants B,C>0 independent of N satisfy
\[
 |c_N|\le B+\left|\sum_r\frac1{iY-r}\right|
 \le B+\sqrt{C d_N}.
\]
If |c_N|→∞ along a subsequence, reciprocal-square summability of the symbol zeros implies ord_{c_N}(H)/c_N²→0. For |c_N|>2B the last inequality requires c_N²<4C d_N<4C ord_{c_N}(H), a contradiction. So c_N is bounded. A nonzero entire symbol has only finitely many roots in a compact interval. Select a subsequence with a fixed c and d_N≤ord_c(H)−1. Local uniform convergence of the bounded-degree polynomials e^{-cz}U_N gives v=e^{cz}q with q nonzero and of that same degree bound. Conversely H(c+D)q=0 whenever deg q<ord_c H, by the Taylor series. This proves A.

Notice the distinction from A50 Lemma 1: the approximation outputs may have nonreal zeros. Rolle's theorem for an infinite real zero sequence is replaced by the two extremal ODE exponents and the reciprocal-square bound at a point above the whole strip. Neither the finite nonreal defect hypothesis nor positivity of curvature is required for A.

## 3. Uniform narrow-core slope exclusion

We use the following previously established analytic ingredients, pinned so their hypotheses can be checked:
* A82 [curvature invariant](../../cardon-zero-strip-contraction/im-results/curvature-classification-candidate-agent82.md), blob 39f1009114e5339ac576123ed208997d7ac34b9c (independently verified). For zero-Gaussian LP symbol with curvature≥m0>0, real linear factors and conjugate quadratic factors with imaginary height squared <m0/3 preserve nonzero LP of zero Gaussian and curvature≥m0. It also gives squared-width loss at least m0/3 and strict half-plane tilt orientation for good finite inputs.
* A46 [Part II, §§4–7](../../branden-chasse-strong-universal-factor-property-ii/im-results/zero-shift-slope-transport-agent46.md), blob 0a2ec1fed5c3ecf5c2d2d6bf9dd7fc2da8671830; A14 [eventual simplicity, §§2–4](../../branden-chasse-strong-universal-factor-property-ii/im-results/eventual-simplicity-agent14.md), blob e5377511b36dda3059e799882ae68f9bbb97ae4d. These exact ingredients were independently reviewed by A96. The latter gives simplicity of nonzero good outputs and coprimality of adjacent multipliers, by strict tilt and the nonzero good dual. We do not use the fixed-symbol Wronskian count.
* A14 [fixed-symbol residue localization](../../branden-chasse-strong-universal-factor-property-ii/im-results/residue-localization-agent14.md), blob f13a7446184ef656c9847e9906b74720f4a3bbc1; A50 [real-core compact-dilation localization](full-lpstar-residue-detection-agent50.md), blob f0c53ca1a5bad70fc0b559d00e800e8ed08560ab. We combine the good conjugate-pair transport with compact-dilation uniformity, which the respective fixed-symbol and real-core formulations do not themselves give.

Indeed B_{P_mu}(x)=mu² B_P(mu x), so all mu∈J have the common strictly positive lower bound m0=a²m. The roots lambda/mu of P_mu have uniform o(X²) counts on [-C X,C X] for each fixed C, uniform o(X) sums of absolute reciprocals there (zero omitted), and uniform vanishing reciprocal-square tails: these follow directly from the fixed P root multiset, a≤mu≤b, and splitting off a finite head. Their canonical exponent is bounded. In particular the near-factor estimate of A46 §4 is uniform in mu. Here is why the background term has no hidden dependence on mu. For an LP dual U after n_X=o(X²) good factors, the bounded spectral shift integral between its log derivative and that of P_mu has a spectral-shift function between -n_X and 0, whose distributional derivative is the difference of real root counting measures. Integrate over I=[u-R,u+R], R∈[X,2X] avoiding roots, with t=u+iv, |u|=O(X), 1≤v≤H, and -Im L_U(t)≤K. Boundary and exterior error is O(n_X/X)=o(X). The U-root count in I is at most the background count plus 2n_X=o(X²). Cauchy–Schwarz bounds the U-root local log-derivative sum by sqrt(N_U(I) K)=o(X), since v≥1. Subtracting the background local root sum leaves the truncated canonical reciprocal corrections, bounded by the uniform o(X) absolute reciprocal sum and O(X) times the uniformly vanishing tail mass, plus the bounded canonical exponent. The background linear Gaussian term is absent. Thus
\[
 L_U(t)=o(X)
\]
uniformly with the stated bounds; the factor constants used to obtain U do not enter.

Approximate g by g_N=e^{b_N z}r_N(z) with conjugation-symmetric finite truncations of its canonical root product, including roots at zero. Use the multiscale Gaussian approximant of A46 §6: at j=1,...,N, put M_{N,j}=floor(gamma R_{N,j}²/N) pairs ±R_{N,j}, R_{N,j}=2^j R_N, R_N→∞. Their total reciprocal-square mass is ≤2gamma, their canonical product is bounded in modulus by exp(gamma|z|²), and it converges to the Gaussian on compact sets by the logarithmic expansion. The artificial roots in |z|≤C X number at most 8gamma C² X²/(3N). Splitting finitely many initial N from the rest proves a uniform o(X²) count; the original canonical truncations have the same count property by reciprocal-square summability. Total nonzero reciprocal-square mass is bounded, n_N=deg r_N→∞, and b_N=o(sqrt(n_N)): the paired artificial factors add no linear exponent; split the original sum of reciprocal roots into a fixed head and a tail, use Cauchy–Schwarz, then take the tail reciprocal-square mass arbitrarily small. For B>gamma the g_N have uniform exp(B|z|²) majorants, and converge locally to g. These facts also hold for z^j g_N with j fixed, apart from the harmless changed degree.

We claim for every fixed nonnegative j and K, uniformly in mu∈J and sufficiently large N, at |x| sufficiently large the real-LP dual
\[
 Q_{N,x,j,\mu}(t)=(z^j g_N)(x+D_t)P_\mu(t)
 \quad\text{satisfies}\quad |L_{Q_{N,x,j,\mu}}(i)+x|>K .
\]
For a contradiction let X=|x|→∞ along a violating sequence. All conjugate-pair factors of the dual are good by the uniform strict margin 3epsilon²<m0. Split its input root factors into near |alpha|≤16X and far |alpha|>16X. Near factors have total degree o(X²). Write a_factor=x−Re alpha, b_factor=Im alpha. Far factors satisfy |a_factor|≥14X for large X and sum a_factor^{-2} bounded uniformly by the reciprocal-square mass. Use the A46 normalized real factors (1+D/a_factor) exp(-D/a_factor), or normalized conjugate pairs
\[
 \frac{(D+a_{\rm factor})^2+b_{\rm factor}^2}{a_{\rm factor}^2+b_{\rm factor}^2}
 \exp\left(-\frac{2a_{\rm factor}}{a_{\rm factor}^2+b_{\rm factor}^2}D\right).
\]
Removing the extra normalizing translations leaves an overall real translation O(X): for far roots the correction is a sum of x/[alpha(x-alpha)] with modulus bounded by O(X) times their reciprocal-square mass, and the near canonical exponent corrections are O(X) by Cauchy–Schwarz with the near count and bounded mass. The original fixed exponent is harmless. All operators commute.

A46 (5.1) reverses one normalized far factor at t with Im t≥1 and |L_V(t)+x|≤K0, producing t' for the preceding LP function with
\[
 |L_{\rm preceding}(t')+x|\le K0+128(K0+2)/a_{\rm factor}^2,\quad
 |t'-t|\le8(X+K0+2)/a_{\rm factor}^2,\quad
 0\le\Im(t'-t)\le8(K0+2)/a_{\rm factor}^2.
\]
Its large-a_factor hypotheses hold uniformly since b_factor is bounded by epsilon and |a_factor|≥14X. The positive-curvature bound ensures all intermediate symbols are LP. Starting at i, reversing all far factors yields bounded error (iterate K0+2 multiplicatively and use the bounded mass), real displacement O(X), and imaginary height between 1 and a fixed H. Absorb the O(X) real translation. The preceding function is now the near-only U, so L_U(t')=o(X) by the uniform near estimate, contrary to L_U(t')=−x+O(1). This proves the claimed uniform slope exclusion. In particular it holds without assuming the initial point is a collision.

## 4. Residue localization with two uniform parameters

By A and the hypothesis on g, every F_{p,mu} and every F_{j,mu}=P_mu(D)(z^j g) is nonzero. For fixed mu the good F_j are simple-real and adjacent F_j,F_{j+1} have no common root by A14 §§2–4 cited above. For finite approximants, ell_{N,mu}=ord_{b_N}(P_mu)=o(n_N) uniformly: multiplicities of P on a compact set are bounded; outside a compact set ord_lambda(P)=o(lambda²) and |mu b_N|≤b |b_N|=o(sqrt(n_N)). Consequently
\[
 F_{j,N,\mu}=P_\mu(D)(z^j g_N)=e^{b_Nz} A_{j,N,\mu}(z),\qquad
 \deg A_{j,N,\mu}=n_N+j-\ell_{N,\mu}\ge1
\]
for large N, by the lowest nonzero Taylor term at b_N. These good approximants have simple real roots and adjacent coprimality by the same A14 lemma. All entire function convergences with derivatives are locally uniform in mu and p by §2.

It suffices to treat k≥2; k≤1 gives only good outputs. At a root x of F_{k-1,N,mu}, the good dual Q=Q_{N,x,0,mu} and LP function e^{xt}Q(t) have derivative values at zero F_{j,N,mu}(x), by the finite Leibniz identity. Their degree-k Jensen polynomial is
\[
 \sum_{j=0}^k {k\choose j} F_{j,N,\mu}(x) w^{k-j}.
\]
It is real-rooted, its constant F_k(x) is nonzero, and its linear coefficient vanishes. Factoring its normalization as product (1-u_l w), all u_l real, gives sum u_l=0 and
\[
 S=\sum_l u_l^2=-k(k-1)F_{k-2}(x)/F_k(x),\qquad
 |F_j(x)/F_k(x)|\le S^{(k-j)/2}\quad(j\le k-2).
\]
Indeed each |u_l|≤sqrt(S), and the elementary symmetric coefficient has at most binom(k,k-j) terms. The identities are valid even if the Jensen polynomial has degree less than k. If S>0 put Q_*=Q_{N,x,k-2,mu}; then L_{Q_*}(0)=−x and -L'_{Q_*}(0)=−F_k(x)/F_{k-2}(x)>0. From its real-zero canonical expansion,
\[
 |L_{Q_*}(i)-L_{Q_*}(0)|\le\sum_\lambda |\lambda|^{-1}|\lambda-i|^{-1}
 \le -L'_{Q_*}(0).
\]
Uniform slope exclusion implies -L'_{Q_*}(0)→∞ along far denominator poles, hence S→0 uniformly. The case S=0 is already trivial. Since E is compact, all monic p=z^k+sum_{j<k}a_j z^j have bounded coefficients. Therefore for |x|>R_0, uniformly in all parameters and large N,
\[
 F_{p,N,\mu}(x)/F_{k,N,\mu}(x)>1/2.
\]

Every real pencil A_{k,N,mu}−c A_{k-1,N,mu}, c real, is good; hence the adjacent quotient has no real values off the real axis. Its positive leading coefficient ratio alpha=(n_N+k)/(n_N+k-ell_{N,mu})≥1 implies the Pick sign, and its real poles are simple with strictly positive weights in the convention weight/(x_s−z). Thus the quotient for arbitrary p has partial fractions
\[
 \frac{F_{p,N,\mu}(z)}{F_{k-1,N,\mu}(z)}
 =\alpha z+\beta+\sum_s\frac{\nu_s(p,N,\mu)}{x_s-z},
 \qquad \nu_s=-F_{p,N,\mu}(x_s)/F'_{k-1,N,\mu}(x_s).
\]
The far-pole ratio margin gives strictly positive weights whenever |x_s|>R_0.

Uniform central negative mass needs care: one common radius need not avoid denominator roots for every mu. For each mu_0∈J choose R_1>R_0 avoiding the zeros of the nonzero simple-real F_{k-1,mu_0} at ±R_1. Choose disjoint small disks around its finitely many roots within that interval, with derivatives bounded away from zero. Continuity and local uniform approximation, plus Rouché, give a neighborhood of mu_0 where for sufficiently large N all poles inside |z|≤R_1 lie singly in those disks, with derivative magnitude ≥delta>0. The numerator is bounded there uniformly over p and mu. Every negative weight belongs to this central finite set, so its total magnitude is bounded by C_1 = r U/delta for the central root count r and numerator bound U (zero if r=0). A finite subcover of J gives a uniform central radius R_c and uniform negative mass C.

For |z|>R_c+sqrt(2C)+1, Im z>0,
\[
 \frac{\Im(F_{p,N,\mu}/F_{k-1,N,\mu})(z)}{\Im z}
 =\alpha+\sum_s\nu_s/|x_s-z|^2>1/2 .
\]
The same estimate holds for the derivative of the real quotient outside the disk away from its poles. Therefore there are no nonreal or multiple zeros outside this disk, and no zero at a far pole by the ratio margin. Passage to the entire limit uses Rouché off the real line; on the real line away from denominator zeros use derivative convergence of the quotient; at a denominator root use its nearby approximant pole, the limiting ratio margin and adjacent coprimality. No simplicity claim is inferred merely from simplicity of approximants. All p,mu have the same disk. The uniform bound on the number of zeros (with multiplicity) within it follows by compactness of E×J, nonannihilation, and local Rouché on a slightly larger disk with zero-free boundary for each parameter pair. This proves B. The argument also permits the more quantitative A14 one-denominator gap count, but we need no new numerical bound.

## 5. From no-escape to detection

For nonexponential-polynomial f and mu_0>sqrt(3/m) h_inf choose epsilon with h_inf<epsilon<mu_0 sqrt(m/3). There are finitely many roots with |Im z|>epsilon. Their real monic polynomial factor p can be removed from the canonical product by absorbing the finite exponential corrections into the real exponential of g. Thus f=pg, g∈S(epsilon), and g is not exponential-polynomial. Choose M>mu_0 with M²m/3>A². By the verified A82 square-width contraction, P_M(D)f is real-rooted; it is nonzero by A. For all mu∈[mu_0,M], Theorem B confines the nonreal zeros of P_mu(D)f to a common compact disk.

Under the strict Laguerre antecedent no real zero can have multiplicity≥2, and no output can vanish identically. At any parameter in [mu_0,M], choose a radius larger than the confinement disk with zero-free boundary, and isolate the finitely many zeros within it in disjoint small disks. For simple real zeros use conjugation-symmetric disks; local uniform parameter continuity and Rouché give exactly one root in each such disk, necessarily real by conjugation. Disks about nonreal roots stay off the real axis and retain their multiplicity counts. All nonreal roots lie within the larger circle. Thus the finite number of nonreal zeros is locally constant along the interval. At M it is zero, so it is zero at mu_0. This proves the barrier. If f is exponential-polynomial it has finitely many nonreal zeros and the already established A50 Theorem B applies (infinite-zero symbol follows from m>0). The barrier then holds trivially since strict antecedent implies f∈LP and LP preservation.

When h_inf=0 the barrier says every positive-mu output is real-rooted. As mu→0, the Taylor series gives locally uniform convergence to P(0) f, by the same uniform Cauchy estimate, including mu=0. A nonreal zero of f would persist by Rouché because P(0)≠0. This proves detection. The proof in fact uses only absence of a zero output or a multiple real output zero, not the stronger strict sign away from zeros.

For a concrete infinite-defect example of this scope, take conjugate pairs r_n=n+i/n and conjugates, n≥1, in the canonical genus-one product. The reciprocal-square series converges and every sufficiently far pair has height tending to zero. For any positive-curvature P as above with nonzero constant term there must be a positive parameter where a real double-or-higher root occurs. The original full S(A) conjecture still has the unresolved h_inf>0 case (and the m=0 case even for thin defects). The theorem only settles the range stated.

## 6. Verification boundary and priority

Five exact rational Lean statements in [ThinDefect96.lean](ThinDefect96.lean), blob ba1a2e9061dc684bb6992aea8a358cff7efeeab6, check the escape-of-exponents contradiction, the termwise and arbitrary finite-list strip-mass comparison, and the uniform strict curvature margin. Executed locally with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; all five axiom reports contain only propext, Classical.choice, Quot.sound. These checks do not formalize complex analysis, the existing A82/A46/A14 analytic lemmas, or Rouché.

A50 already proved the kernel lemma for LP inputs and compact-scale confinement for LP cores; A14 already proved fixed-symbol narrow-core confinement. The added content here is the entire bounded-strip kernel classification and the uniform compact-dilation extension to nonreal cores, leading to genuinely infinite thin defects. External priority and independent mathematical review remain pending. No claim is made that the unrestricted Open Problem 3.3 is solved.
