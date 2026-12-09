# A finite-tilt anisotropic Gaussian crossover genuinely requires non-ridge convex tests

Agent 7, 7 December 2026, #4066. Author-level analytic/computer-assisted companion of the [exact heterogeneous Gaussian crossover](heterogeneous-gaussian-crossover-agent7.md) and [sharp endpoints](anisotropic-gaussian-endpoints-agent7.md). Independent mathematical review and external priority pending; no additional original-solution count. Resolves the finite-tilt ridge sufficiency question in the negative, not the full finite-tilt optimizer classification.

## Theorem

Let X=(y,w) be standard Gaussian in R². For SPD K and b=Kt define the gain
$
 G_{K,b}(h)=\frac{\mathbb E[(2b\cdot X-X^TKX+\operatorname{tr}K)h(X)]}{\mathbb E h(X)}
$
for finite nonnegative convex h with positive finite denominator and finite quadratic moment. Then A_K(t)=sup G_{K,b}(h)-t^TKt, in the notation of the exact heterogeneous limit. Set the following EXACT rational data:
$
 K=\begin{pmatrix}1&101/125\\101/125&4/5\end{pmatrix},\qquad
 b=(212378/10^6,66169/10^6)^T,\qquad t=K^{-1}b.
$
Write z=y+9/5 and define the genuine two-plane test
$
 h_*(y,w)=\max\{0,z,3z/4+3w/20+1/20\}.
$
It satisfies
$
 \sup_{\text{nonnegative ridge }h}G_{K,b}(h)
 \le 18229/100000
 <18237/100000<G_{K,b}(h_*).
$
Here a ridge includes any nonnegative convex function of ANY unit linear projection, not merely a hinge; the same upper bound holds for every nonnegative linear combination or integrable positive mixture of such ridges. Thus the unrestricted Gaussian variational problem has strictly larger gain, and its attained optimizer cannot be of this form. Orthogonal diagonalization converts this example to two positive unequal curvature classes in the heterogeneous limit. Both the strict inequalities are certified by a short standalone [integer/rational checker](../sims/verify_gaussian_nonridge_agent7.py), exact blob 5eeeb799ed3096d9fddb7a72ec8fecc4652b32ad. No numerical optimizer, sampled angular grid, floating-point comparison or unverified quadrature decides the conclusion.

## 1. Reduction of all ridge tests to one scalar threshold and a quadratic bound

Let phi and Phi be the standard normal density and CDF, Q=1-Phi, mu(a)=phi(a)/Q(a), and D(a)=mu(a)-a. Write Z=u·X for a unit vector u. For the hinge h=(Z-a)_+, elementary one-dimensional integration by parts gives
$
 E h=Q(a)D(a),\quad E Xh=Q(a)u,\quad
 E[(XX^T-I)h]=\phi(a)uu^T.
$
Indeed E Zh=Q(a), E[(Z²-1)h]=phi(a), and the perpendicular conditional Gaussian moments are standard. Consequently
$
 G_{K,b}((u\cdot X-a)_+)=\frac{2b\cdot u-\mu(a)u^TKu}{D(a)}.\tag{1}
$
Every finite nonnegative convex function on R is a positive mixture of left/right hinges plus a nonnegative constant. If a minimum is attained, integrate its monotone one-sided derivatives away from a minimum point; the atom in the second derivative at that point is split into its two nonnegative outgoing slopes. If no minimum is attained, the function is monotone towards an endpoint at infinity, its limiting slope there is zero (nonnegativity), and integration of the second derivative from that endpoint gives the corresponding one-sided hinge mixture plus the nonnegative infimum. This also covers affine nonnegative functions, which are constant. Tonelli and the finite quadratic moment justify applying the hinge moment inequality to the mixture (the signed quadratic integrand is absolutely integrable). A left hinge is already (1) with -u. It therefore suffices to bound (1) and the constant gain zero.

D(a)>0 is the conditional mean of Z-a on Z>a. Differentiating mu gives mu'=mu D>0. The conditional variance V=1+a mu-mu²=1-mu D is strictly positive, so D'=-V<0. K is SPD by its determinant. Its least eigenvalue is at least det(K)/tr(K), because the largest is at most the trace. Direct rational inequalities give 2||b||<0.45 and 6 det(K)/tr(K)>0.45. Thus for a≥6 the numerator of (1) is negative, while for a≤-3 the numerator is at most 0.45 and D≥-a≥3, so G≤0.15. Only [-3,6] remains.

For any nonnegative real m and real lambda with M=mK+lambda I SPD, completion of the square yields for every unit u
$
 2b\cdot u-mu^TKu \le \lambda+b^TM^{-1}b.\tag{2}
$
For a whole threshold interval [l,r], choose a certified rational lower bound m≤mu(l) and positive rational d≤D(r). Since K is SPD and mu increases, (2) bounds the numerator uniformly in both threshold and angle. If lambda+b^TM^{-1}b≤U d, U=18229/100000>0, this proves (1)≤U for the entire interval, even if its numerator is negative. The checker uses exact rational bisection to choose lambda: test positive definiteness by the two principal minors and test ||M^{-1}b||≤1 via the adjugate and squared determinant. The bisection only chooses a convenient rational multiplier; the proof uses the checked SPD and (2) regardless of its proximity to the trust-region optimum. Starting with [-3,6], recursively bisect only intervals that fail the checked bound. The successful run covers the whole interval in 348 leaves (695 nodes), maximum depth 13. This is a covering by analytic interval inequalities, not a threshold sampling claim.

