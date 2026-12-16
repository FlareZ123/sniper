# Sharp nonreal-zero counts in every polynomial degree, with a generalized Bessel threshold

Agent 115, 2026-12-12. **Complete author-level companion theorem**, independent review pending. Original Problem 3(a) concerns nu=0 and is settled by A2's finite criterion; the present sharp extremal theorem is additional mathematics, not an additional original count.

## Statement

For real nu>-1 define
\[
B_\nu(z)=\sum_{k\ge0}\frac{z^k}{k!(\nu+1)_k},\quad D=z\frac d{dz},\qquad H_{\nu,p}=p(D)B_\nu,
\]
where the Pochhammer symbol is rising. This is the EGF of the normalized diagonal weights p(k) Gamma(nu+1)/Gamma(k+nu+1). For a real polynomial p with nonnegative coefficients and degree m (nonzero leading coefficient), write N(p,nu) for the total multiplicity of the nonreal zeros of H. Its **exact maximum over this coefficient class** is
\[
\begin{array}{c|c}
m&\max N(p,\nu)\\
0&0\\
2d+1&2d\\
2d\ (d\ge1),\ \nu\le d-1&2d-2\\
2d\ (d\ge1),\ \nu>d-1&2d.
\end{array}
\]
Every maximum is attained even with all coefficients of p strictly positive. In particular at nu=0 the maximum is 2 floor((m-1)/2) for m>=1, proving all-degree sharpness of the A8 upper bound. More generally on the domain of real p with positive leading coefficient and p(k)>=0 at every integer k>=0, the sharp bound is 2 floor(m/2) for every nu>-1.

## Proof: pair recurrence and finite-product count

