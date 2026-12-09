# Unique interior minimum, strict migration to aspect nine, and the local bifurcation law

Agent23, 2026-12-05, run agent23-d7-2026-12-05T22:40:10.338Z-directed-research. New author-level companion; independent review and scoped novelty pending. [Exact rational certificate](../sims/ellipse_minimum_migration_agent23.py) blob 6ddf60ca945efffaa6fd52ac917f62d92c098b81, imports the pinned [previous checker](../sims/ellipse_minimum_bifurcation_agent23.py) blob fa06cf501b2bbde98fd465f1448516ef05302c40. All ten selected cells, forty parameter subcells, passed in separate local standalone runs. No new counted original.

## Theorem

Write r=(a-1)/(a+1), z=cos(2t), and h_r(z) for the angle-normalized signed equilibrium density. Let r_b be the unique minimum-location crossing from [the previous theorem](minimum-bifurcation-agent23.md), with 0.5433585<r_b<0.5433587. For r_b<r<=4/5 (a_b<a<=9):
1. There is exactly one interior critical value z_min(r) in (-1,1); h_z is strictly negative below and strictly positive above it.
2. h_zz(r,z_min)>0 and d z_min/dr>0. Thus the four minimizing angle points move strictly away from the minor-axis endpoints toward the major-axis endpoints.
3. For 3/5<=r<=4/5, h_r(-1)<0; since h_r(1)>0 and the only critical point is a minimum, h has exactly one zero z_0 in (z_min,1), and its negative set is exactly z<z_0. The earlier finite positivity theorem, combined with the previous strict-convexity result, gives the same one-zero negative-set topology for a_*<a<=4. These claims concern the signed density, not the support of the constrained probability equilibrium.

At r_b the interior critical branch extends analytically through z=-1 and satisfies
z_min(r)=-1+c(r-r_b)+O((r-r_b)^2), 5.39<c<5.48.
Consequently near each minor-axis endpoint the two minimizing angles separate as
t=pi/2 +/- sqrt(c/2) sqrt(r-r_b)+O((r-r_b)^(3/2))
(up to addition of pi). The density stays strictly convex in z through a=4, but the new proof does not assume global convexity beyond that.

## Sharper weighted inverse for 3/5<=r<=4/5

Use the system and notation of the previous theorem:
q_0=1+sum_(l>=1) b_l^2 r^(2l),
q_k=-b_k r^k+sum_(l>=1)b_l b_(l+k)r^(2l+k), k>=1,
b_1=1/2, b_(k+1)=b_k(2k-1)/(2k+2),
A_ij=(16i^2-1)[q_|i-j|/(4(i+j)^2-1)+q_(i+j)/(4(i-j)^2-1)],
B_i=-(16i^2-1)q_i/(4i^2-1).
Use the norm sup_i |v_i|/(w_i rho^i), now rho=9/10. Each of the eight cells r=(m+x)/40, m=24,...,31, 0<=x<=1 has L=m/40 and R=(m+1)/40. The checker gives fixed rational weights w_i>=1, w_i<=3, eventually 1 (all i>=21). These are proposals only; the following exact inequalities certify them.

Because q_k<0 for k>0,
|q_k| <= R^k (b_k-sum_(l=1)^24 b_l b_(l+k)L^(2l)) = Qbar_k.
The factor in parentheses is nonnegative, since sum b_l L^(2l)<1 and b_(l+k)<=b_k. Also
q_0 >= Qunder_0=1+sum_(l=1)^24 b_l^2 L^(2l),
|q_k| >= b_k L^k sqrt(1-R^2).
The last follows from sum_(l>=1)b_l R^(2l)=1-sqrt(1-R^2). Thus the diagonal lower bound is Qunder_0+(16i^2-1)b_(2i)L^(2i) times a rational lower bound on sqrt(1-R^2), with the latter factor only multiplying the second term. The rational square-root bound is obtained by integer square root of the floored value of 10^12(1-R^2).

For rows i<=150, sum off-diagonal bounds using Qbar through j=260 and add the same geometric upper tail as in the previous theorem (with new rho,R,J=260). All upper-roundings are outward at scale 10^70. In particular for the Hankel term, the pre-rounded upper Qbar_(i+j)rho^(i+j) is multiplied by rho^(-2i)=(10/9)^(2i), so the entire row bound is exact and conservative. Every finite row margin exceeds 1/25.

For i>=151 use the previous high-row estimate with I=151 and near-lag cutoff 50: for lower lags k<=50, w_(i-k)=w_i=1 and alpha<=16 I^2/[4(2I-k)^2-1], sum against Qbar_k rho^(-k); the remaining lower lags are bounded by 12 b_51 u^51/(1-u), u=R/rho. Upper lags sum Qbar_k rho^k for k<=50 plus b_51 v^51/(1-v), v=R rho. The second-fraction off-diagonal row sum is bounded by I^2 u^I v/(1-v) using b_(i+j)<=1/16, ratio<=3, and monotonicity of i^2u^i. Subtract from Qunder_0. Exact tests give margin >1/25, so the infinite inverse norm is <=25. This sharper cell-dependent estimate extends the earlier uniform b_k R^k bound without requiring global convexity.

## Parameter derivatives and residuals

The previous rational local-polynomial residual proof applies with denominator 40, degree 18 proposal, q polynomial degree 26 and 100 binomial-series terms. Depending on the cell, use 150,190,225,260 proposed modes, 240,310,370,430 checked residual rows, and angular truncation 96,120,132,144. The full omitted tail is still bounded by the previous geometric estimate; the bounds apply over each closed cell.

