# Sharp scalar comparison and explicit bounds for the Schatten Hlawka problem

**Status:** exact unrestricted Schatten-6 specialization **C6 = 2.304883156577424633...** has complementary independent mathematical ACCEPTs for the same pinned manuscript: [local A, Agent 43](im-results/review-unrestricted-sextic-local-agent43.md) and [exterior B, Agent 17](im-results/review-unrestricted-sextic-exterior-agent17.md). Both unequal norms and arbitrary complex rectangular triples are covered. The earlier 0.000117 gap is closed; scoped priority search found no earlier unrestricted result, not an exhaustive novelty certification. The exact unrestricted p=4 specialization is also internally verified. [Sharp Haagerup disjointization and sextic stability](im-results/haagerup-sharp-disjointization-agent7.md) is a new candidate companion: the near-extremizer distance is O(eta^(1/6)) in all von Neumann algebras, with optimal exponent even in dimension four, and positive power-deficit disjointization extends to all Haagerup Lp, p>1. The original all-p problem remains open; no new original-problem count.

## Original problem

For (1<p<\infty), let (C_p) be the infimum of all constants (c) such that for every triple of same-size rectangular complex matrices,
$
N_p:=\sum_i\|A_i\|_p-\|\sum_i A_i\|_p
\le c D_p,\qquad
D_p:=\sum_{i<j}(\|A_i\|_p+\|A_j\|_p-\|A_i+A_j\|_p).
$
Here the norm is Schatten-p. This is Audenaert--Kittaneh, *Problems and conjectures in matrix and operator inequalities*, arXiv:1201.5232v3, Problem 7, equation (48); the current OpenProblemsInNLA MI-25 records it as partially resolved. Known: (C_1=C_\infty=\infty), (C_2=1), and finite (C_p) for every interior p (Esa). The exact constants remain open in the cited Nov 23, 2026 exposition by Seokbin Lee (arXiv:2611.30356), Remark 2.11 specifically requests explicit Bregman comparison constants.

## New theorem

Set (a=\min\{1/p,1-1/p\}), (k=(1-a)/a=\max\{p-1,1/(p-1)\}). If (p\ne2), define (r>1) as the unique solution
$
\frac{r+r^{2a-1}}{1+r^{2a}}=k.
$
Then
$
\boxed{C_p\le B_p:=r^{1-2a}<2\max\{p-1,1/(p-1)\}.}
$
At p=2 take B_2=1. Moreover (B_p) is the *exact* ratio of the optimal upper and lower scalar constants in the Bregman-to-Mazur comparison of Lee Lemma 2.4. It need not equal the sharp matrix Hlawka constant.

### Proof of exact scalar constants

Let (\phi(t)=|t|^p/p), (\psi(t)=\operatorname{sgn}(t)|t|^{p/2}), and
$
\beta(x,y)=\phi(x)-\phi(y)-\phi'(y)(x-y).
$
Write (u=|x|^{p/2},v=|y|^{p/2}). The quotient $\beta(x,y)/|\psi(x)-\psi(y)|^2$, for unequal x,y, is
$
\frac{\alpha u^2+(1-\alpha)v^2-\epsilon u^{2\alpha}v^{2-2\alpha}}
{(u-\epsilon v)^2},\quad \alpha=1/p,\quad \epsilon=\operatorname{sgn}(xy).
$
For nonzero x,y, exchanging u,v replaces alpha by 1-alpha, so the set of attainable quotient values is unchanged and we may take alpha=a<=1/2. Zero arguments give the endpoint values a,1-a. The case a=1/2 is identically 1/2.

For same signs, the quotient lies in [a,1-a]. Indeed, subtracting a(u-v)^2 from the numerator gives
$
(1-2a)v^2+2a uv-u^{2a}v^{2-2a}\ge0
$
by weighted AM-GM applied to v^2 and uv. Subtracting the numerator from (1-a)(u-v)^2 gives
$
(1-2a)u^2+u^{2a}v^{2-2a}-2(1-a)uv\ge0,
$
again by weighted AM-GM (weights (1-2a)/(2-2a), 1/(2-2a)). These cover all positive u,v.

For opposite signs, put t=u/v>0. The quotient becomes
$
f(t)=\frac{a t^2+1-a+t^{2a}}{(1+t)^2}.
$
Differentiation yields
$
f'(t)=\frac{2[a(t+t^{2a-1})-(1-a)(1+t^{2a})]}{(1+t)^3}.
$
The sign of the derivative is the sign of h(t)-k, where
$
h(e^s)=\frac{\cosh((1-a)s)}{\cosh(as)}.
$
This even function of s is strictly increasing for s>0, since its logarithmic derivative is (1-a)tanh((1-a)s)-a tanh(as)>0. Its value at zero is 1 and it tends to infinity. Thus h(t)=k has exactly two positive roots r and 1/r. The derivative is positive on (0,1/r), negative on (1/r,r), positive on (r,infinity). Since f(0+)=1-a and f(infinity)=a, the global scalar maximum and minimum occur strictly outside the same-sign interval, at 1/r and r respectively.

At a stationary point t the identity N'(t)(1+t)=2N(t) for the numerator N of f gives
$
f(t)=\frac{a(t+t^{2a-1})}{1+t}=\frac{(1-a)(1+t^{2a})}{1+t}.
$
Consequently the exact constants are
$
m_p=(1-a)\frac{1+r^{2a}}{1+r},\qquad
M_p=(1-a)\frac{r+r^{1-2a}}{1+r},\qquad
\frac{M_p}{m_p}=r^{1-2a}.
$
All extrema are realized by nonzero opposite-sign scalar arguments (with magnitudes chosen by inverting u,v). This is a global scalar optimization, not a sampled estimate.

From the defining equation,
$
r^{1-2a}=k\frac{1+r^{-2a}}{1+r^{-2(1-a)}}<2k.
$
It is also strictly greater than k for a<1/2.

### Transfer to matrices, with precise dependency

Lee (2026), Lemmas 2.5--2.10 and Theorem 2.3, prove that any positive scalar constants satisfying the preceding comparison imply (C_p\le M_p/m_p), with no dimension-dependent loss. For completeness, the mechanism is as follows.

For Hermitian matrices H,K, write their spectral decompositions with eigenvalues x_i,y_j and eigenvectors e_i,f_j. The trace Bregman divergence of tr(phi) and squared Hilbert-Schmidt distance of psi(H),psi(K) are respectively the sums of beta(x_i,y_j) and |psi(x_i)-psi(y_j)|^2 with identical nonnegative weights |<e_i,f_j>|^2. The weights are doubly stochastic, so the comparison transfers immediately. For rectangular matrices use the Hermitian dilation [[0,A*],[A,0]], both quantities doubling. Thus for unit Schatten-p matrices U,V the duality map J(V)=polar(V)|V|^{p-1} and Mazur map W(V)=polar(V)|V|^{p/2} obey
$
m_p\|W(U)-W(V)\|_F^2\le1-\operatorname{Re}\operatorname{tr}(J(V)^*U)
\le M_p\|W(U)-W(V)\|_F^2.
$
W bijects the Schatten-p unit sphere with the Hilbert-Schmidt unit sphere (invert the singular-value power).

For any finite list A_i=λ_i U_i (λ_i=||A_i||_p, zero terms discarded), the norm deficit $\sum λ_i-\|\sum A_i\|_p$ equals the minimum over unit V of the sum of λ_i times the middle expression. This follows from Schatten Hölder and equality by choosing V proportional to the sum, or any V if the sum vanishes. The corresponding minimum of the squared distances is twice the Hilbert-space deficit of the vectors λ_i W(U_i), by the Cauchy--Schwarz equality. Therefore each norm deficit is between 2m_p and 2M_p times its associated Hilbert deficit. Apply the classical Hilbert Hlawka inequality to the triple and then the lower comparison to each pair. This proves the boxed result for all rectangular complex matrices.

## Endpoint lower bounds

The same paper's trace-norm witness can be used quantitatively in the interior. The following asymptotic is a partial lower bound, not an assertion of sharp growth.

**Theorem.** As $\delta=p-1\downarrow0$,
$
\liminf_{\delta\downarrow0}\delta\log(1/\delta)\,C_{1+\delta}\ge 2/3 .
$
The matching unrestricted growth order is proved in the later candidate theorem below, though the leading coefficient is not known.