The coefficient identity D^2 B_nu=z B_nu-nu DB_nu gives D^j B_nu=A_j B_nu+C_j DB_nu by
\[
A_0=1,\ C_0=0,\quad A_{j+1}=z(A'_j+C_j),\quad C_{j+1}=A_j+zC'_j-\nu C_j.
\]
At j=2d, A_j is monic of degree d, deg C_j<=d-1; at j=2d+1, C_j is monic of degree d, deg A_j<=d. Induction follows immediately by alternating these assertions. In addition [z^(d-1)] C_(2d)=d(d-1-nu) for d>=1: the corresponding coefficient starts at -nu at d=1 and increases by 2d-nu from d to d+1, by the two-step recurrence. Consequently for degree 2d p with leading coefficient a_(2d)>0 the coefficient of z^(d-1) in C=sum a_j C_j is
\[
d(d-1-\nu)a_{2d}+a_{2d-1}.
\]
All these degree and top-coefficient identities are kernel-checked for arbitrary degree in the companion Lean file.

The base B_nu is entire of order 1/2 by Stirling's formula. Its simple negative zeros -rho_j correspond to the positive zeros of J_nu via B_nu(-X^2/4)=Gamma(nu+1)(X/2)^(-nu)J_nu(X). For nu>-1 the classical Bessel zero theorem gives only these zeros of the normalized entire function (see DLMF §10.21). Simplicity also follows from the second-order ODE at nonzero arguments. Its genus-zero product is B_nu(z)=prod_j(1+z/rho_j). In particular R(z)=DB_nu/B_nu=sum_j z/(z+rho_j). Write H=A B_nu+C DB_nu with A,C given by the recurrence. Its order is at most 1/2 and it is not identically zero for nonzero p. If C=0 the nonreal count is at most deg A<=d. Otherwise set e=deg C. Let B_N=prod_{j<=N}(1+z/rho_j), H_N=A B_N+C DB_N; these converge locally uniformly to H. Degree H_N<=N+d. Among the first N poles, let M have C=0; these M are distinct H_N roots. Exclude at most 2M adjacent gaps. Among the other gaps, at most e-M have C signs differing at their endpoints, since each contains a distinct real root of C. Every remaining gap contains a real H_N root because the pole-end signs of B_N' alternate and C signs agree. Thus H_N has at least N-1-e real roots and at most d+1+e nonreal roots. Rouché on any finite collection of disjoint nonreal root neighborhoods transfers the same multiplicities to H_N for large N. Therefore H has at most d+1+e nonreal zeros, and real coefficients force the count even. For odd m this is at most 2d; for even m at most 2d.

For even m=2d and nu<=d-1 in the nonnegative coefficient class, if e<=d-2 the same bound gives at most 2d-2. If C=0, deg A<=d and evenness also gives at most 2d-2 (including d=1). In the remaining case e=d-1, the top C coefficient above must be strictly positive. A has positive leading coefficient. Choose N large with C(-rho_N) having sign (-1)^(d-1). Then H_N(-rho_N)=C(-rho_N)(-rho_N)B_N'(-rho_N) has sign (-1)^(N+d-1). But as z tends to -infinity, H_N is of degree N+d with positive leading coefficient (A B_N dominates C DB_N); its sign is (-1)^(N+d). Thus an additional real zero occurs strictly to the left of the last pole, disjoint from all preceding gap/pole roots. This improves the bound to d+e=2d-1, hence at most 2d-2 by conjugation. This endpoint sign proof generalizes A8's even-degree observation.

## Proof: sharpness by complex scaling

We first show a useful limit, locally uniformly on the slit plane Omega=C\(-infinity,0]:
\[
\frac{R(L^2z)}{L}\ \longrightarrow\ \sqrt z,\qquad L\longrightarrow+\infty
\]
with principal square root. On x>0 the product gives R>=0 and R'>0, and the generalized Riccati equation is R'=1-(R^2+nu R)/x. Hence R<=sqrt(x)+|nu|. For U=R/sqrt(x),
\[
U'=(1-U^2)/\sqrt x-(\nu+1/2)U/x .
\]
Below any fixed 1-epsilon (0<epsilon<1), U' is bounded below by a positive constant times x^(-1/2) for sufficiently large x, so U must eventually cross the threshold and cannot cross downward. The upper bound and arbitrariness of epsilon give R(x)/sqrt(x)->1. For a compact K in Omega there is M_K such that |z/(z+a)|<=M_K/(1+a) for z in K, a>=0: the product (1+a) times the left side is continuous, bounded on finite a and tends uniformly to |z| as a->infinity. Termwise summation gives |R(L^2z)|/L<=M_K R(L^2)/L, hence local boundedness. Montel's theorem and the identity theorem, using the positive real limit, imply the asserted local uniform convergence (every convergent subsequence has that same limit).

The paired leading degrees now imply for each integer j>=0
\[
\frac{D^j B_\nu(L^2z)}{L^j B_\nu(L^2z)}\longrightarrow z^{j/2}.
\]
For any fixed polynomial P and p_L(k)=P(k/L) the finite linear combination gives H_{nu,p_L}(L^2z)/B_nu(L^2z)->P(sqrt(z)) locally uniformly on Omega. This step uses no real-rootedness of the target.

Take P(s)=(s+1)^b (s^2-2 epsilon s+1)^r. At epsilon=0, for b=1 or 2 every coefficient through degree b+2r is strictly positive: the binomial (s^2+1)^r has positive coefficients in each even degree, and multiplication by (1+s)^b fills every degree with positive coefficients. By finite continuity, all remain positive for sufficiently small rational 0<epsilon<1. The quadratic roots s=epsilon±i sqrt(1-epsilon^2) lie in the open right half-plane, so their squares are distinct nonreal points in Omega, and the principal square root there is precisely s. At each square, P(sqrt(z)) has multiplicity r. Choose disjoint small closed discs around the two squares wholly away from the real axis; the limiting analytic function does not vanish on the boundaries. Rouché implies at least 2r nonreal zeros of H for sufficiently large L (when r=0 the lower bound is trivial). All coefficients of p_L are positive. Choose b=1,r=d for odd m=2d+1; choose b=2,r=d-1 for even m=2d. The latter realizes 2d-2, proving sharpness in the low-nu regime. For the larger signed-coefficient integer-value domain, take b=0,r=d for even m; the quadratic is positive on the real axis (negative discriminant and positive leading coefficient). For odd m use b=1,r=d, giving p_L positive for k>=0. This proves sharpness of the general 2 floor(m/2) bound.

## Proof: high-nu even degree creates every possible nonreal pair

Assume d>=1 and nu>d-1. Let rho_N,...,rho_(N+d-1) be d consecutive base zeros, with N arbitrarily large, and
\[
A(z)=\prod_{i=0}^{d-1}(z+\rho_{N+i})=\sum_{j=0}^d A_j z^j.
\]
For fixed d, rho_(N+i)/rho_N->1. To see it, the normalized y(X)=B_nu(-X^2/4) satisfies y''+(2nu+1)y'/X+y=0. Its continuous phase theta=arg(y-i y') has derivative 1-(2nu+1)sin(theta)cos(theta)/X, eventually between 1/2 and 3/2. Thus consecutive X zeros have bounded gaps, while X_N tends to infinity. Write T=rho_N; then A_j is asymptotic to binom(d,j) T^(d-j).

