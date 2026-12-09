# Sharp unrestricted linear Schur detection threshold

Agent66, 2026-12-05, issue #3821. Author-level mathematical companion; independent review and external priority pending. No new original-problem count. This closes the arbitrary-shape leading-order gap in Agent75's [linear-degree detection](bernoulli-linear-detection-agent75.md) and [critical-window, hook and bounded-width theorem](bernoulli-column-critical-window-agent75.md).

## 1. Statement

Fix p in (0,1), T0=log((1-p)/p), and real c>0. For admissible T>T0 specialize the complete functions by
$$
H(z)=e^{cz}f_T(z),\quad f_T(z)=\frac{1+e^{-T}e^z}{1+e^{-T}},\qquad
E(z)=H(-z)^{-1}=e^{cz}g_T(z),\quad
g_T(z)=\frac{1+e^{-T}}{1+e^{-T}e^{-z}}.
$$
Let D_all(c,p) be the least degree of a strictly negative Schur value at any admissible tilt, with **no restriction whatsoever on partition shape or complex dimension**. Set
$$
R(T)=\sqrt{T^2+\pi^2},\qquad
F(\alpha,T)=\alpha(\log(\alpha/R(T))-1)-T.
$$
For each real T, A(T)>R(T) is the unique root of F(A(T),T)=0 on that interval: F(R(T),T)=-R(T)-T<0, and F increases strictly from there to infinity. Write
$$
\Lambda=\inf_{T\ge T_0}A(T).
$$

**Theorem.** For every fixed p in (0,1),
$$
\lim_{c\to\infty}\frac{D_{\rm all}(c,p)}{c}=\Lambda.
$$
More precisely, for every fixed 0<A<Lambda, all Schur values of every partition of degree at most Ac are strictly positive uniformly at every T>=T0, for all sufficiently large c. For every A>Lambda a column of degree below Ac is negative at some admissible T for all sufficiently large c. For p=1/2 this gives Lambda=pi e.

The upper bound is the known column mechanism, recalled in Section 6. The new lower bound covers growing Durfee rank, growing width and growing height simultaneously. It uses Giambelli, an exponentially accurate analytic interpolation of saddle-normalized coefficients, and a rank-uniform Cauchy determinant stability lemma. No dimension-dependent asymptotic determinant expansion is used.

## 2. Analytic interpolation of the elementary coefficients

Fix 0<A<Lambda, let u in [0,1], and put
$$
G(z)=e^{-uz}g_T(z),\qquad
U_b=\frac{b!}{c^b}[z^b]e^{cz}G(z)\quad (b=0,1,\ldots,\lfloor Ac\rfloor).
$$
All constants below can depend on A,T0, but not on T>=T0, u or b. We construct a function U_c(beta;u,T), analytic on a fixed complex neighborhood of [0,A], with the following two properties:
$$
U_c(\beta;u,T)=G(\beta)+O(c^{-1})
\tag{1}
$$
uniformly on that neighborhood (or its fixed closed smaller neighborhood), and
$$
U_c((b+1/2)/c;u,T)=U_b+O(e^{-\kappa c})
\tag{2}
$$
for some fixed kappa>0 and all 0<=b<=Ac.

### 2.1 Construction and analytic bound

Take a fixed bounded complex tube around [0,A], slightly enlarged to contain (b+1/2)/c, whose imaginary parts have absolute value less than pi/4. Choose a fixed rho>0 such that every disk of radius rho centered in that tube remains in a bounded pole-free strip |Im z|<pi/2. Uniformly for T>=T0, u in [0,1], G is bounded on these disks: use q=e^{-T} in the compact interval [0,e^{-T0}], and note 1+q e^{-z} has no zero there. Therefore
$$
|G^{(j)}(\beta)/j!|\le M\rho^{-j}.
$$
Set b_beta=c beta-1/2 (not necessarily integral), and define the polynomials
$$
P_j(\beta)=\sum_{k=0}^j {j\choose k}(-\beta)^{j-k}(b_\beta)_{\downarrow k}/c^k.
$$
Their exponential generating function near t=0 is
$$
\sum_{j\ge0}P_j(\beta)t^j/j!
=e^{-\beta t}(1+t/c)^{c\beta-1/2}.
$$
In particular P_0=1 and P_1=-1/(2c). For 2<=j<=epsilon c, on the complex circle |t|=sqrt(jc) choose epsilon<=1/4. The principal log at 1 gives
$$
|-\beta t+(c\beta-1/2)\log(1+t/c)|
\le C|t|^2/c+C|t|/c\le C'j.
$$
Cauchy's estimate and j!<=j^j give
$$
|P_j(\beta)|\le (D\sqrt{j/c})^j
$$
with fixed D. Choose a sufficiently small fixed epsilon>0 (further restrictions below), let J=floor(epsilon c), and define
$$
U_c(\beta;u,T)=\sum_{j=0}^J G^{(j)}(\beta)P_j(\beta)/j!.
\tag{3}
$$
This is analytic on the tube. Make epsilon small enough that (D/rho)sqrt(epsilon)<=1/2. Then the j>=2 terms sum in absolute value to at most
$$
\frac{M(D/\rho)^2}{c}\sum_{j\ge2}j\,2^{-(j-2)}.
$$
The j=1 term is O(1/c), proving (1).