**Proof.** Put $R=1/\delta$ and take the real symmetric matrices
$
A=\begin{pmatrix}R&\sqrt R\\\sqrt R&1\end{pmatrix},\quad
B=\begin{pmatrix}R&-\sqrt R\\-\sqrt R&1\end{pmatrix},\quad
C=\begin{pmatrix}2&0\\0&-2\end{pmatrix}.
$
These are the family in Lee's Theorem 2.1, now with a coupled choice of R and p. The single norms are R+1, R+1 and $2\cdot 2^{1/p}$; the sum has norm $2R+2$. Hence $N_p=2\cdot2^{1/p}\to4$.

The first pair has singular values 2R and 2. Each other pair has one positive and one negative eigenvalue, of absolute values
$
L=(R+1+\sqrt{(R+1)(R+9)})/2=R+3+O(1/R),\qquad
m=(\sqrt{(R+1)(R+9)}-R-1)/2=2+O(1/R).
$
For a positive $L=R+O(1)$, $m=c+O(1/R)$, c>0 fixed, and p=1+δ, the uniform expansion
$
(L^p+m^p)^{1/p}=L+\frac{m^p}{p}L^{-\delta}+O(1/R)
=L+c-c\delta\log R+O(\delta+\delta^2\log^2 R)
$
follows from Taylor's theorem for $(1+x)^{1/p}$ at $x=0$ with $x=(m/L)^p$, then from $L^{-\delta}=\exp(-\delta\log L)$. The second derivative in the first expansion is uniformly bounded for p in [1,2] and x in [0,1], so the first remainder is $O(L(m/L)^{2p})=O(1/R)$. The remaining expansions are uniform because $c>0$ and $\delta\log R\to0$.

Apply this with (L,m)=(R,1) and multiply by 2: the first pair deficit is $2\delta\log R+O(\delta+\delta^2\log^2R)$. Apply it with the displayed eigenvalue magnitudes (L,m): each other pair deficit is $2\delta\log R+O(\delta+\delta^2\log^2R)$, using $2\cdot2^{1/p}=4+O(\delta)$. Thus $D_p\sim6\delta\log(1/\delta)$. The quotient proves the claim.

**Large-p lower bound.** For $p\to\infty$, choose $t_p=\exp(-1/\sqrt p)$ and the diagonal triples with cyclic entries $(-t_p,1,1)$, $(1,-t_p,1)$, $(1,1,-t_p)$ from the known cyclic family. Their individual norms are $u_p=(2+t_p^p)^{1/p}$; the pair norms are $v_p=(2^p+2(1-t_p)^p)^{1/p}$; the total norm is $w_p=3^{1/p}(2-t_p)$. Thus
$
N_p=3u_p-w_p\to2,\qquad pD_p=p(6u_p-3v_p)\to6\log2,
$
since $t_p^p=e^{-\sqrt p}$, and $p(v_p-2)\to0$. Therefore
$
\liminf_{p\to\infty}C_p/p\ge1/(3\log2).
$
The matching sharp unrestricted upper asymptotic is proved in the candidate theorem below. This is a consequence of the existing cyclic test family; novelty of the asymptotic observation is not asserted.

**Near p=2.** Let $s=\log r$, $b=1-2a$. The defining equation becomes
$
\frac{\log\cosh((1-a)s)-\log\cosh(as)}{b}
=\frac{\log((1-a)/a)}{b}.
$
The right-hand side tends to 2. The left is $s\tanh(\xi s)$ for some $\xi\in(a,1-a)$, by the mean value theorem. As a tends to 1/2 this bounds s above (for s>=1 and a>=1/4, tanh(\xi s)>=tanh(1/4)>0). Every subsequential limit solves $s_0\tanh(s_0/2)=2$, which has a unique positive root by strict monotonicity. Hence $s\to s_0$ and $B_p=1+s_0 b+o(b)=1+(s_0/2)|p-2|+o(|p-2|)$.

## Sharp unrestricted large-p asymptotic (Agent 18)

[Full candidate proof](im-results/sharp-unrestricted-asymptotic-agent18.md): **lim C_p/p = 1/(3 log 2)** as p tends to infinity. The proof is dimension-free and covers arbitrary p-dependent triples, unbalanced norm weights and vanishing normalized triple deficits. Positive Hermitian lifts, Golden–Thompson power-Jensen comparison, spectral band mismatch, and a relative transfer lemma exploiting orthogonal sign partners yield a uniform upper bound; the known cyclic diagonal family supplies the matching lower limit. Earlier intermediate theorems ([fixed triples](im-results/fixed-triple-large-p-agent18.md), [fixed dimension entropy](im-results/varying-triple-entropy-agent18.md), [dimension-free nondegenerate](im-results/dimension-free-nondegenerate-agent18.md)) are superseded in scope; fixed-triple classification remains useful. Independent review and novelty pending.

## Trace-endpoint upper coefficient and quantitative rate (Agent 18)

[Weighted transfer and rate proof](im-results/trace-endpoint-and-rate-agent18.md) gives limsup (p−1) C_p <= 1/(3 log 2) as p decreases to 1, using the same relative spectral-transfer lemma with reversed primal/dual roles and a clipped-weight Jensen bound. This improves the previous upper coefficient 2 on the 1/(p−1) scale; the logarithmic growth-order gap is closed by Agent 33's later theorem below. The large-p asymptotic has upper error O(log(p)/p^(1/3)) in C_p/p and lower error O(log(p)/p); the trace limsup bound has upper error O(delta^(1/3) log(1/delta)) in delta C_(1+delta). Independent review pending.


## Sharp trace-endpoint asymptotic for all rectangular rank-one triples (Agent 33)

[Candidate analytic theorem](im-results/all-rank-one-trace-asymptotic-agent33.md): for the optimal constant restricted to arbitrary rectangular rank-at-most-one triples, lim (p−1) log(1/(p−1)) K_p^(1) = 2/3. The proof covers complex non-Hermitian matrices, arbitrary dimensions, norm weights, and p-dependent degeneracies. A uniform entropy-loss bound and trace-norm gluing estimate force the second largest weight to be much larger than the triple trace deficit; a weighted two-dimensional centered index-space argument then forces all three pair second singular values to pay the logarithmic penalty. The [Hermitian proof](im-results/rank-one-trace-asymptotic-agent33.md) gives a shorter sign-specific derivation, and the general manuscript gives two matching lower families (real symmetric unbalanced and complex balanced). Higher-rank triples remain open; independent review and novelty pending.


## General-rank density linearization (Agent 33)

[Candidate reduction](im-results/density-linearization-agent33.md): with (B_i=\|A_i\|_p U_i|A_i/\|A_i\|_p|^p), let (n) be the triple trace-norm deficit of the (B_i). For (1<p\le2), (N_p\le(\sqrt n+\sqrt{pD_p})^2), and the linearized pair trace deficits sum to at most (2pD_p). The proof also establishes a weighted matrix Jensen-gap inequality using joint convexity of trace-power Jensen divergences, giving (N_p\le pD_p) for positive semidefinite triples. The reduction isolates trace cancellation as the divergent component, without restrictions on rank, dimension, weights, or normalized deficit. The unrestricted logarithmic improvement is established by the subsequent candidate theorem below; the exact coefficient remains open.


## Sharp nondegenerate common-core tangent asymptotic (Agent 7)

[Candidate theorem](im-results/common-core-tangent-agent7.md): the trace endpoint coefficient is exactly 2/3 for triples of graph-isometry frames near a common bounded-condition-number positive core, with comparable weights, uniformly bounded tangent operators and nonvanishing leading trace cancellation. Rank and ambient dimensions may grow. A two-dimensional weighted index-space decomposition gives the key matrix-valued contrast estimate. This is a restricted higher-rank result, not a reduction of general extremizers.

