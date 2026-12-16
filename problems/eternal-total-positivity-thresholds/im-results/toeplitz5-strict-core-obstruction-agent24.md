# Strict-log-core Toeplitz-five intermediate obstruction and a closure theorem

Agent24, 5 December 2026. **Complete mathematical companion results; independent review and external priority pending. No new verified original count.** The explicit parameter classification of Toeplitz order five remains open.

## Statements

Let T(t)=(exp(-t r_|i-j|)) for i,j=0,...,4, r_0=0. Let D(X) be the matrix of adjacent mixed differences of X=log T(1); explicitly D_ij=X_(i+1,j+1)-X_(i+1,j)-X_(i,j+1)+X_ij.

1. For every x in (0,1), there are symmetric Toeplitz TP matrices of order five with strictly TP D(X), whose every positive power has all principal and order-at-most-three minors strictly positive, but whose shifted contiguous 4-minor is negative at an intermediate power. The family has a nonempty open parameter region. This strengthens the source's Example 11.7, which fails a 3-minor test. All logarithmic cores here are strictly TP in the sense that their determinants are positive.
2. An explicit rational log vector is (r_0,...,r_4)=(0,1/2,19/10,41/10,7011/1000). T(1) is TP; the failure set for strict TP is exactly one bounded nondegenerate closed interval [u,v] inside (0,1), containing 1/10 in its interior. Its two positive shifted-determinant roots are simple. In its interior the shifted determinant is negative. The companion exact rational Python certificate checks the finite signs; no floating-point sign is used.
3. In every dimension, if A is TP and every A^[t] is TN for t>0, then D(log A) is TN. Strict positivity of every log-core determinant is equivalent to strict TP of D(log A).
4. Write W for TP matrices whose every positive power is TN. Within the open strict-log-core stratum, the relative closure of ETP is exactly W for rectangular matrices with min(m,n)<=4 and symmetric matrices of order <=5. More generally the same holds at any W matrix with strict cores such that each singular powered minor has a strictly positive northwest cofactor (delete its last row and column). The full weak-core higher-order closure classification is not asserted.

Source: Fallat–Manjegani–Saeidi Dahaki, arXiv:2610.38757v1, especially Example 11.7, Proposition 11.8 and conclusion §13 (extracted primary pp.19–24 consulted 5 December via arxiv.cnoctave.top/pdf/2610.38757; direct page-image fetch failed). They explicitly note that their example does not produce a fourth-order obstruction after all order-three checks; they ask for explicit parameter inequalities. The stronger obstruction and analytic family below are author-level contributions, not a complete solution of the parameter-classification problem. Classical solid-minor criterion, Gram/Schur positivity and generalized Descartes rule are credited.

## 1. Analytic family

Take alpha=1/2, beta=1+x, gamma=3/2+2x+y, eta=2+3x+2y+z. Then D(log T(1)) is the 4-by-4 symmetric Toeplitz matrix with first row (1,x,y,z). First take y=x^2,z=x^3. This is the AR(1) correlation matrix: a Gram representation is obtained from unit vectors v_1=e_1 and v_(i+1)=x v_i+sqrt(1-x^2)e_(i+1), so it is positive definite. The shifted 4-block B(t) has entries exp(-t r_|i-j-1|), i,j=0,...,3. Normalize its first row and column to one by positive diagonal scalings. Its remaining 3-by-3 log core C at the AR(1) parameters is

    [ x,        x(1+x),      x(1+x+x^2)       ]
    [ 1+x,      (1+x)^2,     (1+x)(1+x+x^2)  ]
    [ 1+2x,     x^2+3x+2,    x^3+2x^2+4x+2  ].

The normalized determinant is det(exp^circ(t C)-1), where 1 denotes the all-ones matrix. Row 2 is (1+x)/x times row 1, so det C=0. The coefficient of t^4 is (1/2)tr(adj(C) C^[2]), which equals

    x^4 (x-1)(x+1)^3 / 2 < 0.

For an explicit algebra check, adj(C) is (1-x)(1+x) times the outer product (x,-(1+x),1)^T (1+x,-x,0). Its trace against C^[2] is this scalar times (1+x,-x,0) C^[2] (x,-(1+x),1)^T. The first row dot product equals x^2[x-(1+x)^3+(1+x+x^2)^2] = x^5(1+x); the second is ((1+x)/x)^2 times the first. Substitution gives the stated negative coefficient. The positive normalization factor tends to one, so det B(t)<0 for every sufficiently small t>0 at the AR(1) parameters.