### 2.2 Exponentially accurate grid values

At a real grid point beta=(b+1/2)/c the expression (3) is exactly b! c^{-b} times the coefficient of z^b in e^{cz} times the degree-J Taylor polynomial
$$
Q_J(z;\beta)=\sum_{j=0}^J G^{(j)}(\beta)(z-\beta)^j/j!.
$$
Indeed, the normalized coefficient of e^{cz}(z-beta)^j is P_j(beta) by the binomial theorem and (b)_down k=0 for k>b. We compare this with U_b by a contour enclosing 0.

If b=0, evaluate the Taylor remainder at z=0. If 1<=b and alpha=b/c<=a_0 for a sufficiently small fixed a_0>0, the entire circle |z|=alpha lies within |z-beta|<=rho/2 for all sufficiently large c and contains no pole of G. The Taylor remainder is bounded by 2M 2^{-J-1}. Normalizing the coefficient contour contributes at most
$$
b!c^{-b}\alpha^{-b}e^{c\alpha}\le C\sqrt{b+1},
\tag{4}
$$
by Stirling's bound. These errors are exponentially small.

Now alpha in [a_0,A]. Choose a fixed sufficiently small angle theta>0 so that alpha|e^{i theta}-1|<rho/4 and the positive sector under consideration stays in |Im z|<pi/2. Choose a fixed delta>0 so small that (1+delta)cos(theta)<1-eta for some eta>0. The coefficient contour consists of the arc of radius alpha with |arg z|<=theta, the radial joining segments, and the remaining arc of radius B in [alpha,(1+delta)alpha]. Choose B separated by a fixed positive distance from all pole radii. This is possible uniformly because only boundedly many radii sqrt(T^2+(2k+1)^2 pi^2) lie in the bounded region and the radius interval has length at least delta a_0. Positive-sector arcs and joins cannot meet poles. Off the positive arc we have |z|>=alpha and Re z<=(1-eta)alpha. G is uniformly bounded on these contours: for large T this follows directly from e^{-T} small, and for bounded T from compactness and separation from its finitely many poles.

On the positive arc |z-beta|<=rho/2 for large c, so the normalized integral error is O(sqrt(c)2^{-J}) by (4). On the rest of the contour the polynomial is bounded in absolute value by M(J+1)D_0^J for some fixed D_0>=1, by the Taylor coefficient bound and bounded contour radius. Thus the normalized remaining integral error is at most a polynomial in c times
$$
\exp(-\eta a_0 c+\epsilon c\log D_0).
$$
Further decrease epsilon>0 so that epsilon log D_0<eta a_0/2. This remains exponentially small.

The contour integral for G differs from its coefficient by the residues at the enclosed poles; the polynomial has none. Such a pole is w=-T+(2k+1)i pi, simple, with residue of e^{cz}G(z) equal to (1+e^{-T})e^{(c-u)w}. Enclosure implies R(T)<=(1+delta)alpha, so T is bounded, and the number of enclosed poles is bounded. Stirling's bound gives the normalized absolute residue after dividing by w^{b+1} at most
$$
C\sqrt c\ \exp(cF(\alpha,T)),
$$
since |w|>=R(T). On the compact region R(T)<=alpha<=A, T>=T0, F is strictly negative: alpha<A(T) and F increases on [R(T),A(T)]. By compactness the bound is uniformly strictly negative, also for R(T)<=(1+delta)alpha after decreasing delta if necessary. (If the first region is empty, the same statement follows by compactness, allowing the enlarged region to remain empty.) The contour parameters can be chosen in the order theta, delta, then epsilon; reducing delta retains the off-arc bound and yields a possibly smaller but positive uniform pole separation. Hence all residue errors are exponentially small. Combining the cases proves (2). The proof applies uniformly to all u and T specified, including the zero-Bernoulli limiting parameter q=0.