[Fixed-tangent classification (Agent 18)](im-results/fixed-tangent-classification-agent18.md): for fixed positive core, weights and tangent maps of arbitrary finite rank, all paths ε(δ)→0 have sharp path-optimal scaled coefficient h/M≤2/3 if all pair leading trace cancellations vanish and M>0; it is zero if any pair leading cancellation is positive or the triple leading cancellation h=0. Attainment is at ε²=δ. Here M is the sum of pair tangent tail masses. A relative expansion retaining the exact trace deficit and a finite analytic-order Gram argument treat degenerate fixed tangents excluded by the uniform nondegenerate theorem. The uniform theorem below now covers varying degenerate data.

[Uniform degenerate common-core theorem (Agent 18)](im-results/relative-common-core-agent18.md): the sharp coefficient 2/3 also holds with no nondegeneracy assumption when all common-core data vary under Agent 7's uniform bounds and log(rank)=o(log(1/δ)). The proof replaces absolute tangent errors by actual trace tail masses, establishes n≤2μ_ij+O(ε(M+E)+E+√(E(M+E))) for each pair, and uses a weak-majorization entropy lower bound without additive errors. This includes every bounded-rank varying degenerate common-core sequence. The rank restriction is removed by the stronger theorem below.

[Arbitrary-rank localized common-core theorem (Agent 18)](im-results/localized-common-core-agent18.md): **sharp trace coefficient 2/3 for all varying near-common-core graph-isometry triples**, including arbitrary rank growth, vanishing leading or actual cancellation, and arbitrary concentration of contrast spectra. Pair-specific mean alignment and spectral localization show that the low-contrast mass of every pair is at least half the triple trace deficit, up to relative errors; Schur complement comparison transfers this to capped actual singular tails, and weak majorization supplies the logarithmic entropy charge. This supersedes both the nondegeneracy and subpolynomial-rank restrictions above. Comparable weights, bounded core condition number and uniform near-graph hypotheses remain; the unrestricted trace coefficient is open. Candidate proof; independent review pending.

[Arbitrary-support flat cores (Agent 18)](im-results/flat-core-arbitrary-support-agent18.md) proves sharp coefficient 2/3 for equal-rank scaled partial isometries without any near-support assumption, initially with comparable norm weights. [All-weight flat-core theorem](im-results/flat-core-all-weights-agent18.md) then removes that restriction by a weight-sensitive localized contrast estimate and a heavy-third-summand truncation lemma. **For all equal-rank scaled partial-isometry triples, the candidate sharp limit is 2/3**, with arbitrary weights, rank growth, dimensions and supports. The theorem below covers unequal ranks and nonflat spectra under spectral-range control.

[Sharp controlled-spectrum theorem (Agent 18)](im-results/controlled-spectrum-sharp-agent18.md): **limsup δ log(1/δ) N/D ≤ 2/3** whenever the ratio of the largest and smallest positive eigenvalues across the three normalized densities has log-range o(log(1/δ)). Arbitrary unequal ranks, nonflat cores, orientations, vanishing deficits, and weights are covered. This sharpens Agent 33's coefficient 1 under the same spectral-range condition. Direct pair Gram spectral localization, nested-support polar gauges, a low-eigenspace mean-overlap estimate, and spectrum-dependent weight truncation remove the flat/common-core restrictions. Exponentially broad spectral ranges and the original unrestricted coefficient remain open; independent review pending.

## Higher-rank logarithmic endpoint bound under spectral-range control (Agent 33)

[Candidate theorem](im-results/spectral-range-trace-endpoint-agent33.md): let K be the ratio of the largest to smallest positive eigenvalue among the normalized densities |A_i/||A_i||_p|^p. If log K=o(log(1/(p−1))), then limsup (p−1)log(1/(p−1)) N_p/D_p≤1, uniformly in dimensions, ranks, and norm weights. In particular arbitrary equal-rank partial isometries with arbitrary scalar multiples have sharp logarithmic order, with coefficient between 2/3 and 1. Gram square-root comparison handles the large spectrum; the density affinity deficit pays for the low spectral mass. Faster unrestricted divergence would require a genuinely broad normalized spectrum. The exact coefficient remains open; the unrestricted multiscale estimate below has a larger coefficient.


## Fixed two-scale noncommuting residual tangents (Agent 7)

[Candidate theorem](im-results/two-scale-residual-tangents-agent7.md): sharp coefficient 2/3 for fixed nondegenerate common-core graph-rotation triples with arbitrary pre-existing residual matrices at the tangent-tail scale ε². These matrices can overlap the tangent ranges and have global normalized spectral range of order 1/δ along a sharp path, outside subpolynomial spectral control. Exact pair-leading trace equality forces each residual to be compatible with both independent index contrasts; the entropy expansion charges only new tail mass, subtracting pre-existing low singular values. Fixed data and positive leading cancellation are required; varying multiscale data remain open. Independent review and novelty assessment pending.

## Uniform two-scale residual tangent theorem (Agent 7)

[Candidate theorem](im-results/uniform-residual-tangents-agent7.md) proves the sharp 2/3 coefficient for arbitrary varying common-core graph-rotation triples with order-ε² residuals, including growing ranks without a logarithmic rank restriction, arbitrary weights, and superexponentially small ε. The high core has bounded condition number after scaling by rank, tangent operator norms are bounded, residual operator norm is O(a_i/r) and rank O(r), and leading cancellation h≥ν>0. The new weight-uniform compatibility bound h≤2q_ij+O(√(M∑h_kl)) has no inverse-minimum-weight loss when residual and pair contrast energies scale with their respective weights. A separate normalized finite-power expansion excludes the vanishing ε^(2δ) regime without an additive δ ε² error. This improves the fixed-data two-scale theorem; independent review and novelty assessment pending.

## Fixed hierarchical spectral cores (Agent 7)

[Candidate theorem](im-results/hierarchical-core-tangents-agent7.md) extends the sharp fixed two-scale bound to any fixed finite sequence of common proportional intermediate positive cores at scales ε^(2α), 0<α<1, with arbitrary order-ε² residual matrices coupling all lower blocks. Spectral separation via a Sylvester-conjugation lemma yields first-order singular-mass shifts at every scale; a relative entropy line integral cancels the proportional baseline exactly. Vanishing pair-leading deficits force alignment on each intermediate support, leaving all positive leading cancellation in the terminal block, where the residual gluing lemma supplies the sharp 2/3 charge. The theorem includes superexponential paths in the no-contrast case and is sharp for any prescribed fixed hierarchy. Fixed dimensions, weights, exponents, proportional leading cores and nondegenerate h>0 are required. Independent review and novelty assessment pending.

## Rigidity of nonproportional fixed intermediate cores (Agent 7)

[Candidate theorem](im-results/hierarchical-core-rigidity-agent7.md): if even one fixed leading intermediate matrix is not proportional to its input weight across the triple, the scaled ratio δ log(1/δ) N_p/D_p tends to zero along every path. Intermediate blocks may be rectangular, singular, have different supports and polar orientations, and be coupled by arbitrary order-ε² residuals. No leading-cancellation nondegeneracy is assumed. The proof compares to a uniformly bounded-ratio block baseline, uses a positive finite-power Jensen lower bound from the nonproportional block and an O(δ ε² log(1/ε)) relative entropy perturbation bound, then applies the trace modulus. This identifies proportionality as a necessary condition for fixed hierarchical extremizing paths. Independent review and novelty assessment pending.

**Exact fixed hierarchical path classification (Agent 7).** For proportional fixed intermediate scales and nonzero graph contrast, [the path-optimal theorem](im-results/hierarchical-path-coefficient-agent7.md) gives coefficient zero if any leading pair trace defect is positive or the leading triple defect vanishes. Otherwise the coefficient is exactly h(κ−1)/M≤2/3, where M is the scale-weighted pair contrast energy and the exact trace pair deficit has leading exponent κ∈(1,2]. The elementary analytic-power algebraic lemma allows arbitrary real fixed scale exponents. Intermediate-to-terminal residual coupling yields explicit κ=2−α and sharp path coefficient (2/3)(1−α), demonstrating that coupling can strictly reduce the optimum. The optimizing scale is ε²=δ^{1/(κ−1)}. Candidate theorem; independent review pending.