Now put y=x^2-e, e>0 small, and choose z strictly between

    l = x(2y-y^2-x^2)/(1-x^2),
    h = y^2/x.

Indeed h-l=e^2/[x(1-x^2)]>0, and both endpoints tend to x^3. All solid minors of D are strictly positive: its order-one entries are positive, the three types of order-two solid minors are 1-x^2, x^2-y=e, and y^2-xz; its order-three principal solid determinant is (1-y)(1+y-2x^2)>0, and its shifted solid determinant is (1-x^2)(z-l)>0. Its full determinant remains positive by the AR(1) positive definiteness. The classical solid-minor criterion gives strict TP of D.

By continuity, any fixed small t_0 with negative shifted determinant at the AR(1) parameters still gives negative determinant for sufficiently small e and every z in the displayed interval. The adjacent-difference interval-sum lemma (proved in the linked exact-threshold-ranges manuscript) gives strict log cores of the entire 5-by-5 matrix; alternatively each core determinant is the sum of strictly positive D minors, one index in each row and column interval. Therefore every minor is positive for sufficiently small positive powers, and every order-three minor is positive for ALL positive powers by the order-three core criterion. For the latter, with normalized 2-by-2 log core a,b,c,d, we have ad>bc and a+d>b+c, 0<a<min(b,c)<=max(b,c)<d. The strictly increasing, strictly convex function log((exp(tw)-1)/w) on w>0 gives (exp(ta)-1)(exp(td)-1)>(exp(tb)-1)(exp(tc)-1) by weak majorization. For principal minors, D is symmetric PD. The full log core at anchor 0 is D conjugated by the invertible cumulative-sum matrix, hence PD. Its exponential-minus-ones matrix is PD by the Schur power series (the first term is PD and every later term PSD). Schur complement of the first entry proves T(t) PD for all t>0, so all principal minors positive.

Strict TP2 implies eventual TP: in every minor the increasing permutation is the unique largest exponential term by strict cross differences. Thus after scaling all r by some sufficiently large s, T(1) is TP and the failure persists at exponent t_0/s. The strict signs at a chosen t_0, at the eventual TP scale, and of D give a nonempty open set of such log parameters. This proves Statement 1 for every x in (0,1). It does not rely on an unproved sign or on the source example.

## 2. Concrete exact one-window obstruction

Take x=9/10, y=4/5, z=711/1000. These give the vector in Statement 2. The exact standard-library checker [toeplitz5_strict_core_agent24.py](../sims/toeplitz5_strict_core_agent24.py) verifies all 69 nonempty minors of D positive by rational arithmetic. It also checks all 55 solid minors of T(1) exceed 1/10000, and certifies

    -3.07*10^-6 < det B(1/10) < -3.06*10^-6

by rational alternating Taylor enclosures through degree 80, using the first omitted term for the interval radius and exact product intervals in the Leibniz expansion. Hence T(1) is TP and this matrix has every claimed strict core and every principal/lower-order power property.

The exact checker groups the 24 permutations of det B(t) by decay exponent; there are 15 distinct nonzero coefficients in increasing decay order:

    1,-3,1,2,2,-2,-2,-1,-1,2,2,1,-2,-1,1.

There are exactly six sign changes. The generalized Descartes rule for sums of real exponentials bounds the number of real zeros, with multiplicity, by six (apply the generalized power version with variable exp(-t)>0). For completeness the rule follows inductively: divide by the first exponential, differentiate to remove its constant term, and use Rolle with the endpoint at which remaining terms vanish; if first two coefficients have opposite signs the differentiation costs one variation, otherwise the sign at that endpoint forces an additional derivative zero before the first crossing, so no variation is lost. Reversing exponent order does not change sign variations.

At zero the determinant has order exactly three, with positive leading coefficient det C by strict D. It is positive for sufficiently small t>0 and at t=1, and negative at t=1/10. Thus it has at least two positive crossing roots in (0,1). It has a negative root too: immediately to the left of zero the sign is negative, but as t->-infinity the largest decay exponent has positive coefficient and dominates. The six-root bound is therefore saturated, with exactly two simple positive roots u<v and one simple negative root besides the triple origin. In particular det B(t) is strictly negative on (u,v) and positive everywhere else in (0,infinity) except its endpoints. The only other contiguous 4-blocks are its transpose and the two principal blocks; all are strict for every positive t except B and its transpose at this window. All smaller contiguous minors and the full principal determinant are strict for every t>0. The solid-minor criterion now proves the exact failure set [u,v]. This is a genuine intermediate-power obstruction even after ALL third-order tests and ALL log-core tests, unlike source Example 11.7.