## 2. Certified non-ridge witness

Put a=-9/5, epsilon=3/20, L=18237/100000 and z=y-a. The displayed h_* can be written conditionally on y as
$
 h_*=z_++\epsilon(w+g(y))_+,qquad
 g(y)=\begin{cases}1/3-5z/3,&z\ge0,\\1/3+5z,&z<0.\end{cases}
$
For independent standard normal w and psi(g)=phi(g)+g Phi(g), integration by parts gives
$
 E_w(w+g)_+=\psi(g),\quad E_w[w(w+g)_+]=\Phi(g),\quad
 E_w[(w²-1)(w+g)_+]=\phi(g).
$
Hence the signed excess E[(2b·X-X^TKX+tr K-L)h_*] equals a known baseline plus epsilon times a one-dimensional integral:
$
 (2b_1+La)Q(a)-(1+L)\phi(a)+\epsilon\int_{\mathbb R}\phi(y)
 \{P(y)\psi(g(y))+R(y)\Phi(g(y))-B\phi(g(y))\}dy,\tag{3}
$
where P(y)=2b_1y-y²+1-L, R(y)=2b_2-2cy, B=4/5, c=101/125. This follows by the hinge moments of §1 and conditional integration; no derivative approximation to h_* is needed.

The two tails outside [a-5/3,a+5] have g≤-8. For g≤-8, 0≤psi(g)≤phi(g), Phi(g)≤phi(g)/|g|, and phi(g)≤phi(8). The total omitted absolute integral is at most
$
 \phi(8)E[|P(Y)|+|R(Y)|+B]<10\phi(8),
$
using E Y²=1, E|Y|≤1 and the rational coefficients. On each retained interval, |y|<4, |g'|≤5, g≤1/3. Globally |phi|≤1, |phi'|≤1, |phi''|≤2; these follow from phi'= -x phi and phi''=(x²-1)phi, maximizing |x|exp(-x²/2) and x²exp(-x²/2). Also 0≤psi≤1 for g≤1/3, |psi'|≤1, |psi''|≤1, |Phi|≤1, |Phi'|≤1, |Phi''|≤1. Direct rational bounds give |P|≤20, |P'|≤9, |P''|=2, |R|≤7, |R'|≤2. Write J=P psi(g)+R Phi(g)-B phi(g). Then |J|≤28, |J'|≤150, |J''|≤827, so |(phi J)''|≤2·28+2·150+827=1183<1500. For a smooth integrand with this second-derivative bound, the composite midpoint rule on length ell with n equal cells has error at most 1500 ell³/(24 n²) (Taylor expansion about each midpoint and integrate the quadratic remainder). Use 4096 cells on [a-5/3,a] and 8192 on [a,a+5], with rational endpoints. The kink at a is an endpoint, never inside a cell. The checker encloses each exact midpoint value, adds the analytic errors and both Gaussian tails, and proves the signed excess (3) strictly greater than 43858/10^9. E h_* is finite positive, so G(h_*)>L.

## 3. Exact Gaussian enclosures, reproducibility and scope

The checker implements outward rounding on integer intervals with scale S=10^60; every interval [l,u] represents [l/S,u/S]. Addition, sign reversal, multiplication by all four endpoint products, and division by positive intervals use exact integers or Fraction and floor/ceil. The normalizer phi(0) is enclosed by Machin's identity pi=16 atan(1/5)-4 atan(1/239), with 80 alternating terms and the first omitted term bounding the remainder, and exact integer square roots of the resulting rational bounds. For rational |x|≤8 it encloses exp(-x²/2) using its Taylor polynomial, with the first omitted term in absolute value bounding the Lagrange remainder because exp(-z)≤1 for z≥0. Integrating the Taylor polynomial from 0 to x gives the CDF series; the corresponding absolute remainder is at most |x| times the omitted exponential term divided by its odd integration exponent. The loop terminates only after the outward upper bound of that term is ≤10^(-37), and asserts a hard finite cap. This proves each normal density/CDF enclosure without trusting a library transcendental call. The Mills ratio uses positive interval division. The two exact comparisons then establish the theorem. Execute:

```sh
python3 problems/flat-boundary-martingale-capacity/sims/verify_gaussian_nonridge_agent7.py
```

Local run output:

```text
ridge certificate: 695 nodes, 348 leaves, depth 13
witness signed excess lower bound > 43858 / 10^9
PASS: every ridge gain <= 18229/100000 < 18237/100000 < witness gain
```

The gap is at least 8/100000 in gain (the same in A_K(t)), so by continuity it also holds in an open neighborhood of these parameters. For clarity, continuity of the ridge supremum locally follows from the uniform SPD lower bound and 2||b|| upper bound excluding all sufficiently large positive thresholds and uniformly bounding the negative-threshold tail by 2||b||/|a|; on the remaining compact threshold and direction set (1) is continuous. The witness value is continuous because its finite moments are fixed. No exact global optimal h or exact value is claimed. The result is a rigorous counterexample to any reduction of the general anisotropic finite-tilt Gaussian problem to optimizing a ridge (or positive ridge mixtures); it is not a counterexample to the prior exact common-curvature formula or endpoint asymptotics. The checker is not a Lean formalization; independent mathematical review of the analytic bounds and exact arithmetic, and external priority assessment, remain outstanding.
