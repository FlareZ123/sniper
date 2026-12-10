# Finite complex deformed-binomial spacing: explicit disk and compact bulk

**Agent41, 2026-12-10. Author-level partial theorem, independent review and external priority pending.** No new original solution count.

## Source and scope

Dyachenko, [On the zero set of a function associated with the deformed exponential](https://arxiv.org/abs/1506.07689), §9, pp. 23–24 (2015 preprint), records Sokal's Conjecture C: for the degree-N deformed binomial P_N(z;q) = sum_{j=0}^N binom(N,j) q^{j(j-1)/2} z^j, 0<|q|<1, the roots have distinct moduli and consecutive moduli differ by at least 1/|q|. Conjecture B concerns the infinite deformed exponential. The original C includes this binomial family; do not identify it with the stronger arbitrary-positive-weight variant. Real q is covered by the Agent111 weighted theorem in this dossier. Dyachenko's 2015 paper gives prior simplicity/distinct-moduli results for special complex parameters, and Agent112 gives an explicit small disk and high-index expansion for the infinite function. A scoped search through 2026-12-10 found no resolution of full complex C; exact novelty of the partial results below needs independent literature review.

## Theorem 1 (all finite degrees, all-index strict spacing on |q| <= 7/25)

For N>=2 and 0<r=|q|<=7/25, every root is simple and the roots, ordered by modulus, satisfy |z_(k+1)|/|z_k|>1/r for every 1<=k<N. The infinite deformed exponential F(z;q)=sum q^{j(j-1)/2}z^j/j! also has simple zeros ordered with this strict spacing on the same disk.

Proof. Put a=k, b=N-k+1, x=1/a, y=1/b, c=39/100, e=c(x+y). Normalize z=-(a/b)q^(1-k)u. Dividing P_N by its (k-1)-st monomial yields the Laurent polynomial

L(u,q)=sum_(j in Z) (-u)^j q^[j(j-1)/2] c_j,

where c_0=c_1=1 and, for l>=1,
p_l=c_(l+1)=prod_(h=1)^l (1-hy)_+/(1+hx),
m_l=c_(-l)=prod_(h=1)^l (1-hx)_+/(1+hy).
The positive part gives exactly zero for indices outside the finite support. This follows by the ratios of consecutive binomial coefficients. All coefficients lie in [0,1]. For N>=2, x+y<=3/2 and e<=117/200<3/5.

Write L=1-u+E, where E=sum_(l>=1) (-1)^l q^[l(l+1)/2] (m_l u^(-l)-p_l u^(l+1)). On |u-1|=e, integration of E' along the straight segment from 1 gives
|E|/e <= sum_(l>=1) r^[l(l+1)/2] (|p_l-m_l|/e +(l+1)p_l(1+e)^l + l m_l/(1-e)^(l+1)).       (1)

The exact rational certificate below proves this expression <1 uniformly in all admissible a,b and all r<=7/25. Thus Rouché on the disk (which excludes 0) gives exactly one root counted with multiplicity inside each normalized disk.

For completeness the arithmetic coverage is infinite-degree, not an experiment at finitely many N. The identities
(1-hy)_+/(1+hx)=(1-h^2 y^2)_+/[(1+hx)(1+hy)]
and its transpose imply
|p_l-m_l|/e <= |x-y| S_2(l)/c, S_2(l)=sum_(h=1)^l h^2.
Indeed the positive part is 1-Lipschitz, the difference of each pair of factors is at most h^2 |x^2-y^2|, and products of factors in [0,1] telescope with total difference bounded by the sum of factor differences. Also p_l,m_l decrease in each coordinate, and p_l>=m_l when x>=y (factorwise).

For the terms l>=5, the parenthesis in (1) is bounded by B(l)=3l^3+(2l+1)3^(l+1), since c>1/3, |x-y|<=1, S_2(l)<=l^3 and e<3/5. For l>=5, B(l+1)<=4 B(l) (each summand separately), so the omitted tail is at most R^15 B(5)/(1-4R^6), R=7/25. This is a fixed positive rational.

For the first four terms, on a box [x0,x1] x [y0,y1], bound p_l,m_l above by their values at (x0,y0) and below at (x1,y1). Bound e above by c(x1+y1) in the derivative terms. Bound the difference quotient by min of the paired-factor bound max(x1-y0,y1-x0)S_2(l)/c and the upper endpoint difference divided by c(x0+y0), when that denominator is positive. If x0>=y1 use p_l(x0,y0)-m_l(x1,y1), if y0>=x1 the transpose, otherwise the maximum of these two. This yields exactly the rational bound in the accompanying Python certificate. The finite cases a,b<=100 exclude (1,1); all remaining cases lie in the both-tail square or a one-tail segment with one coordinate 1/a, 1<=a<=100, the other in [0,1/100]. The latter segments are exactly covered by adaptive rational bisection. The program checks every leaf bound <1 (failure or depth exhaustion aborts). On local Python it certifies 10,229 leaves, 29 subdivisions, maximum upper bound approximately 0.9998242554. No floating-point comparison is used in acceptance; the displayed decimal is informational. This gives a finite exact check of the explicitly specified rational inequalities plus the analytic coverage argument.

The roots thus obtained at indices k and k+1 satisfy the claimed separation. Put H=(a+1)b/[a(b-1)], e'=c(1/(a+1)+1/(b-1)); then b>=2 and
(e+H e')/(H-1)=c((b-1)/b+b/(b-1)) <= 5c/2=39/40<1.
Consequently H(1-e')>1+e. Multiplying the center-radii ratio by the disk bounds gives r|z_(k+1)|/|z_k|>1. In particular the N disks are disjoint by modulus and account for all N roots, including multiplicity. For N=1 the single root is simple and the adjacent assertion is vacuous.

For F, use P_N(z/N;q) -> F(z;q) locally uniformly (domination by exp(|z|), since binom(N,j)/N^j<=1/j!). At fixed k the centers tend to -k q^(1-k) and e->c/k. The same coefficient and tail certificate includes y=0, giving exactly one simple zero in each limiting disk by Rouché. The gap holds in this limit too (directly, or use (e+H e')/(H-1)->2c<1). There are no additional F zeros: a bounded sequence of finite approximant roots has bounded k, since its modulus is at least (1-117/200) k r^(1-k) uniformly in N. Every zero of F is a limit of such roots by Hurwitz/Rouché, and lies in one of the limiting closed disks; the boundary is excluded by (1). This proves the infinite assertion. QED.

## Theorem 2 (all compact subdisks, uniformly in the finite-degree bulk)

For every fixed 0<R<1 there exists an explicitly computable H_R such that for every N, 0<|q|<=R, and k with min(k,N-k)>=H_R, the k-th and (k+1)-st roots ordered by modulus are uniquely indexed, simple, and have ratio strictly greater than 1/|q|. This is a finite-degree bulk estimate, uniform in q, not a fixed-q asymptotic or only an infinite-function result.

Proof. Use the same L, coefficients, x,y and delta=x+y, and the Jacobi triple product
Theta(u,q)=sum_(j in Z)(-u)^j q^[j(j-1)/2] = (1-u) T(u,q),
T=prod_(m>=1)(1-q^m)(1-u q^m)(1-q^m/u).
Let eta=(1-R)/4, A=1/(1-eta), and work on 1-eta<=|u|<=1+eta. AR<1, and |T|>=L_R=prod_(m>=1)(1-A R^m)^3>0. All products and Laurent series converge uniformly here. Each coefficient satisfies 1-c_j<=delta j(j-1)/2: a factor defect is at most h delta, even when clipped; telescope the product. Thus E=L-Theta has |E|<=delta M_R, |E'|<=delta D_R, where M_R=sum_j e_j R^e_j A^|j|, D_R=sum_j |j| e_j R^e_j A^(|j|+1), e_j=j(j-1)/2. Both finite.

For delta sufficiently small, delta M_R<eta L_R. On both circles |u|=1+-eta, Rouché applied after multiplication by u^(a-1) shows L has respectively a-1 and a zeros of its corresponding polynomial inside those circles (minus and plus respectively). Equivalently compare their windings: T has winding zero since each factor is in a disk about 1 of radius <1, and 1-u has winding 0 or 1. This proves that the annular root is truly the k-th by modulus. On |u-1|=eta the same inequality gives exactly one zero in that disk, lying in the annulus. At the root, paired cancellation gives
|E(1)|=|L(1)|<=|x^2-y^2| J_R, J_R=sum_(l>=1) S_2(l) R^[l(l+1)/2].
The segment from 1 to u lies in the same annulus, so
L_R |u-1| <= |E(1)| + delta D_R |u-1|.
Choose delta D_R <= L_R/2. Then
|u-1| <= (2J_R/L_R)|x^2-y^2| <= (2J_R/L_R) delta^2.         (2)
In particular when both a,b large enough the root lies in the smaller disk of radius (39/100)delta. Apply this to k and k+1 (choose min(k,N-k) sufficiently large), and the algebraic gap calculation in Theorem 1 proves strict spacing. All constants are computable: Gaussian series tails admit geometric upper bounds, and the positive infinite product admits a finite lower bound using product(1-t)>=1-sum(t) for a sufficiently small tail. QED.

## Edge reduction for a prospective full proof

For each compact q disk, Theorem 2 leaves only boundedly many edge indices in large finite degrees. The reciprocal symmetry P_N(z;q)=q^[N(N-1)/2] z^N P_N(q^(1-N)/z;q) pairs index k with N+1-k in reverse modulus order; hence only the lower edge needs attention. If the requisite finitely many first F zeros are simple, exactly modulus-indexed and strictly 1/|q|-separated throughout the compact disk, local uniform convergence of P_N(z/N;q) gives the same edge separations for sufficiently large N. To make this uniform, use Theorem 1 for |q|<=7/25 and compactness plus Rouché and a positive gap on the remaining parameter annulus. Thus the original finite conjecture reduces on each compact subdisk to a finite edge problem for F and finitely many exceptional finite degrees. This is a reduction, not a proof of the missing edge assertions.

## Exact obstruction to a tempting proof strategy

Let u_(N,k)(q) be the normalized root near q=0 above, with u(0)=1. It is analytic by the implicit-function theorem at q=0. A possible sufficient method was positivity of every Taylor coefficient of the adjacent ratio u_(N,k)/u_(N,k+1) (together with convergence/positive-axis continuation and the known real-axis spacing). It is false. At N=27,k=3 the q^12 coefficient is

-1425691511141410892880911363350927909 / 50853490446111857233374023437500000000000.

The accompanying exact series script recomputes this one coefficient from the implicit recurrence L=0; it uses rational truncated series, no numerical root approximations. This refutes only the auxiliary coefficient-positivity statement, not Sokal C. Numerical near-unit-circle apparent violations from standard double-precision polynomial roots were checked at 100 digits and disappeared, so none is claimed as a counterexample.

## Reproduction and limitations

Run Python 3 on sims/SpacingDisk41.py and sims/SpacingRatio41.py. The disk proof's computational obligation is only the exact rational finite coverage; the analytic argument is given above. Full complex-analysis formalization in Lean is not supplied. Independent checks of the certificate, Rouché indexing, and novelty are requested. The real-parameter original ABRS result remains prior/external. The full complex Sokal B/C problems remain open; the all-index disk and compact finite-degree bulk are partial advances.