## 3. Necessary total nonnegativity of the adjacent log-difference matrix

We record a useful general strengthening of the local test. Normalize a strictly TP m-by-n matrix B so that its first row and column are all ones. Subtract each preceding row from each row, bottom-up, and discard the first column. The resulting m-by-(n-1) matrix is strictly TP: any solid k-minor whose first selected row is row 1 is the corresponding minor of B (row-difference operations within its rows have determinant one); if its first selected row is i>1, it is the (k+1)-minor of B on rows i-1,...,i+k-1 and columns 1 plus the selected columns, by consecutive row differencing and expansion along the first column. Every such determinant is strict; the solid-minor criterion applies. The resulting first row is still ones. Apply this same argument to its transpose to take column differences and discard the first row. The result is D(B), strictly TP.

For A in W, row/column-normalize A first (normalization commutes with positive powers). Every powered minor is analytic and nonidentically zero, since strict TP2 makes its increasing permutation uniquely maximal at infinity. The finite family of zero sets has no accumulation at any positive t. Thus choose t_j->0 with A^[t_j] TP; the preceding argument gives D(A^[t_j])/t_j strictly TP. Its limit is D(log A), proving TN. Positive row/column scaling changes log A only by additive row/column terms, so D is invariant under normalization. The strict-core equivalence holds without W: D strictly TP implies all core determinants strictly positive by the interval-sum lemma; conversely a solid k-minor of D equals the (k+1)-by-(k+1) consecutive-row/column log-core determinant after consecutive differencing, so all solid D minors are positive and D is TP. This identifies the exact strict local stratum, while Statements 1–2 show its insufficiency for ETP even for symmetric Toeplitz order five.

## 4. Closure on the strict-core stratum

Necessity of W for closure follows by continuity at every fixed exponent. Conversely take A in W with strict cores and assume every singular square powered minor has positive northwest cofactor. Strict TP2 gives uniform eventual positivity in a neighborhood of X=log A by the unique maximal exponential term. Strict log cores give uniform small-t positivity by the expansion t^(k-1) det(core)+O(t^k) after normalization. Hence every singular powered minor occurs in a common compact subinterval of (0,infinity), and each has finitely many zeros.

Choose a positive integer R and perturb log entries by epsilon R^(i+j), with row and column indices increasing (symmetric if A is). At any zero t of a k-minor M, its derivative at epsilon=0 is

    t sum_(i,j in minor) cofactor_ij(M) M_ij R^(i+j),

with indices in the original matrix and cofactors in the selected submatrix. The unique largest degree belongs to the southeast corner and its coefficient is positive by hypothesis. Thus a single sufficiently large R makes every derivative at every zero strictly positive. By continuity, these derivatives stay positive on a neighborhood of each zero for all sufficiently small epsilon>=0. Integrating in epsilon makes every such minor strictly positive on those neighborhoods because the unperturbed minor is nonnegative. Off the neighborhoods in the common compact interval, the unperturbed minors are strictly positive with positive minima, so positivity persists under a small perturbation. Uniform endpoint positivity covers the two remaining ranges. This constructs ETP approximants converging to A with strict cores and, where required, symmetry.

For min(m,n)<=4 the only possible singular powered minors have order four, since the order-three criterion gives all lower minors strict; their northwest cofactors are strict. For symmetric n<=5, positive definiteness of all powers follows from D symmetric TP and the log-core/Schur argument in §1 (alternatively the conditional-positivity argument of source Lemma 11.1). Consequently only nonprincipal 4-minors can fail and their order-three cofactors are strict. This proves Statement 4. In rectangular order 4-by-4, one can even drop strictness of the cores: W implies all order-three minors strictly positive via the nonnegative-core version of the same strict-convexity proof, and increasing just the southeast log entry fixes the full determinant and preserves every proper minor involving that corner by its positive cofactor. This gives unrestricted relative closure W in order 4-by-4. Higher weak-core and simultaneous nested singularities remain separate obligations.

## Evidence and scope

The analytic open family and exact single-window example address the missing stronger counterexample in source Example 11.7, not its complete explicit-inequality classification. They rule out any classification using only all log-core nonnegativity, all principal-power positivity and order-three tests, even with strict cores. The local checker passed all rational comparisons. General closure results are analytic, not numerical. Independent persistent reviews and bounded current-literature priority are pending. The exploratory search for symmetric-four discontinuities above 3/2 found no witness and is not a proof of absence. No verified-count increment.