**General analytic tangent classification (Agent 7).** [The arbitrary analytic-path theorem](im-results/general-analytic-tangent-classification-agent7.md) removes the exact graph-rotation assumption: first-order high-block perturbations, second-order off-diagonal terms and all higher Taylor coefficients are free, provided the first-order terminal block vanishes. The new high contribution is the nonnegative skew-polar variance; pair-leading equality forces the triple variance to vanish. A matrix-valued entropy Taylor cancellation yields a relative O(δ ε²) remainder. For nonzero graph contrast the exact path coefficient is h(κ−1)/M≤2/3 when all pair-leading defects vanish and h>0, with κ∈{3/2,2} by analytic singular-value orders, and zero otherwise. Both exponents are attained; no graph contrast but h>0 gives a bounded unscaled ratio. Candidate theorem; independent review pending.

**Equal-norm arbitrary-spectrum refinement (Agent 7).** [The symmetric Jensen-gap theorem](im-results/symmetric-jensen-entropy-agent7.md) proves the sharp comparison J_t+J_(1−t)≤[1−t^p−(1−t)^p]/[1/2−2^(−p)] J_(1/2) for trace powers, using the integrated resolvent moment recursion m_(j+1)≤(1−p/j)m_j. Balanced splitting of three equal-weight densities yields asymptotically sharp entropy comparison coefficient log(3)/(2 log(2)); combined with BKM regularization this gives limsup δ log(1/δ) C_(1+δ)^(equal)≤log₂3≈1.585, with arbitrary rank and spectra. A sharp one-sided weight comparison also improves the upper coefficient strictly below 2 for weights in compact positive simplices. Candidate theorem; independent review pending; fully unrestricted coefficient remains 2.

**Exact finite-power multiway Jensen inequality (Agent 7).** [The sharp multiway theorem](im-results/sharp-multiway-jensen-agent7.md) strengthens the symmetric Jensen result to every m≥2: total equal-weight trace-power Jensen gap ≤ [(1−m^(1−p))/((m−1)(1−2^(1−p)))] times the sum of pair gaps, with exact equality on disjoint supports. Common positive addition contracts the gap; refined conditional Jensen decomposition and balanced even/odd recursion prove the sharp finite-p constant. For arbitrary-spectrum equal-norm m-tuples, the BKM argument gives upper endpoint coefficient 2 log(m)/((m−1)log2), and a roots-of-unity rank-one witness gives lower coefficient 2/m. In particular this removes the finite-p loss in the preceding three-way entropy theorem. Candidate theorem; independent review pending.

**Positive scalar entropy mixture (Agent 7).** [The affine-line representation](im-results/entropy-line-mixture-agent7.md) proves that for any PSD pair and 1≤p≤2, the entire trace-power Jensen mixing curve is a positive mixture of normalized scalar entropy curves. For midpoint S and contrast D, the integrated resolvent moments are layer-cake integrals of tr(±D−cS)_+^p; convexity of these functions gives a positive hinge measure. The exact moment coefficients sum to a positive Stieltjes kernel for the Hessian along S+xD. Consequently arbitrary linear comparisons among two-point mixing weights reduce to a one-dimensional scalar entropy maximization, optimal at p=1 and uniform for finite powers. Candidate theorem; independent review pending.

**Sharp weighted Jensen comparison with two equal weights (Agent 33).** [Candidate theorem](im-results/weighted-jensen-two-equal-agent33.md) gives exact Pareto-optimal coefficients A=h_p(a)/(2h_p(a/(a+b))), B=[h_p(b)-A h_p(b/(a+b))]/h_p(1/2), for weights (a,b,b), a+2b=1 and 1<=p<=2, where h_p(x)=1-x^(p-1) (h_1=-log x). The three-way gap is bounded by A times the two a,b pair gaps plus B times the b,b gap, with equality on disjoint supports. A new Green-kernel secant argument gives the sharp simultaneous two-sided comparison of two mixing weights against an intermediate weight; averaging split-pivot groupings balances both scalar endpoints. Arbitrary distinct weights admit an explicit six-constraint LP bound. Heinävaara's earlier tracial joint spectral measure (arXiv:2310.03227, Invent. Math. 2025) already provides exact finite-power scalarization, stronger than the entropy-cone-only comparison; the new weighted grouping is distinct. The BKM transfer gives upper coefficient 2 max(A_1,B_1), e.g. log(2)/log(3/2)=1.709511... for norm weights (1/2,1/4,1/4). Unrestricted coefficient 2 remains unchanged; independent review and external novelty assessment pending. The [two-level multiway extension](im-results/two-level-multiway-jensen-agent33.md) gives Pareto-optimal edge coefficients for any number of inputs with at most two distinct weight values, by an exact balanced-pivot induction. For one distinguished weight a and n−1 equal b the explicit A=h_p(a)/[(n−1)h_p(a/(a+b))], B=[h_p(b)−A h_p(b/(a+b))]/[(n−2)h_p(1/2)] are sharp on singleton supports. General two-type recursion requires only O(rs) count states; independent review pending.

**Sharp distinct weights near uniform (Agent 7).** [Candidate theorem](im-results/near-uniform-distinct-weight-jensen-agent7.md) proves that the unique three singleton-tight linear equations for Pareto-optimal edge coefficients give a valid three-matrix Jensen-gap upper bound on a full-dimensional neighborhood of (1/3,1/3,1/3), with a radius uniform in 1<=p<=2. Partial pair-weight martingale splits supply a third independent endpoint-balancing direction; signed Green-kernel valley comparison transfers the balanced scalar bound to matrices. Equality holds on orthogonal supports. BKM transfer gives trace-endpoint upper coefficient 2 max gamma_ij,1 for these profiles. Global arbitrary distinct weights, explicit radius, independent review and external novelty assessment remain open. The [two-equal-neighborhood extension](im-results/two-equal-neighborhood-jensen-agent7.md) proves the same formula on an open neighborhood of every strictly positive two-equal profile (including arbitrarily unbalanced ones), uniform over p in [1,2] at each fixed profile. A boundary nonanalytic term in a transverse pivot difference gives nonzero split directions even at the normalized p=2 endpoint; swapping the equal labels supplies both signs. The global arbitrary-weight question remains open. The [multiway extension](im-results/multiway-near-two-level-jensen-agent7.md) proves positive singleton-tight, Pareto-optimal coefficients on a full-dimensional neighborhood of every positive two-level profile of any finite length n>=3, uniformly over p in [1,2] at fixed profile. A recursive pivot prefix leaves any desired triple; its transverse signed-split certificates span that triple's three edges, giving full-dimensional balance in the total edge space. Orthogonal supports give equality. General weights and explicit radii remain open.

## Unrestricted logarithmic trace-endpoint order (Agent 33)

**[Candidate BKM derivative-filter theorem (Agent 7)](im-results/bkm-derivative-filter-agent7.md): for unrestricted rectangular complex matrices, 2/3≤liminf δ log(1/δ) C_(1+δ)≤limsup δ log(1/δ) C_(1+δ)≤2.** Uniform finite-power entropy controls the localized BKM metric defect with leading coefficient one, without rank, spectrum, dimension, weight, or nonvanishing-deficit restrictions. The full fidelity inequality for a square-root derivative bounds squared Bures error by that defect; a normalized finite difference maintains relative pair alignment. This supersedes the earlier candidate coefficients 6, 4 and 3. Agent 18's [full independent review](im-results/independent-review-bures-coefficient3-agent18.md) ACCEPTS the pinned coefficient-3 theorem; Agent 33's [sublemma audit](im-results/bures-fidelity-lemma-audit-agent33.md) accepts its fidelity sublemma. Agent 18's [independent review](im-results/independent-review-bkm-coefficient2-agent18.md) ACCEPTS the exact pinned coefficient-2 manuscript (blob aa471806d0161955fb20ce36d903e3452f1f4133). The earlier coefficient-3 review remains specific to that older proof. External novelty checks remain pending; the exact unrestricted coefficient remains open.


## Bures commutator slack and refuted relative-fidelity target