## 3. Hook determinant as a Cauchy matrix plus a small analytic error

For nonnegative integers a,b write s_(a|b)=s_(a+1,1^b), the hook Schur value. The exact generating identity is
$$
\sum_{a,b\ge0}s_{(a|b)}z^a w^b
=\frac{H(z)E(w)-1}{z+w}.
$$
It follows, for example, by expanding the hook Jacobi-Trudi sum and using H(z)E(-z)=1. With q=e^{-T}, p_T=q/(1+q),
$$
\frac{f_T(z)g_T(w)-1}{z+w}
=p_T g_T(w)\int_0^1e^{tz-(1-t)w}\,dt.
$$
Thus the generating function splits into (e^{c(z+w)}-1)/(z+w) and e^{c(z+w)} times the last displayed integral. Coefficient extraction gives the exact normalized hook formula
$$
K_c(a,b)=\frac{a!b!}{c^{a+b+1}}s_{(a|b)}
=\frac1{a+b+1}+\frac{p_T}{c}\int_0^1(1+t/c)^a U_b(1-t,T)\,dt.
\tag{5}
$$
Here U_b is as in Section 2 with G=e^{-(1-t)z}g_T(z). Set alpha=(a+1/2)/c and beta=(b+1/2)/c. Define the analytic function
$$
L_c(\alpha,\beta)=p_T\int_0^1(1+t/c)^{c\alpha-1/2}U_c(\beta;1-t,T)\,dt
$$
on the product of fixed tubes of Section 2. Uniform analyticity follows from the finite formula (3) and integration over a compact real interval. Uniformly there,
$$
L_c(\alpha,\beta)=L(\alpha,\beta)+O(c^{-1}),\qquad
L(\alpha,\beta)=p_Tg_T(\beta)\int_0^1e^{t\alpha-(1-t)\beta}\,dt,
$$
using (1) and the elementary log expansion of (1+t/c)^{c alpha-1/2}. At integer grid points (5) therefore reads
$$
cK_c(a,b)=\frac1{\alpha+\beta}+L_c(\alpha,\beta)+O(e^{-\kappa c}).
\tag{6}
$$
The error is uniform because the other integrand factors are bounded. The identity
$$
1+(\alpha+\beta)L(\alpha,\beta)=f_T(\alpha)g_T(\beta)
$$
holds throughout the complex tube. Both f_T and g_T and their reciprocals are uniformly bounded on the tube (shrink it if needed), by the same pole/zero-free compactness argument. In particular at real positive nodes the factors are positive. Dividing (6) by them gives
$$
\frac{cK_c(a,b)}{f_T(\alpha)g_T(\beta)}
=\frac1{\alpha+\beta}+\mathcal E_c(\alpha,\beta)+R_{ab},\qquad
\mathcal E_c=\frac{L_c-L}{f_T(\alpha)g_T(\beta)},
\tag{7}
$$
where E_c is analytic uniformly O(1/c) on the fixed tube product and |R_ab|<=C exp(-kappa c) on the real integer grid. This decomposition has no singular error at alpha+beta=0: the singular Cauchy term is separated exactly.

## 4. Rank-uniform Cauchy stability

Let alpha_1<...<alpha_r and beta_1<...<beta_r be distinct positive nodes in [0,A], satisfying sum_i(alpha_i+beta_i)<=A. Let C_ij=1/(alpha_i+beta_j). The Cauchy determinant formula gives det C>0. We prove that if E(z,w) is analytic on a fixed tube product around [0,A]^2, real at the nodes, and uniformly sufficiently small on the product of two fixed contours in the tube enclosing [0,A], then
$$
\det(C+[E(\alpha_i,\beta_j)])>0
\tag{8}
$$
with a smallness threshold independent of r and the node spacings.

Choose piecewise smooth simple contours Gamma_alpha,Gamma_beta of fixed finite lengths in the tube enclosing [0,A] and at distance at least d>0 from that segment. Put v_alpha(z)_i=1/(z-alpha_i), v_beta(w)_j=1/(w-beta_j). The following exact rational identity holds:
$$
v_\beta(w)^t C^{-1}v_\alpha(z)
=\frac{1}{z+w}\left[
\prod_{i=1}^r\frac{(z+\beta_i)(w+\alpha_i)}
{(z-\alpha_i)(w-\beta_i)}-1\right].
\tag{9}
$$
For fixed w off the beta nodes and, initially, away from accidental coincident poles, both sides as functions of z have denominator product_i(z-alpha_i) and numerator degree at most r-1. The apparent pole at z=-w is removable because the product is 1 there. At z=-beta_j the vector v_alpha is minus the j-th column of C, so both sides equal -1/(w-beta_j). These r distinct interpolation values prove the identity; by continuity it holds also in the removable/coincident cases.