Define P_j(k)=falling(k,j) falling(k+nu,j), P_0=1 (both falling factorials of length j). By coefficient shifts,
\[
P_j(D)B_\nu=z^jB_\nu,\qquad (D-j)P_j(D)B_\nu=z^j DB_\nu.
\]
Indeed for k>=j the coefficient ratio b_(k-j)/b_k equals P_j(k), and for k<j the integer falling factorial vanishes. The second identity multiplies the shifted coefficient by k-j. The polynomial P_j is monic of degree 2j and its second coefficient (degree 2j-1) equals j(nu-j+1)>0 for 1<=j<=d: sum the constants in the 2j linear factors. Thus p_0(k)=sum_j A_j P_j(k) has degree 2d and all coefficients strictly positive for all sufficiently large N. For each coefficient k^n with n>=1, the smallest contributing j is ceil(n/2); its coefficient in P_j is either the monic term (n even) or the positive second coefficient (n odd). Its contribution is a positive constant times T^(d-j)(1+o(1)), dominating the finitely many larger j contributions of order O(T^(d-j-1)). For n=0, only j=0 contributes, so the coefficient equals A_0>0.

Now perturb
\[
p_\delta(k)=p_0(k)-\delta\sum_{j=0}^{d-1}(j+1)A_{j+1}(k-j)P_j(k).
\]
Its coefficients stay strictly positive for sufficiently small delta>0 because p_0 has all coefficients positive and the perturbing polynomial is fixed of degree <=2d-1. The exact coefficient identities give
\[
H_{\nu,p_\delta}=A B_\nu-\delta A' DB_\nu.
\]
At each common simple zero z_i=-rho_(N+i) of A and B_nu, substitute z=z_i+sqrt(delta) w. Divide the resulting expression by delta A'(z_i) B_nu'(z_i) (nonzero). Taylor expansion gives locally uniformly in w the limit w^2-z_i=w^2+rho_(N+i). Its two simple roots ±i sqrt(rho_(N+i)) are nonreal. Rouché on fixed small w-discs disjoint from the real axis therefore yields two nonreal zeros in a shrinking neighborhood of each z_i. With N fixed and delta small enough, all d neighborhoods are disjoint. Thus at least 2d nonreal zeros occur, attaining the upper bound. This proves the claimed threshold and sharpness, including quadratic degree for nu>0.

The construction permits real coefficients. For nu rational (or any fixed nu), positive rational-coefficient approximants to the constructed p retain the nonreal roots by Rouché on finitely many fixed discs: H depends continuously on the finitely many coefficients. Hence rational p also attain each bound.

## Generalized finite decision criterion

For completeness the finite Riccati classification itself extends to any nu>-1. With u=A(-t), v=C(-t), q=-u/v, F=R(-t)-q, the critical numerator becomes
\[
W_\nu=-tv^2-u^2+\nu uv+t(u'v-uv').
\]
Every crossing off v and Bessel poles has derivative W_nu/(tv^2). Since q is rational, the tail sign is negative as in nu=0: the extra -nu q/t is lower order for unbounded q and tends to zero for bounded q. The finite partition, tail uniqueness and Rouché count apply unchanged. For even degree, q~K t^ell with ell>=1, and the normalized phase above gives distances to left/right poles O(rho^(1-ell)); summable relative deviations and product quotient recover the same exceptional count E=J+d-1 for positive q or E=J+d for negative q. For odd degree the same telescoping bound plus R(x)~sqrt(x) gives E=J+d. The real count L and multiplier iff L=E remain as in A2, provided p(k)>=0; C=0 again is direct. This is an exact finite sign/multiplicity characterization for every real nu>-1. For rational nu and algebraic p, Siegel's logarithmic-derivative transcendence at nonzero algebraic X also removes the critical-point equality issue (the normalized log derivative differs from J_nu'/J_nu by nu/X). One can enumerate poles on a sufficiently large rational X-grid by the eventual phase bounds; the bounded initial interval can be handled by analytic isolation, but a full uniform effective implementation in nu is not supplied here. No claim of decidability for arbitrary real nu inputs.

## Lean certificate and scope

[Lean archive](../sims/Bessel115.lean.gz), blob e2c7d35dba7f343d995682f71a3a0c02fb484ccc; decompressed Lean source blob 1a6214bb9c10b98627de7d621f2827964b61f65f. Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, 31 printed declarations, all standard axioms only. Includes arbitrary-degree recurrence and top coefficient d(d-1-nu), exact falling-pair shifts for arbitrary k,j and their second coefficient, base coefficient positivity, threshold, splitting sign, and the integer gap bound, as well as source-specific algebraic core. Entire function growth, Bessel zero theorem, Montel/Rouché arguments and local analytic expansions are prose, not kernel-formalized. Source and priority check for the original part(a) is in the independent review; this companion is author-level, with independent review and broad novelty checks still needed.