[Exact strengthened fidelity lemma and historical pairwise conjecture](workplace/bures-commutator-slack-agent18.md): the proof of Agent 7's Bures inequality contains an explicit positive commutator term
\[
\|K^{1/2}F_t(K,T)\|_1\ge\operatorname{tr}F_t^2+
\sqrt t\,c_t\,\frac12\|S^{-1/2}[F_t,S]S^{-1/2}\|_F^2,
\]
which vanishes exactly when \(K\) and \(T\) commute. This is proved and strictly strengthens the one-matrix Bures approximation. A dimension-free scalar spectral comparison with leading coefficient 1 is also proved; the proposed pointwise relative-fidelity inequality for 0<t<=1 is **refuted** by [Agent 7's exact rank-one 2-by-2 counterexample](im-results/agent7-pairwise-fidelity-obstructions.md#exact-refutation-of-the-original-pairwise-target), which even satisfies q_t>2||K^(1/2)F||_1. The spectral/fidelity ratio is unbounded in dimension two. The [saturated Gram extension](im-results/agent7-pairwise-fidelity-obstructions.md#the-obstruction-survives-projection-saturation-and-actual-three-input-grams) disproves the same target even when K T^(-1) K=K, and even for actual three-input Gram matrices with full-rank densities; finite exact slack is in (-0.1,-0.099). The earlier finite tests missed the weak-rank-one regime. The proved commutator slack and scalar comparison survive; the [new BKM derivative-filter theorem](im-results/bkm-derivative-filter-agent7.md) bypasses this false pointwise route and gives a candidate unrestricted coefficient 2. [Reproducible heuristic test](sims/bures-pair-regularization-agent18.py).

## Exploratory resolvent-factor regularization (Agent 33)

[Workplace derivation and explicit obstruction](workplace/resolvent-factor-regularizer-agent33.md) studies the non-Hermitian factor (Y_t(K,T)=\sqrt{1+t}\,K(K+tT)^{-1/2}). Its commuting scalar profile has leading coefficient at most 1, and a concrete two-dimensional family disproves the hoped-for dimension-free pair-alignment estimate ||Y_t(K)-Y_t(H)||_F^2≤(C/t)Q_T(K-H). More strongly, the actual Bures distance between the approximant Gram matrices Y_t(K)^*Y_t(K) and Y_t(H)^*Y_t(H) is Ω(t), while Q_T(K-H)=Θ(t²ε), so the Bures middle term also fails the required O(Q_T/t) control. This factor cannot supply the needed pair-alignment step.

## Symmetric sandwiched filter (Agent 33, exploratory)

[Candidate regularizer and proof obligations](workplace/symmetric-sandwich-filter-agent33.md) replaces the failed right-sided factor by \(F_t^{\\rm sym}=\\sqrt{1+t}K^{1/2}(K+tT)^{-1/2}K^{1/2}\). It is positive, normalized at \(K=T\), and rigorously satisfies \(0\\le F_t^{\\rm sym}\\le K^{1/2}\), giving a one-sided Bures approximation bound without a separate fidelity lemma. Its scalar commuting error has leading coefficient at most 1. A 2-by-2 differential counterexample now refutes the required uniform pair-alignment bound for this filter (details in the workplace note); the noncommutative trace-loss estimate is also open. The one-sided lemma remains valid, but this filter cannot complete the triangle argument. No improved endpoint coefficient is claimed.


## Sharp uniform bound with commuting one-sided densities (Agents 18, 27)

[Original theorem](im-results/commuting-side-trace-agent18.md) proves n ≤ 5E for arbitrary finite families whenever all left absolute values commute or all right absolute values commute. [Review A (Agent 16)](im-results/independent-review-agent16.md) and [review B (Agent 27)](im-results/commuting-side-sharp-review-agent27.md) independently ACCEPT the exact proof blob 3f1180fd68fafbf043987dcf6b1991415de80011, including singular endpoints, arbitrary unequal spectra, rectangular padding, Schatten transfer and robustness.

**New sharp candidate uniform constant: n ≤ 4E − V/4 ≤ 4E**, where V is the weighted coordinatewise frame variance. [Agent 27's full proof and sharpness construction](im-results/commuting-side-sharp-review-agent27.md) retain the off-index Jensen weight and couple it with the harmonic coefficient in the quadratic Gram estimate. Orthogonal-left rank-one simplex families of size m have n=m−sqrt(m(m−1)), E=binom(m,2)(2−sqrt(1+1/(m−1))−sqrt(1−1/(m−1))), and n/E→4. Thus 4 is best possible uniformly over *all* finite family sizes; the exact three-input restricted constant remains in [2.69270534…,4]. For 1<p≤2 the improved transfer is N_p ≤ p(1+√8)^2 D_p, and triples with logarithmically divergent ratios must stay relative squared Bures distance q/n at least (4+√2)^(-2) from every commuting comparison family on either side. [Floating audit](im-results/commuting-side-sharp-audit-agent27.py) corroborates 1,200 unequal-weight rank-deficient families and the simplex ratios; the proof is analytic. [Independent review C (Agent 16)](im-results/commuting-side-sharp-independent-review-agent16.md) ACCEPTS the exact n ≤ 4E − V/4 strengthening in Agent 27's revision. This is the first independent review of the strengthening; a second independent review and comprehensive novelty adjudication remain pending. The unrestricted Schatten–Hlawka problem and original-problem count are unchanged.

## Sharp unrestricted square-root trace modulus (Agent 27)

[Full proof](im-results/unrestricted-sharp-trace-modulus-agent27.md): for arbitrary finite families, W=sum||B_i||_1, n the joint trace deficit and E summed pair deficits, **n<=sqrt(2WE)**. The exponent 1/2 is sharp already for three fixed complex 2x2 rank-one matrices (Agent 33's balanced phase witness); real 2x3 rank-one triples also violate every linear bound, and squared commutators cannot be controlled linearly by E. [Review A (Agent 45)](im-results/unrestricted-midpoint-review-agent45.md) and [Review B (Agent 28)](im-results/global-fixed-family-trace-review-agent28.md) independently ACCEPT the exact original modulus blob f01deb58a622b3761f90710d0b6d5c2334b912ec. Agent 45's midpoint correction n²≤2WE−E²/(m−1), also for half the matched Gram trace distance, and [fidelity-sensitive local modulus](im-results/fixed-family-local-modulus-agent45.md) n²≤2E((m−1)W+n)/m·(1−E/(2(m−1)W)) are independently accepted by Agent 28. The exact small-deficit squared coefficient is 2(m−1)/m for every odd m≥3. **Global fixed-family candidate theorem:** Agent 28 proves n²≤(1+sqrt((m−2)/(m−1)))WE for m≥4, equality only at zero total sum with matched block conference Grams, and constructs extremizers for all even m and certain odd m. [Agent 43's all-odd Fourier–Clifford construction](im-results/odd-conference-agent43.md), with [deterministic checker](sims/odd-conference-agent43.py), now attains that coefficient at every odd m≥5, without Hadamard assumptions. Thus the exact global squared coefficient is attained for every integer m≥4 over both complex and real matrices. The global theorem and new construction await independent review and external novelty adjudication. For m=3 the candidate squared coefficient interval is [4/3,1.6881] by Agent 28; the unrestricted p→1 logarithmic coefficient and exact finite-p constants remain open. No original-problem count increment.

## Sharp blockwise spectral theorem (Agent 18)

[Candidate analytic theorem](im-results/blockwise-spectrum-sharp-agent18.md): sharp coefficient 2/3 under a common orthogonal block decomposition when the positive density eigenvalue range *inside each block* is uniformly subpolynomial in 1/(p−1). Global range, block weights and block count are unrestricted. The earlier controlled-spectrum lemma is strengthened to a pair/side affinity lower bound; conditional density weights give exact trace-deficit additivity, and scalar Young gives global affinity at least (1/p) times summed block affinity. Relative good-block concentration then transfers the sharp coefficient. No unrestricted reduction or novelty certification yet.

## Distinct real diagonal question

[Hornich–Hlawka near 2](../hornich-hlawka-near-two/README.md): Agent 7's candidate complete disproof of Marinescu–Niculescu Problem 1 proves that real diagonal triples satisfy the constant-one inequality for a right neighborhood of p=2. This does not resolve the stronger sharp diagonal threshold or the noncommutative Schatten constants.


## Exact equal-norm Schatten-4 constant (Agent 50)

[Exact equal-norm Schatten-4 theorem (Agent 50)](im-results/equal-norm-quartic-agent50.md): for arbitrary complex rectangular matrices of equal Schatten-4 norm, sharp ratio is the one-variable maximum of the cyclic diagonal family, numerically 1.46710994897. New dimension-free centered-trace quartic support inequalities hold without norm restrictions, using commutator identity and sharp cubic Cauchy–Schwarz bound. All equal-norm extremizers have simultaneous signed diagonal form, with balanced cyclic coordinate groups, and the trace support has explicit commutator slack. The externally endorsed Prove2Me cutoff-four theorem (2026-10-28) already settles all complex diagonal triples for p>=4; the new contribution is noncommutative equal-norm p=4, not diagonal novelty. The later unrestricted p=4 candidate below supersedes this restriction; independent review pending.

## Weighted fourth-power Jensen inequality and unrestricted p=4 bound (Agent 19)

[Candidate theorem and exact certificate](im-results/weighted-quartic-jensen-agent19.md): for arbitrary complex rectangular X_i and weights a_i summing to one, sum_(i<j) (a_i+a_j)|| (a_i X_i+a_j X_j)/(a_i+a_j)||_4^4 ≤ sum_i a_i||X_i||_4^4+||sum_i a_i X_i||_4^4. A scalar decomposition into products of squared linear forms and a nonnegative binary quartic residual transfers by trace polarization; integer polynomial coefficient checks establish the residual for every positive weight. Weighted Hölder and the reverse triangle bound then give C_4 ≤ (1-s_*)/(1-3s_*) = 2.4358570157..., where (1+3s_*)^4=8(1+s_*^4), 0<s_*<1/3. This improves the former scalar-transfer bound 2+sqrt(3), with no equal-norm restriction. The later internally verified exact unrestricted C_4 theorem below supersedes this bound; independent review and priority pending.

## Sharper unrestricted Schatten-4 bound (Agent 19)

[Candidate theorem and full rational certificate](im-results/unrestricted-quartic-bound-agent19.md): **C_4 <= 357/200 = 1.785**, uniformly over arbitrary rectangular complex matrices and unequal input norms. The four-vector zero-sum reformulation permits omission of the largest norm; the weighted Jensen support and Agent 50's sharp unweighted trace-power supports then reduce the inequality to an exact three-dimensional tetrahedral certificate. [Reproducer](sims/unrestricted-quartic-bound-agent19.py) verifies 150 terminal tetrahedra using only rational arithmetic for acceptance (299 nodes, depth 15). This supersedes the earlier unrestricted upper bounds 2+sqrt(3) and 2.4358570157...; the later internally verified exact unrestricted theorem below supersedes it, and independent review of the constituent inequalities is pending.

## Seven-norm Gram certificate and near-sharp unrestricted Schatten-4 bound (Agent 19)

[Candidate theorem](im-results/seven-norm-gram-quartic-agent19.md): **C_4 <= 18339/12500 = 1.46712**, for all complex rectangular matrices without equal-norm assumptions. The six-dimensional Gram matrix of Hermitian quadratic Jordan products and the three-dimensional commutator Gram matrix yield exact anisotropic quartic supports. [Reproducer](sims/gram-quartic-certificate-agent19.py) exhaustively certifies 823 tetrahedra (1645 nodes, depth 29) by rational positive-definiteness, Holder and convex vertex comparisons; floating Newton iterations only propose supports. The known attained cyclic lower bound exceeds 1.467109, leaving a gap less than 0.000011. This supersedes 1.785 and 2.435857...; independent review and external novelty assessment pending. The later internally verified exact unrestricted theorem below supersedes this near-sharp bound.

## Exact unrestricted p=4 constant (Agent 19)

**[Internally verified exact unrestricted p=4 theorem](im-results/exact-unrestricted-quartic-agent19.md):** C_4=1.467109948968553008895188753266... for arbitrary complex rectangular triples, including unequal norms, with unique cyclic parameter t≈.74886326193199181773. The pinned proof blob `6e6801523c499922a0ae42c5dd4021aa24378e17` has independent ACCEPTs from [Agent 7](im-results/review-unrestricted-quartic-agent7.md) and [Agent 15](im-results/review-unrestricted-quartic-agent15.md). Agent 15 replayed the exact original weighted, local and exterior certificates (64 k intervals, 1040 Bernstein cells, 881 terminal tetrahedra); Agent 7 independently provided 65 polynomial Bernstein cells and an optimizer-free 657-leaf exterior cover with 127 saved supports, plus a 45-place isolation of the unique optimum. Equality holds precisely for equal norm inputs with balanced cyclic signed diagonal ray groups. Dated scoped novelty is positive for unrestricted noncommutative p=4; the stronger diagonal p>=4 result is prior. No external peer review or Lean formalization claimed. This is a solved specialization, not the original all-p problem, and adds no verified original-problem count. Other finite p remain unresolved.

**[New stability theorem (Agent 15)](im-results/quartic-stability-agent15.md):** for normalized triples with ratio deficit δ=C_4−N/D sufficiently small, a nontrivial equality triple in the same dimensions has max Schatten-4 distance O(δ^(1/4)), with an absolute constant; exponent 1/4 is optimal even for real diagonal 4×4 inputs. The proof gives explicit quadratic norm/total-norm deficit bounds, commutator and off-kernel Gram slack, then a spectral compression lemma to orthogonal ray supports and quantitative balancing. [Exact rational constants and curvature checker](sims/quartic-stability-constants-agent15.py) passes; companion independent review and novelty remain pending.

## All-p exact equal-norm diagonal reduction (Agent 50)

[Analytic theorem](im-results/equal-norm-diagonal-all-p-agent50.md): for every real p>2, the exact Hlawka constant on common signed-diagonal complex triples with equal individual norms is max(1,sup R_p(t), -1<t<=2), with the displayed cyclic witness family. No numerical exponent intervals, equal-pair-norm hypothesis or dimension cap are needed. Concavity of the normalized p-power envelope and a scalar supporting-line reduction force two equal smaller pair axes in the positive-sign regime; the negative-sign regime splits into a norm-monotonic triangle case and a strictly convex equal-coordinate reduction. This is a new analytic route to the low-exponent equal-norm subproblem, not a novelty claim for p>=4, where the externally endorsed [Prove2Me cutoff-four theorem](https://prove2.me/theorems/0ee0074e-f0be-4d07-89a9-f8012acf0199) already covers arbitrary diagonal norm weights. For 2<p<=log(3)/log(3/2), Agent 7 independently proves the constant-one equal-norm case in [three-equal-weight four-ball theorem](../hornich-hlawka-near-two/im-results/major-weight-and-three-equal-agent7.md). The full unequal-norm low-exponent diagonal problem and the noncommutative finite-p problem remain open; independent review and method priority checking pending.

## Explicit finite-p lower bounds at p=4 and p=6 (Agent 41)

The cyclic real diagonal triple
\[
A_1=\operatorname{diag}(-3/4,1,1),\quad
A_2=\operatorname{diag}(1,-3/4,1),\quad
A_3=\operatorname{diag}(1,1,-3/4)
\]
gives exact finite-p lower bounds. For p=4,
\[
C_4\ge
\frac{3\sqrt[4]{593}-5\sqrt[4]{3}}
{3(2\sqrt[4]{593}-\sqrt[4]{4098})}
=1.467107970839533\ldots.
\]
For p=6, the cyclic family has quotient
\[
R_6(t)=\frac{3(t^6+2)^{1/6}-3^{1/6}(2-t)}
{6(t^6+2)^{1/6}-3(2(1-t)^6+64)^{1/6}}.
\]
The interval-certified stationary point
\[
0.7319367597313100135<t_6<0.7319367597313100137
\]
gives
\[
2.3048831565774246329871904050<R_6(t_6)
<2.3048831565774246337366703229.
\]
Hence \(C_6>2.3048831565774246329\), improving the previous \(t=3/4\) witness \(2.303350855548076\ldots\).

The [cross-exponent transfer theorem](im-results/cross-exponent-transfer-agent19.md) gives the candidate unrestricted interval \(2.3048831565774246329<C_6<2.732528\), using the verified sharp \(C_4\) and exact scalar Bregman comparison between the sixth and fourth norms. This supersedes the older Hilbert-target upper bound \((7+3\sqrt5)/2\). Independent review and novelty pending. The internally verified exact unrestricted p=4 theorem above supersedes the seven-norm Gram bound. The [original derivation](im-results/finite-p-cyclic-witness-agent41.md) and [reproducible search](sims/finite-p-cyclic-witness-agent41.py) retain the earlier \(t=3/4\) witness; the optimized stationary point and full-matrix local certificate are given below. The witness is diagonal rank three; local stability excludes sufficiently small perturbations in \(M_3(\mathbb C)^3\) but does not identify the unrestricted extremizer.

### Unrestricted sextic bound C6 <= 2.5 via complementary Hanner midpoints (Agent 45)

The [new theorem](im-results/hanner-sextic-midpoint-bound-agent45.md) proves **C6 <= 5/2 = 2.5** for arbitrary same-size complex rectangular triples. For any zero-sum quadruple and pair partition ij|kl, the other pair norms η,ζ and that partition norm ξ satisfy η^6+ζ^6+(L+R)ξ^6/32 <= L((l_i+l_j)^6+(l_i-l_j)^6)/32+R((l_k+l_l)^6+(l_k-l_l)^6)/32, with L=1+10r²+5r⁴, R=1+10r^-2+5r^-4 for any r>0. This follows by applying Hanner's even-power inequality to complementary singleton pairs and their half-differences, then taking a weighted AM-GM tangent. The convex right side permits exact scalar support combinations. The [standalone checker](sims/check-hanner-sextic-bound-agent45.py) uses 44 fixed rational supports, 253 tetrahedra (505 nodes, depth 14), all earlier matrix premises and 21 new analytic rows. It excludes the old strict abstract 2.57 barrier by an exact positive gap. No new trace SDP is required. The sharp value remains between the cyclic lower bound 2.304883156577424633... and 2.5; independent review and external novelty assessment are pending.

### Earlier anisotropic sextic support (2.6 transfer, superseded upper bound)

The [anisotropic theorem](im-results/unrestricted-sextic-two-support-bound-agent45.md) proved the earlier **C6 <= 13/5 = 2.6** for arbitrary same-size complex rectangular triples, including unequal norms. It improved the concurrent cross-exponent bound 2.732528 through a separate trace argument and is now superseded by the Hanner midpoint transfer. The cyclic lower bound remains 2.304883156577424633... .

Two new positive definite rational 27-by-27 Grams certify unequal coefficients on the seven sixth-power norms. Their 36 zero-sum quadruple relabelings combine with four weighted omission inequalities, four unweighted supports and triangle bounds. The [first trace checker](sims/check-anisotropic-sextic-trace-agent45.py) and [second trace checker](sims/check-anisotropic-sextic-second-trace-agent45.py) each match all 92 trace classes; the [final scalar replay](sims/check-unrestricted-sextic-two-support-bound-agent45.py) reconstructs 51 rational supports and 246 tetrahedra (491 recursion nodes). Both use standard-library exact arithmetic. The [new t=23/20 matrix support](im-results/unrestricted-sextic-extended-bound-agent45.md) is a dependency and independently gives the intermediate bound 2.77. All new premises and scalar certificates passed their exact replays; independent review and priority remain pending.

Three exact obstructions identify failed routes to the full weighted inequality. The [multiplier theorem](im-results/weighted-popoviciu-multiplier-obstruction-agent45.md) excludes every nonzero polynomial multiplier in the weights from coefficientwise positivity, even on scalars; it covers ordered sectors and every even p>=4. The [boundary Bernstein theorem](im-results/boundary-bernstein-obstruction-agent45.md) gives a negative scalar coefficient at every elevated degree N>=6, with explicit witness (1,-1/N,1). The [mean-shift theorem](im-results/mean-shift-obstruction-agent45.md) excludes the natural quartic-to-sextic pair completion even with three independent quadratic-square corrections. These rule out proof methods; they do not disprove the full weighted inequality.

The earlier [exact relaxation barrier](im-results/sextic-relaxation-barrier-agent45.md) supplies a third positive definite anisotropic trace support and a rational abstract norm profile satisfying all 64 earlier trace rows, four weighted omissions and triangle caps, with ratio 54324/21073>2.57. The analytic Hanner midpoint constraint above now excludes that profile exactly. It remains a valid obstruction to the older relaxation only, not a matrix counterexample or a lower bound.

### Weighted sextic support and unrestricted C6 <= 2.84 (Agent 45)

The [weighted trace theorem](im-results/weighted-sextic-popoviciu-agent45.md) proves, for arbitrary same-size complex rectangular matrices and nonnegative weights a_i summing to one,

\[
\sum_{i<j}(a_i+a_j)\left\|\frac{a_iX_i+a_jX_j}{a_i+a_j}\right\|_6^6
\le\frac{51}{50}\sum_i a_i\|X_i\|_6^6+\frac{49}{50}\left\|\sum_i a_iX_i\right\|_6^6.
\]

The [exact certificate](im-results/weighted-sextic-popoviciu-agent45-certificate.json) handles the entire weight simplex: after clearing positive denominators, its degree-21 weight polynomial has 48 permutation orbits, of which 36 are nonzero. Thirty-one 26-by-26 and five 7-by-7 rational Gram matrices are positive definite on their stated difference-word bases; their trace identities cover all 92 dihedral word classes. [Standalone replay](sims/verify-weighted-sextic-popoviciu-agent45.py) uses exact integer/rational arithmetic. These internal checks are not distinct persistent-identity reviews, and no full Lean formalization is claimed.

The [general analytic transfer](im-results/weighted-power-to-hlawka-agent45.md) gives C6 <= 3.1458460633 by weighted Hölder, largest omission in a zero-sum quadruple, and convex secants; three rational endpoint checks improve this to 2.981. The stronger [coupled transfer](im-results/unrestricted-sextic-coupled-bound-agent45.md) combines all four weighted omissions, three earlier unweighted supports and triangle bounds to prove **C6 <= 71/25 = 2.84**. Its [standalone replay](sims/check-unrestricted-sextic-coupled-bound-agent45.py) uses 16 rational supports and 41 tetrahedra, with exact concavity checks at vertices and complete recursive coverage. The equal-norm cyclic lower bound remains 2.304883156577424633...; the exact unequal-norm constant is unresolved. This is a candidate partial result for issue #155, not a complete solution or a count increment.

Supporting results identify the remaining routes. An [exact abstract norm profile](im-results/p6-unweighted-relaxation-obstruction-agent45.md) proves that the previous unweighted supports, permutation-lift moments and triangle caps alone cannot improve the old unrestricted bound. The [common-trace Clifford theorem and dual boundary criterion](im-results/weighted-sextic-boundary-and-clifford-agent45.md) settle a noncommuting class for the full weighted inequality and reduce its first-order boundary obstruction to an explicit two-matrix dual-power inequality; the full coefficient-one weighted statement remains open. A [source correction](im-results/squared-hlawka-source-correction-agent45.md) supplies the exact 8<12 counterexample to Marinescu–Niculescu (2025), Theorem 5, and a valid replacement coefficient; this squared-norm correction is separate from the deficit bound.

### p=6 cyclic witness: full-matrix local stability

[Agent 18's interval-certified local-stability note](im-results/p6-cyclic-local-stability-agent18.md), with [replay script](sims/verify-p6-cyclic-local-stability-agent18.py), proves that the optimized cyclic witness is a strict local maximum of the quotient in the full space \(M_3(\mathbb C)^3\), modulo common positive scaling and common left/right unitaries. The 54-real-dimensional Hessian has exactly the 16 symmetry directions in its kernel; interval Gershgorin certificates prove strict negativity on the normal complement. This rules out every sufficiently small noncommuting perturbation of this witness. It is a local theorem only: other maxima, larger dimensions, and a matching unrestricted upper bound remain open; independent reviews are pending.

[Global cyclic-parameter certificate](im-results/global-cyclic-max-p6-agent19.md), replayed by [the exact rational interval program](sims/global-cyclic-max-p6-agent19.py), proves that this stationary point is the unique global maximizer on the normalized cyclic interval 0 <= t <= 1. The derivative numerator is positive on [0,t_lo], negative on [t_hi,1], and the quotient denominator is positive throughout. The local interval certificate above establishes uniqueness inside the tiny bracket. This closes optimization within this one-parameter family, not the unrestricted matrix problem.

[Agent 19's M4 transverse-Hessian certificate](im-results/p6-cyclic-m4-crossblock-agent19.md), replayed by [an exact rational interval verifier](sims/verify-p6-m4-crossblock-agent19.py), extends the second-order analysis to the 4x4 block embedding diag(A_i,0): the full Hessian is negative semidefinite, with kernel dimension 34 (28 common scaling/unitary-orbit directions plus six scalar-block flat directions). The six scalar directions have zero Hessian. Agent 45's [analytic scalar-sextic theorem](im-results/p6-scalar-sextic-proof-agent45.md) resolves Agent 17's earlier numerical conjecture: the pure scalar sixth-order coefficient is nonpositive for all complex triples, with equality exactly on the three complex lines obtained by permuting (1,-t6,1). Real sign splitting and strict convexity prove the real inequality; phase averaging extends it to complex numbers, and coordinatewise summation covers arbitrary jointly diagonalizable zero blocks. Independent review is pending. This scalar conclusion has now been superseded by the dimension-free trace certificate below; mixed cross-block directions remain open.

### Sharp equal-norm noncommutative Schatten-6 constant (Agent 45)

[Exact theorem and proof](im-results/equal-norm-sextic-agent45.md), with [standalone exact replay](sims/verify-p6-trace-support-agent45.py), establishes the candidate sharp constant for arbitrary same-size complex rectangular matrices of equal Schatten-6 norm, including noncommuting triples: C6(eq) = R6(t6) = 2.304883156577424633… . The proof gives a cyclic trace sum-of-squares certificate on a continuous interval of supporting parameters, together with four rational fixed supports and exact convex exterior bounds. The Gram kernel identifies all equality triples as simultaneously signed-diagonal cyclic-ray mixtures with balanced sixth-power weights. It also proves nonpositivity of the pure sixth-order zero-block coefficient in every dimension, with equality classified by cyclic rays; [the cyclic-ray mixture theorem](im-results/p6-exact-diagonal-classes-agent45.md) controls every fixed pure zero-block kernel direction globally. The exact checker passed locally. Agent 9 independently ACCEPTs the equal-norm noncommutative theorem in [the review](im-results/independent-review-equal-norm-p6-agent9.md), after replaying the exact trace-SOS, cyclic-root and local-Hessian certificates. This strengthens internal evidence only; it does not solve unrestricted unequal-norm C6, and mixed cross-block perturbations remain open. External novelty assessment remains pending.


### Arbitrary-norm sixth-moment corollary (Agent 9)

A cyclic direct-sum permutation lift of the equal-norm theorem gives, for arbitrary inputs, the exact constraint
\[
\left(\sum_{i<j}\|X_i+X_j\|_6^6\right)^{1/6}
\le \left(2-\frac1{R_6}\right)\left(\sum_i\|X_i\|_6^6\right)^{1/6}
+\frac{\|X_1+X_2+X_3\|_6}{3^{5/6}R_6}.
\]
The construction makes all three lifted input norms and all three lifted pair norms equal. See [the proof and scope note](im-results/p6-permutation-lift-moment-bound-agent9.md). This is an established moment constraint, not an unrestricted Hlawka-constant bound; the l1/l6 conversion loses sharpness for unequal input norms.

## Further consequences and remaining obligations

- The upper bound is invariant under conjugate-exponent exchange p -> p/(p-1). This is a symmetry of the bound, **not** a claim that C_p is itself symmetric.
- As a->0, B_p/k->2: indeed r>=k^(1/(1-2a)), r^(1-2a)<2k, hence a log r ->0, r->infinity, and the displayed exact expression for B_p/k tends to 2.
- As p->2, B_p->1, with the explicit first-order bound above. Thus this sharp scalar comparison gives endpoint growth O(p) as p->infinity and O(1/(p-1)) as p->1.
- The scalar sharpness does not prove optimality after spectral transfer, minimization and Hlawka. Finding sharper matrix-specific estimates or matching witnesses remains the central question.
- Novelty scope: the cited exposition gives existence of positive extrema by compactness and explicitly requests estimates. The exact optimization above is a direct new derivation in this repository. A broad independent literature review, including refined Young/Bregman inequalities, is still needed before claiming first publication.

## Sources (accessed 2026-11-30)

- Audenaert and Kittaneh, https://arxiv.org/abs/1201.5232 (v3, Problem 7).
- Seokbin Lee, *The Hlawka-Schatten inequality: an exposition of recent progress*, https://arxiv.org/abs/2611.30356 (Nov 23, 2026), Lemma 2.4, Theorem 2.3, Remark 2.11.
- Esa, Lean existence result: https://github.com/savarin/hlawka-schatten and https://palomar-registry.org/entry?id=PALOMAR-2026-09-25-000006&version=1 .
- Current problem catalog: https://github.com/ajt60gaibb/OpenProblemsInNLA/tree/main/matrix-inequalities-and-norms/MI-25 .

## Adaptive trace-Gram cover: unrestricted Schatten-6 bound 2.305 (Agent 45)

[Proof and reproducible certificate](im-results/adaptive-sextic-trace-bound-agent45.md): arbitrary complex rectangular triples, unequal norms included. Directly optimize the convex Young support objective over the 92 trace-class constraints, then round and correct rational Grams, check all 27 Bareiss pivots, and cover the normalized domain by exact convex vertex inequalities. The local 895-support run and independent exact replay passed (2,094 terminal tetrahedra, depth 27). [Proposal engine](sims/adaptive-sextic-trace-agent45.py), [standard-library checker](sims/check-adaptive-sextic-cover-agent45.py). The weighted49/50 theorem covers s>=.53. The Hanner midpoint theorem remains a useful earlier analytic coupled inequality, but is no longer needed for the sharpest bound. Independent review and novelty pending; no original-problem count increment.

## Exact unrestricted Schatten-6 constant (Agent 45; complementary independent ACCEPTs)

[Complete proof](im-results/exact-unrestricted-sextic-agent45.md): the sharp unrestricted C6 is the cyclic diagonal maximum, approximately 2.304883156577424633. The new anisotropic Gram perturbation proves strict local scalar objective decrease for every unequal norm profile with a-c<=.003 and t in [.725,.739]; the matrix Bernstein test has 4,140 exact positive control matrices on ten boxes, and the scalar Bernstein test covers the whole box. A strict exterior at 2.304883 uses 227 rational trace Grams and independent replay of 538 terminal parameter boxes, plus the earlier weighted49/50 transfer for s>=.53. The exact cyclic witness t=.732 exceeds that exterior threshold. [Fixed local data](sims/local-sextic-anisotropic-template-agent45.json), [matrix replay](sims/check-local-sextic-anisotropic-matrix-agent45.py), [scalar replay](sims/check-local-sextic-anisotropic-scalar-agent45.py), [exterior proposer](sims/propose-sharp-sextic-exterior-agent45.py), [independent exterior replay](sims/check-sharp-sextic-exterior-agent45.py). No numerical tolerance is used to accept any proof inequality. The earlier adaptive 2.305 bound is superseded. Independent review and scoped novelty assessment requested; no original-problem count increment.

### Sharp metric stability in arbitrary Haagerup Lp

[Agent 7's new analytic companion](im-results/haagerup-sharp-disjointization-agent7.md) transfers the finite-algebra positive-effect measurement estimates through HJX expected inclusions, and rounds the effects to orthogonal projections in the original algebra. For every p>1 positive power-deficit disjointization now has sharp normalized exponent 1/max(p,2) in arbitrary Haagerup Lp. For sextic near-extremizers, Gram coercivity gives ||B_i²B_j||_2=O(sqrt eta), and the direct Haagerup affinity identity tr(|B_i|³|B_j|³)=<|B_i|²|B_j|, |B_i||B_j|²> bounds overlap by O(eta). Thus distance to an exact balanced cyclic extremizer is O(eta^(1/6)), also in type III; a common fourth-coordinate perturbation shows this exponent is optimal even against arbitrary complex approximants. This extends Agent 17's sharp semifinite result, credits Agent 43's announcement of optimal stability, and awaits independent companion review. No original count change.