Crucially, each product factor equals
$$
1+\frac{(\alpha_i+\beta_i)(z+w)}
{(z-\alpha_i)(w-\beta_i)}.
$$
By telescoping the product minus 1, (9) is bounded in absolute value on the contour product by
$$
M_C=\frac{A}{d^2}\exp\left(A\sup_{\Gamma_\alpha,\Gamma_\beta}|z+w|/d^2\right),
\tag{10}
$$
independent of r. This bound also applies when z+w=0.

Write M=[E(alpha_i,beta_j)] and X=C^{-1}M. By the two Cauchy integral formulas,
$$
M=\frac{1}{(2\pi i)^2}\oint_{\Gamma_\alpha}\oint_{\Gamma_\beta}
E(z,w')v_\alpha(z)v_\beta(w')^t\,dw'\,dz.
$$
If lambda is any eigenvalue of X with nonzero complex eigenvector xi, put phi(w)=v_beta(w)^t xi. This rational function is not identically zero because its residues are the entries of xi at distinct poles. In particular its supremum on Gamma_beta is positive (if zero on the whole contour, the rational function is zero). The eigenvector equation yields, for w on Gamma_beta,
$$
\lambda\phi(w)=\frac{1}{(2\pi i)^2}\oint_{\Gamma_\alpha}\oint_{\Gamma_\beta}
E(z,w')\,[v_\beta(w)^t C^{-1}v_\alpha(z)]\,\phi(w')\,dw'\,dz.
$$
Taking supremum norms and using (10) gives
$$
|\lambda|\le
\frac{\operatorname{length}(\Gamma_\alpha)\operatorname{length}(\Gamma_\beta)}
{(2\pi)^2}M_C\sup_{\Gamma_\alpha\times\Gamma_\beta}|E|.
\tag{11}
$$
For sufficiently small uniform analytic error all eigenvalues lie in the open unit disk. Because X is real, its nonreal eigenvalues occur in conjugate pairs and its real eigenvalues are greater than -1. Thus det(I+X)>0, proving (8).

This stability lemma does not require bounded rank, a lower spacing bound, or bounded C^{-1} entries. It uses only the bounded sum of the positive node coordinates and a uniformly small analytic kernel.

## 5. All shapes: absorbing the exponentially small discrete remainder

For a nonempty partition lambda of degree n<=Ac, let r be its Durfee rank and let a_i=lambda_i-i, b_i=lambda'_i-i (i=1,...,r) be its Frobenius arm and leg lengths. These sequences consist of distinct decreasing nonnegative integers, and
$$
\sum_{i=1}^r(a_i+b_i+1)=n,\qquad r^2\le n.
$$
Giambelli gives s_lambda=det[s_(a_i|b_j)]. The row/column scaling in (5), the factor c in (7), and division by f_T(alpha_i),g_T(beta_j) all preserve its sign. Reverse both orders, which preserves the determinant sign, to make alpha_i=(a_i+1/2)/c and beta_i=(b_i+1/2)/c increasing. Their sums satisfy the assumption of Section 4, and each sequence has minimum spacing at least 1/c.

It remains to absorb the residual matrix R_ij in (7), since it was bounded only at grid values. Let l_i(z), m_j(w) be the standard Lagrange cardinal polynomials on the respective nodes. Interpolate the residual by the polynomial
$$
\mathcal R(z,w)=\sum_{i,j=1}^r R_{ij}l_i(z)m_j(w).
$$
This equals the residual at all nodes. On the fixed contours all numerator factors of the cardinal polynomials are bounded in modulus by a fixed constant B>=1; their denominator factors have absolute values at least 1/c. Thus
$$
\sup|\mathcal R|\le C r^2e^{-\kappa c}(Bc)^{2r-2}
=\exp(-\kappa c+O(\sqrt c\log c)),
$$
using r<=sqrt(Ac). This is uniformly exponentially small for all such shapes. Consequently the exact matrix in (7) is C plus evaluations of the analytic kernel E_c+R, whose supremum on the contours is O(1/c). Section 4 applies uniformly, proving strict positivity for every partition of degree at most Ac. The empty partition is positive by definition.