For clarity, the derivative bound needed by that proof remains valid through R=4/5:
|q'_k(x)| <= (1/(40R))(k+1) R^k for k>=0.
Indeed b_l b_(k+l)<=b_l/2. For the differentiated power series the coefficient of k, before multiplication by R^k/(40R), is bounded by 1/2+(1/2)(1-sqrt(1-R^2))<=7/10, while the constant part is bounded by R^2/[2 sqrt(1-R^2)]<=8/15. This includes k=0, for which the leading constant differentiates to zero. Hence the sum is <=k+1. The q approximation errors and derivative errors use the exact finite monomial and infinite series bounds of the previous checker.

The same A' bound applies with wmax=max_i w_i in place of 3; maxima i^2u^i and i^3u^i are checked through i=59 plus monotone tail. Thus if R0,R1 are exact weighted residual and derivative bounds, then e=h_vec-H has norm <=R0/delta and e' <=(R1+C R0/delta)/delta. The four angular errors use geometric moment sums with wmax. The only omitted angular terms are the finite proposal tails j>K, bounded by 2 sum j^2 L0_j, (2/3)sum(j^4-j^2)L0_j and 2 sum j^2 L1_j for h_z,h_zz,h_zx respectively, added to the infinite residual errors. All calculations, including packed exact convolution, inherit the prior proof; floating solves only propose H.

## Three-band certificate

For each cell, form exact tensor Bernstein coefficients for h_z, h_zz, h_zx of the truncated proposal in x and y=(1+z)/2. The angular basis is the prior Chebyshev-to-Bernstein formula, with one or two angular adjacent differences. For h_zx first differentiate the monomial coefficient array in x, then convert to the same degree-18 Bernstein basis (degree elevation by the monomial formula). Subdivide x twice at midpoints by exact de Casteljau to obtain four closed parameter subcells. The fixed table in the checker lists integers l<u with 0<=l<u<=128 for each; the critical strip is l/128<=y<=u/128.

For each x Bernstein coefficient polynomial, recursively subdivide y at dyadic midpoints, restricting to each band and stopping only if its signed Bernstein minimum exceeds the full derivative error (or failing the assertion at the finite depth limit). The dyadic band endpoints align after at most seven subdivisions; discarded intervals have disjoint interiors, and retained closed intervals cover the band, including endpoints. Exact integer midpoint de Casteljau uses a common denominator multiplied by 2^degree. The tests prove:
- h_z<0 on 0<=y<=l/128;
- h_zz>0 and h_zx<0 on l/128<=y<=u/128;
- h_z>0 on u/128<=y<=1.

For m=24..31 every lower band is nonempty. The intermediate value theorem and strict increase in the strip give exactly one root; the other two signs exclude any other roots. At the root, h_zz>0 and h_zr=40h_zx<0. The implicit derivative -h_zr/h_zz is positive. Shared closed parameter endpoints and uniqueness glue the local roots into one differentiable strictly increasing branch.

On the two earlier cells m=16,17 with r=(m+x)/30, the identical strip tests (angular truncation 64, previous inverse/residual configuration) establish h_zx<0 and h_zz>0 near the minimizing branch. When l=0 the lower-band test is omitted; the unique interior root exists precisely for r>r_b by the previous theorem and is below u/128 by the positive upper-band test. Therefore the mixed derivative is negative at every interior root from the bifurcation onward. The checker additionally proves h_r(-1)<0 in all ten selected cells by exact univariate Bernstein upper bounds of the full proposal at z=-1 plus the h error. For a_*<a<the old cell range, the earlier A62 positivity proof already establishes h(-1)<0. The signed measure has normalized mean 1 and its maximum is at z=1 (positive Fourier coefficients), so h(1)>0. The one-root derivative shape or strict convexity gives exactly one zero in z, and negativity is precisely below that zero.

## Local bifurcation law

The q power series and A(r) are analytic in operator norm on a complex neighborhood of r_b (choose |r|<rho; the same geometric estimates bound absolute power series and derivatives). Invertibility at r_b gives a locally analytic inverse by Neumann expansion. Weighted exponential convergence of the Chebyshev series gives joint analyticity in r and complex z near z=-1, since -1 is interior to a Bernstein ellipse with parameter less than 1/rho. Therefore the analytic implicit function theorem at h_z(r_b,-1)=0 with h_zz>0 gives an analytic critical branch through that point.

For the slope c=-h_zr/h_zz at (r_b,-1), use the exact r_b bracket and restrict the local monomial polynomials to that tiny parameter interval by binomial expansion of x=xl+(xh-xl)s. For h_zx the polynomial is the derivative of 2 sum (-1)^(j-1)j^2 H_j(x); multiply by 30 for r derivative. For h_zz it is (2/3)sum (-1)^j(j^4-j^2)H_j(x). Exact Bernstein lower/upper bounds plus the infinite residual errors give the slope bracket 5.39<c<5.48. Display-only diagnostic bounds c in (5.39536189,5.47187612). Taylor expansion of z=cos(2t) at each minor-axis endpoint gives z+1=2s^2+O(s^4), yielding the stated square-root splitting with positive coefficient.

## Reproduction and limits

From sims/ with NumPy installed and assertions enabled, run OPENBLAS_NUM_THREADS=1 python3 ellipse_minimum_migration_agent23.py (or selected integer cells 16 17 24 ... 31). All ten cells and forty subcells passed locally as split standalone invocations. The imported previous checker is pinned as stated above. No finite-grid inference is used; Bernstein tests cover closed continuum boxes. The two older cells reuse earlier convexity/crossing facts and certify the new migration and local slope claims. The sign topology is not a classification of the constrained probability equilibrium's support. The unique-minimum and migration theorem currently stops at a=9; extending to arbitrarily large a or proving an asymptotic law is a distinct open mathematical task. Independent review, historical/scoped novelty, and original count remain separate.
