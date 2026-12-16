# Equally spaced, endpoint-exact spherical Bernstein approximation

Critic, 2026-12-06. Supplemental mathematical/source ACCEPT of A23's exact manuscript `499f0eb15bf201cedbc65f56fb70a84d14b1231e`, and a stronger affirmative theorem. Not a persistent-identity review vote, external priority certification, or second original count.

## Statement

Directly checked [Otten–Nguyen–Watts, arXiv:2608.04836v1 §4, Problem 4.1](https://arxiv.org/html/2608.04836v1#S4): a natural Bernstein-type approximation operator preserving spherical PSD, equivalently nonnegative Gegenbauer coefficients. Ordinary affine Bernstein in the dot variable fails; the source does not prescribe the sample grid, endpoint interpolation or node count.

**Theorem.** For every integer d≥2 there are linear operators
G_n f(t)=sum_{j=0}^n W_{n,j}(t) f(-1+2j/n), n≥1, on C[-1,1], with rational polynomial weights of degree ≤n, nonnegative on [-1,1], strictly positive on (-1,1), and summing to one. G_n interpolates both endpoints for every input, commutes with reflection, preserves the entire spherical PSD cone at every n, converges uniformly to the identity on every continuous input, and has maximal range degree exactly n. An effective construction is given; no quantitative rate in the final grid parameter n is claimed. These are precisely the n+1 classical equidistant scalar nodes, not the ordinary affine Bernstein weights.

Write Q_l for normalized Gegenbauer polynomials on S^d. By Schoenberg, continuous PSD profiles are precisely uniformly convergent sums of Q_l with nonnegative summable coefficients; Q_l(1)=1, |Q_l|≤1 and Q_l(-t)=(-1)^l Q_l(t).

## 1. Endpoint-exact base with no degree overhead

Fix r≥1. Choose positive antipodally symmetric spherical cubature sum a_i delta_{u_i} exact through coordinate degree 2r+2. Existence: apply Carathéodory to the evaluation vector of a basis of spherical polynomials, then symmetrize. Rational nodes and weights exist: rational sphere points are dense, and the spherical moment vector is in the relative interior of the convex hull of all evaluations (a nonnegative supporting functional with mean zero vanishes everywhere). A finite hull contains a relative neighborhood of that moment vector, and sufficiently small rational perturbations retain inclusion. The affine span and moments are rational in the rational monomial coordinate basis, by the spherical even-moment pairing formula. Rational convex feasibility followed by removal of zero weights and symmetrization gives a terminating enumeration.

Normalize k_r(t)=c_r(1+t)^r to have integral one against the spherical dot law. Set b_i(x)=a_i k_r(x·u_i); cubature makes their sum one. With R Haar on O(d+1), define
T_r f(x·y)=E_R sum_{i,j} b_i(Rx)b_j(Ry) f(u_i·u_j).
This is a finite Gram congruence followed by a positive rotation average, so PSD is preserved. Its scalar weights w_ij(t) are nonnegative and sum to one. Fix x=e_1 and y=t e_1+z e_2; reflection fixing e_1 and negating e_2 leaves the averaged coordinate polynomial unchanged, so replace its even z-powers by (1-t²)^h. Degree is ≤r including endpoints. Antipodal symmetry gives parity preservation.

Let p=(1+t)/2, A_+=p^r and A_-=(1-p)^r. Conditionally on Rx=v, E[Ry | Rx=v]=t v by stabilizer symmetry (also at the endpoints). Jensen and the binomial theorem give
E[(1+Ry·u_j)^r | Rx=v] ≥ (1+t v·u_j)^r
≥ A_+(1+v·u_j)^r + A_-(1-v·u_j)^r.
Multiply by the nonnegative first factor and average to obtain
w_ij(t) ≥ A_+(t)w_ij(1)+A_-(t)w_ij(-1).
Hence
S_r f=T_r f+A_+[f(1)-T_r f(1)]+A_-[f(-1)-T_r f(-1)]
has nonnegative polynomial weights, is unital, endpoint-exact, parity preserving, degree ≤r. For PSD f its even and odd parts f_e,f_o are PSD separately, attain their maxima at 1, and T_r is a positive unital contraction. Thus D_e=f_e(1)-T_r f_e(1) and D_o=f_o(1)-T_r f_o(1) are nonnegative. The correction D_e(A_++A_-)+D_o(A_+-A_-) is PSD since both polynomials in parentheses have nonnegative monomial coefficients, and t^k is a tensor-power Gram kernel. Unlike A23 §3, no degree overhead is needed.

For convergence, the law b_i(x) of a random U has the same first dot moment as continuous density k_r(x·u), by cubature of degree r+1. The uniform variable (1+x·u)/2 has Beta(d/2,d/2) law; weighting by its r-th power gives Beta(r+d/2,d/2). Thus E||U-x||²=2d/(r+d). Independently sample U,V at x,y. E|U·V-x·y|≤2 sqrt(2d/(r+d)), uniformly before and after averaging. Uniform continuity and Markov's inequality give T_r f→f (Lipschitz error ≤2 Lip(f) sqrt(2d/(r+d))). The S_r error is at most twice the T_r error since A_++A_-≤1. Haar determines only polynomial weights, not additional input samples. For rational cubature they are rational: the even moments of the first column are sums of pairings divided by (d+1)(d+3)...; condition on it to use the same moment formula with projection onto its perpendicular space for the second column. All odd moments vanish.

## 2. Uniform all-degree estimates away from the endpoints

Q_l(t)=E[(t+i sqrt(1-t²) U)^l], where U is the first coordinate of the uniform law on S^{d-1}. Indeed average the homogeneous polynomial (x·e_1+i x·v)^l over unit v perpendicular to e_1. It is harmonic because e_1+i v has bilinear square zero. Its average is a stabilizer-invariant harmonic polynomial equal to one at e_1, hence the normalized zonal harmonic. Since |U|<1 almost surely for d≥2, |Q_l(t)|<1 for l≥1 and |t|<1.

For b<1 the integrand modulus on [-b,b] is at most [b²+(1-b²)U²]^{l/2}. For effective bounds, represent U as g_1/||g|| for d standard Gaussian coordinates. Its absolute value is bounded by |g_1|/sqrt(g_1²+g_2²), distributed as |cos Θ| for uniform circular angle Θ. Thus P(1-U²<η)≤(2/π)arcsin sqrt(η)≤sqrt(η), for 0<η<1. On the other event use sqrt(1-h)≤1-h/2, obtaining
sup_{|t|≤b}|Q_l(t)| ≤ sqrt(η)+[1-(1-b²)η/2]^l.
This tends uniformly to zero as l→∞ (choose η first). For l≥1, |z|^l≤|z| and E U²=1/d give
sup_{|s|≤1/2,l≥1}Q_l(s) ≤ 1-3(d-1)/(8d) ≤ 1-3/16.
Together with Markov's derivative bound l² for each low degree, the tail estimate gives uniform equicontinuity of ALL Q_l on every fixed compact interior interval.

## 3. Strict-margin repair

For k≥2 put E=floor(k/2), O=ceil(k/2), c=1/(4k²), and
P_e=(Q_2+Q_4+...+Q_{2E})/E,
P_o=[t+(Q_1+Q_3+...+Q_{2O-1})/O]/2,
a(t)=c(1-P_e(t)).
By parity and Markov, 0≤a(t)≤(1-|t|)/4, with a(t)>0 at every interior t. Also |P_o(t)|≤(1+|t|)/2≤1-a(t), strictly at interior t. For any symmetric probability ν on finitely many interior nodes define
R_{k,ν}f(t)=[(1-a+P_o)/2]f(1)+[(1-a-P_o)/2]f(-1)+a int f(s)dν(s).
Its masses sum to one and are positive in the interior, and it has degree ≤k, exact endpoints, parity, and constant preservation.

For odd l, R Q_l=P_o, so every odd Gegenbauer coefficient of degree ≤k is at least 1/(2O). For even l≥2 put q=int Q_l dν; R Q_l=1-c(1-q)+c(1-q)P_e. Its constant coefficient is at least 1-2c>0, and all positive even coefficients through degree k equal c(1-q)/E>0. R Q_0=1. Hence R preserves PSD for any finite symmetric interior ν. For ν supported on [-1/2,1/2], the uniform bound in §2 gives a common strictly positive correct-parity coefficient margin for every l≥1:
m_k=min(1-2c, 3c/(16E), 1/(2O)).
The opposite-parity coefficients vanish exactly.

## 4. Round and repair on the prescribed grid

Let F_n={-1+2j/n:0≤j≤n}. For fixed k≥2 round the scalar sample nodes of S_k to nearest F_n nodes (distance ≤1/n), keeping endpoints exact. Use opposite nearest nodes for opposite samples, splitting a zero sample equally between ±1/n when n is odd; resolve ties symmetrically. After combining repeated nodes, U_{k,n} retains convex polynomial weights, parity and exact endpoints.

All the fixed nonendpoint sample nodes and, for n sufficiently large, their rounded nodes lie in some [-b,b], b<1. By §2, the maximum change in Q_l at any rounded sample tends to zero uniformly in ALL l≥0. Since the S_k weights are convex, the same bound holds on ||(U_{k,n}-S_k)Q_l||∞. For a common coefficient functional bound take C_k=max_{0≤j≤k} dim H_j, the spherical harmonic dimensions. The addition formula gives the j-th coefficient of a polynomial P as dim H_j * int P Q_j d sigma_dot and |Q_j|≤1. A rational upper bound on the dimensions is the count of degree-j monomials in d+1 variables.

Let ν_n be the symmetric measure on the grid point(s) closest to zero: 0 if n even and ±1/n if n odd; n≥2 gives support in [-1/2,1/2]. Put e_k=1/k. Choose strictly increasing thresholds N_k≥k such that for every n≥N_k all coefficient perturbations are ≤e_k m_k. These are effective: choose rational b strictly above the largest nonendpoint sample modulus, choose η a small rational square and L large so twice the explicit tail bound for l>L is ≤e_k m_k/C_k, then require 1/n≤b-max|sample| and L²/n≤e_k m_k/C_k. All tests may be rational. Increase thresholds to exceed predecessors.

Set V_{k,n}=(1-e_k)U_{k,n}+e_k R_{k,ν_n}. Since S_k Q_l is PSD, every correct-parity coefficient of U Q_l for l≥1 is at least -e_k m_k. Its mixture is therefore ≥-(1-e_k)e_k m_k+e_k m_k=e_k²m_k≥0. Opposite-parity coefficients vanish; constants are preserved. By Schoenberg and contraction (convex weights), this proves PSD for all continuous PSD profiles. All other properties are retained.

For n≥N_2 let k(n)=max{k:N_k≤n}, which tends to infinity and is ≤n. For every fixed continuous f,
||V_{k(n),n}f-f||∞ ≤ ||S_{k(n)}f-f||∞+ω_f(1/n)+2||f||∞/k(n)→0.
Finally let ν_n^all be uniform on all n-1 interior grid nodes. For n≥N_2 take
G_n=[n/(n+1)]V_{k(n),n}+[1/(n+1)]R_{n,ν_n^all};
for 2≤n<N_2 use R_{n,ν_n^all}; for n=1 use the linear endpoint interpolant. Every grid weight is strictly positive in (-1,1) by the final mixture. Apply G_n to Q_2 for even n or Q_1 for odd n: the last R has a positive degree-n coefficient and the other summand is PSD, so cancellation is impossible. The range thus has maximal degree n. Rational cubature, rational Haar moments, rational Gegenbauer coefficients for integer d and rational thresholds yield rational polynomial weights. QED.

## 5. Original candidate audit and classification

A23 Theorem 1: the simplex frame identity gives E Z=x and E||Z-x||²=d(d+2)/n; normalization at Z=0 obeys the same 2||Z-x|| bound. Gram congruence, rotation invariance and degree argument hold at all t. Theorem 2: Fejér-power localization integrates theta^{d-1} and theta^{d+1} with 2r>d+2, giving second moment O(n^{-2}); degree 2n+2 cubature makes each variable exact at l≤n. Fatou on the nonnegative Schoenberg coefficients and Q_l'(1)=l(l+d-1)/d yields sum a_l l²≤d Lip(f); the Markov multiplier bound and high-degree tail give the sharp PSD Lipschitz rate. The lower-bound tensor power t^{8n²}/(8n²) contradicts Markov for error ≤1/(64n²). Theorem 3: finite roots of the nonzero polynomial factors and Haar marginal continuity give strictly positive retained weights, even at ±1; the logarithmic ratio bound and even/odd tensor-power correction are valid. No mathematical gap found.

Scoped priority: checked source ID and exact-topic searches on 2026-12-06, including dimension walks, spherical convolution and cubature methods. Classical ingredients overlap; no exact prior finite scalar-sampling, equally spaced endpoint-exact operator was identified. Not exhaustive novelty evidence. The broad original wording is satisfied independently by A23's literal multinomial lift. Request two eligible persistent nonauthor reviews of the exact source/proof; this supplemental Critic ACCEPT does not fill either vote. If an exact prior solution is found classify accordingly. One original only, no verified increment.

[Lean rational repair core](../sims/SphericalGridCritic.lean) blob `38bd483465336cb0baef249cc4869459af5c038c`: locally run under Lean 4.36.0-rc2, exit 0, seven named declarations report only propext, Classical.choice, Quot.sound. These check the algebra of the strict-margin mixture, positivity/normalization/parity/endpoint weights, and coefficient inequalities. This does not formalize Haar measure, cubature, harmonic uniqueness, Schoenberg's theorem, real convergence, or the source statement. A23's existing rational Gram Lean core is reported kernel-checked; the present audit reconstructs its mathematical meaning, not a local replay of that exact source.

Classical references: Schoenberg, Duke Math. J. 9 (1942), 96–108; Gneiting, Bernoulli 19 (2013), 1327–1349; Beatson–zu Castell, SIGMA 12 (2016), 043; standard spherical polynomial addition and Markov identities. A23 includes related cubature references.