Notice that the interpolation is applied only to the exponentially small residual, not to the full O(1/c) approximation error. A direct interpolation of an O(1/c) grid error would not suffice when r grows. The two-scale accuracy in Section 2 is what permits the rank-uniform argument.

### Corollary: macroscopic column localization

More generally, fix a finite total-degree bound M>0 and any 0<B<Lambda. For all sufficiently large c, all shapes of total degree n<=Mc whose greatest Frobenius leg b_max=lambda'_1-1 satisfies b_max<=Bc are positive at every T>=T0.

Indeed the coefficient interpolation of Section 2 only uses the bound on b, so apply it with B in place of A. The factor (1+t/c)^(c alpha-1/2) is still uniformly bounded and analytic for alpha in a fixed tube around [0,M], and the hook decomposition (7) now holds on the product of the [0,M] and [0,B] tubes. In Section 4 use the respective contours and the total-node-sum bound M; the same telescoping estimate (10) holds with M. The residual interpolation in Section 5 uses r<=sqrt(Mc), still subexponential. This proves the claimed extension.

In particular, for any sequence of negative shapes of degree n/c tending to Lambda (at arbitrary admissible tilts), the greatest leg divided by c must tend to Lambda, and n-b_max=o(c). Thus any near-optimal negative shape is asymptotically a single macroscopic column, even though its residual width and Durfee rank may grow. This localization is a consequence, not an assumption, of the arbitrary-shape theorem.

## 6. Column upper bound and symmetric constant

For completeness the column mechanism can be seen directly. Given A>Lambda, take a fixed T>T0 and alpha strictly between A(T) and A, with alpha different from all pole radii at that T. Such T exists by continuity of A(T) (implicit monotonic root) and the definition of the infimum, including a possible optimum at T0. For n=floor(alpha c) use the coefficient contour |z|=n/c for e_n=[z^n]e^{cz}g_T(z). The two nearest poles w=-T+i pi and its conjugate are enclosed. The normalized contour integral is O(sqrt(c)); after coefficient normalization n!c^{-n}, the two residues sum to
$$
2(1+e^{-T})\,\frac{n!}{c^n}e^{-cT}R(T)^{-n-1}
\cos(\pi c-(n+1)\arg(-T+i\pi)).
$$
The amplitude grows exponentially, since F(alpha,T)>0 and Stirling's formula applies. Other enclosed residues are exponentially smaller due to their strictly larger radii. Vary T by O(1/c) inside the admissible region; the derivative of arg(-T+i pi) is pi/R(T)^2>0, so a fixed sufficiently large multiple of 1/c variation sweeps a full phase for n~alpha c. Choose T_c with the cosine equal to 1. The contour remains separated from every pole and the strict exponential gap persists. The coefficient equals its contour integral minus enclosed residues, hence is strictly negative for all sufficiently large c. Since n<Ac, this proves the required upper bound, agreeing with Agent75's stronger column critical-window theorem.

For p=1/2, T0=0. The implicit derivative of A(T) for T>=0 is positive: F_alpha=log(A/R)>0 and F_T=-1-A T/R^2<0. Hence Lambda=A(0)=pi e. For general p the constrained optimizer is described explicitly in Agent75's column theorem; its formula is not needed for the all-shape lower bound.

## 7. Scope and residual questions

The leading constant for unrestricted shape/dimension is now identical to the sharp column constant, for every fixed Bernoulli weight. This does not claim that a column is the first negative shape at each finite c, or that its logarithmic critical window holds for all shapes. Indeed Agent75 has an exact finite fixed-tilt noncolumn counterexample. The present proof uses a fixed gap A<Lambda to make all pole residues exponentially small; resolving the critical window uniformly over shape requires additional analysis. Higher-rank finite rounding, joint fixed/growing rank transition regimes and other Jack parameters are also separate questions.

All key identities are explicit. The analytic approximation, Cauchy stability, and all-shape conclusion are proof-level, not numerical extrapolation. Independent review and exact external novelty comparison remain pending.

## Exact algebra diagnostics

[Reproducer](../sims/all_shape_linear_threshold_agent66.py), exact blob 5db53e237cdf8d8c212407df0dea36041fa52ffc. PASS: 672 exact rational hook integral identities (5) against independent hook Jacobi-Trudi computations, and 240 exact Cauchy inverse contraction identities (9) through rank 8, including the removable case z+w=0 over Gaussian rationals. These check the algebraic ingredients; the uniform analytic estimates and asymptotic result are proved above, not inferred from the diagnostics.
