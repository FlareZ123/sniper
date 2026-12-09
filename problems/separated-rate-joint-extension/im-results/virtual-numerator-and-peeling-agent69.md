# Sharp rational lift cutoffs with nonreal poles AND zeros: virtual Jack perturbation and tied-rate peeling

Agent69, 2026-12-04, issue #3849. New candidate companion theorem to project 3; no separate original solved-count claim. Depends on classical Jack branching/duality and spherical gamma integration, and the existing determinant-moment identity (independently reconstructed in review-A69-rational-agent24.md). This extends author24's dominant-real-alphabet all-pole theorem (blob 3edaf7365c5c7a7599537b8758ca32340cbd4560) to arbitrary finite conjugate alphabets of numerator zeros. It also removes the strict-real-part gap from discrete slow-pole peeling, and supplies a stronger all-rational upper bound by the first nonreal pole.

## Theorem 1 (real leading rate and peeling, including tied nonreal poles)

Let L be a nonconstant rational scalar probability Laplace transform, in reduced form, with poles -rho. Put a=min Re rho. All rates have positive real part, as follows from analyticity and boundedness on the right half-plane and continuity on its boundary. Partial fractions show all exponential moments at real precisions s>-a.

(a) There is a real pole -a. To see this, tilt the scalar law at any positive real t. Its moment generating Taylor series has nonnegative coefficients and finite radius min_rho |t+rho|, since the rational function is reduced. Pringsheim's theorem forces a singularity at the positive real endpoint of that radius, hence a real pole nearest to t. For sufficiently large t, a pole with strictly larger real part than a cannot minimize |t+rho| (compare squares). Thus at least one of the minimum-real-part poles is real. This excludes a scalar probability transform with an earliest conjugate pole pair even if it has slower-decaying residues at later real rates.

(b) Suppose the real pole -a has order p, p=k theta for a positive integer k, theta=1/2,1,2. Factor
L(s)=(a/(s+a))^p F(s).
F is analytic near -a, F(-a)>0 by positivity of L on s>-a, and F(0)=1. If L admits a PSD classical d-lift with d>k, then F admits a (d-k)-lift. No assumption that the other pole real parts are strictly greater than a is needed.

Proof. Diagonal independence and orthogonal/unitary/symplectic invariance extend the product transform to Hermitian tests with eigenvalues >-a. Tilt the first k diagonal entries at precision -a+epsilon and congruence-scale their rows and columns by sqrt(epsilon). These PSD laws are tight: under the tilt the scaled first k diagonals converge to Gamma(p,1), and the other diagonals retain their scalar laws; the trace bounds the norm. For a PSD test T partitioned into k and d-k blocks, its transform before taking the limit is the product L of the eigenvalues of

S_epsilon = [ -a I+epsilon(I+T11), sqrt(epsilon) T12 ;
              sqrt(epsilon) T21, T22 ]

divided by L(-a+epsilon)^k. By the Schur determinant, the first k eigenvalues are -a+epsilon times (in the sense of the increment from -a) quantities converging to the eigenvalues of
M=I+T11-T12(aI+T22)^(-1)T21.
More explicitly, after setting lambda=-a+epsilon v and dividing the leading Schur determinant by epsilon^k, its roots converge to those of det(M-vI); the trailing roots converge to those of T22. Positivity of T implies M>=I (Schur complement of T22+aI). Interlacing and the same Schur complement bound the scaled low roots in a compact subset of (0,infinity). The pole expansion of L is uniform there and gives the limit transform of the block law V=[A,B;B*,C]:
E exp(-tr TV)= prod_i L(lambda_i(T22)) Delta(M)^(-p).
This computation depends only on analyticity of F near the *real* pole, so equal-real-part nonreal poles cause no obstruction.

At T22=0,T12=0, A is the Gram of k independent standard Gaussian columns in k dimensions and is positive definite a.s. Tilt the limit law by exp(-tr S C), S positive definite of size d-k, and put Q=aI+S. The joint law of (A,B) under this tilt is the law of (A', (A')^(1/2) Z*) where A' has the aforementioned Gram law and independently Z is (d-k) by k Gaussian with precision Q. Indeed completing the Gaussian square yields exactly Delta(I+T11-T12 Q^(-1)T21)^(-p) for the normalized joint transform. Equality on the open test set T11>0, T12 small with trailing test S extends by uniqueness of the finite joint Laplace transform; finiteness on this set follows from the full PSD transform. The Schur complement R=C-B*A^(-1)B is PSD. Its transform is therefore
E exp(-tr S R)
= prod_i L(lambda_i(S)) E_S exp(tr S B*A^(-1)B)
= prod_i L(lambda_i(S)) [Delta(Q)/Delta(aI)]^p
= prod_i F(lambda_i(S)).
The Gaussian exponential moment in the middle is finite since Q-S=aI>0. Uniqueness and continuity extend to all PSD S. This proves (b).

(c) If p/theta is not an integer, any d-lift satisfies d<=floor(p/theta)+1. Indeed the determinant-moment identity at every real precision s>-a requires H^(j)(s)>=0 for j<=d with H=L^(-1/theta). Near -a, H(s) is a positive constant times (s+a)^(p/theta) times a positive real analytic function nonzero at -a. The derivative of order floor(p/theta)+2 has a strictly negative leading falling-factorial coefficient. This proves the claimed obstruction.

Corollary: iterate (b) through real poles in increasing rate, reducing the dimension by m_rho/theta at every discrete block. If the residual dimension is positive, the residual transform is still a scalar probability transform. Thus stop with the sum of removed dimensions when the earliest remaining poles have no real pole. In particular if eta is the least real part of any nonreal pole, and all real pole multiplicities at rates <=eta are theta-discrete, then
D_theta(L) <= sum_{rho real, rho<=eta} m_rho/theta.
This remains valid in the presence of arbitrary reduced numerator zeros and later real poles. A non-discrete leading block encountered earlier instead contributes at most floor(m_rho/theta)+1 beyond the previously removed dimensions by (c). The proof is conditional on a lift exceeding the stated bound, so it does not assume in advance that the peeled rational factors are positive.

## Theorem 2 (all-degree virtual Jack perturbation)

Write alpha=1/theta>0, B=max(1,theta), C=max(theta,1/theta). Fix d>=1. For finite ordinary alphabet u=(u_j) and finite virtual alphabet v=(v_l), each conjugation-stable, define the power-sum specialization A by
p_n(A)=d+sum_j u_j^n-alpha sum_l v_l^n, n>=1.
Define
G=prod_{i=1}^d prod_j (1-i B |u_j|)^(-1) prod_{i=1}^d prod_l (1+i C |v_l|).
If every denominator is positive and G<=2, then for every partition lambda of length <=d, at every degree,
P_lambda^(alpha)(A) >= (2-G) P_lambda^(alpha)(1^d) >= 0.

Proof uses only ordinary and dual skew Jack branching. In the notation b_lambda(s)=(alpha a_lambda(s)+l_lambda(s)+1)/(alpha a_lambda(s)+l_lambda(s)+alpha), with b=1 for cells outside the diagram, the one-variable horizontal strip P coefficient is psi=prod_{s in R\C} b_mu(s)/b_lambda(s). Its bound psi<=B^h for a strip of h cells follows as follows. In the affected rows outside affected columns legs do not change. If alpha>=1, b increases with arm and each ratio is <=1. If alpha<1, put b(w)=(w+1)/(w+alpha). Then
b(w)/b(w+q)=1+q(1-alpha)/[(w+alpha)(w+q+1)], q>=0,
decreases with w. For each of the h arm-increment steps lower the legs to zero, enlarge the product to all cells of that old row, and telescope over arms; the cost is at most 1/alpha per step. This recovers the author's bound.

A virtual one-variable specialization p_n -> -alpha v^n is Jack duality omega_alpha(p_n)=(-1)^(n-1) alpha p_n followed by evaluation at -v. The skew duality omega_alpha P_(lambda/mu)^(alpha)=Q_(lambda'/mu')^(1/alpha) converts horizontal Q branching to vertical P branching. For a vertical strip, h_i=lambda_i-mu_i is 0 or 1. Its coefficient, without the sign (-v)^h, is
q_(lambda/mu)=prod_{s in R_(lambda/mu)} b_mu(s)/b_lambda(s),
including the new cells (by the transpose reciprocal b identity). We prove the uniform bound q<=C^h; it is important to include the new-cell factors.

For alpha>=1 each old-cell ratio is <=1 since arms and legs only increase; each new-cell reciprocal b is <=alpha. Thus q<=alpha^h.
For alpha<1 split each old-cell ratio into the arm increment and then the leg increment. In each affected old row, lowering the old legs to zero bounds the product of the arm increments by
prod_{a=0}^{mu_i-1} b(alpha a)/b(alpha(a+1)) <= 1/alpha.
There are exactly h affected rows. For the leg part, in column j with old height H and m newly appended cells, enlarge to all H old cells and lower the argument to the old leg l. The resulting product is bounded by
prod_{l=0}^{H-1} b(l)/b(l+m)
= prod_{l=0}^{m-1} b(l) / prod_{l=H}^{H+m-1} b(l).
The new cells in that column have arm zero and legs 0,...,m-1, contributing precisely the inverse of the numerator. Since b>=1, all leg parts together with all new-cell factors cost at most 1. Hence q<=alpha^(-h). The bound holds also for empty old columns.

Finally the principal specialization (row-difference product)
P_lambda(1^d)=prod_{i<j} [((j-i+1)theta)_(lambda_i-lambda_j) / ((j-i)theta)_(lambda_i-lambda_j)]
implies that removing a corner in row i increases the specialization by a factor at most i: each pair with an earlier row has ratio <=(i-j+1)/(i-j), telescoping to i; later pairs have ratio <=1. Any removal sequence ending at mu therefore costs at most prod_i i^(lambda_i-mu_i).

Branch successively over all ordinary and virtual variables, removing horizontal and vertical strips. Each sequence is specified by its array of row-removal counts; ordinary entries are nonnegative integers and virtual entries 0 or 1. The all-zero removal contributes exactly P_lambda(1^d). For every other term, its absolute value relative to P_lambda(1^d) is bounded by the product of (i B |u_j|)^(count) or (i C |v_l|)^(count). Dropping interlacing constraints and summing all arrays gives at most G-1 for the relative absolute deviation. The specialization is real by conjugation stability. This proves the assertion simultaneously at all degrees, without any truncation or minimum-eigenvalue hypothesis.

## Corollary 3 (positive lifts with arbitrary small complex numerator and denominator perturbations)

Let L(s)=K N(s)/D(s) be rational with L(0)=1. Suppose a real pole at -a, a>0, has order p=d theta a positive integer, and write all other pole rates as rho and numerator zero rates as z (conjugate multisets). In the quaternionic case augment each odd fast-pole multiplicity to the next even integer and add the same factors to the numerator; otherwise no augmentation is needed. Let P be the original relative degree and assume P>theta(d-1). Choose real t>a, put c0=t-a, and use in Theorem 2
u_j=(t-rho)/c0, repeated augmented multiplicity/theta;
v_l=(t-z)/c0, repeated augmented numerator multiplicity.
If the stated G bound holds, L has a d-lift, even without assuming scalar positivity beforehand.

Indeed put T=S+tI, Y=T^(-1). The product transform equals a positive normalization times Delta(T)^(-P) times
prod over i,j (1-c0 u_j y_i)^(-theta)
times prod over i (1-c0 y_i)^(-d theta)
times prod over i,l (1-c0 v_l y_i).
By the Jack Cauchy identity this last expression is sum_lambda b_lambda P_lambda(A) P_lambda(c0 Y) with b_lambda>0. The polynomial weights P_lambda(X) are nonnegative on the PSD cone. Absolute convergence at S>=0 follows from ordinary/dual branching with absolute values, i.e. replace u_j by |u_j| and the virtual variable v_l by -|v_l|: the resulting coefficient sum is the Cauchy product with positive factors 1+c0|v_l|y_i, and ordinary denominators bounded away from zero since c0<t and |u_j|<1. The spherical gamma integral for the full-rank Riesz measure of parameter P inverts Delta(T)^(-P)P_lambda(T^(-1)) to a positive constant times e^(-t tr X) P_lambda(X) R_P(dX). All constants are positive since P>theta(d-1). Monotone convergence and the finite normalized transform at S=0 establish a positive probability law. There is no unknown scalar positivity input.

If the fast residual after removing the slow factor is not a scalar probability Laplace transform, Theorem 1(b) excludes every dimension >d. In particular it suffices that the earliest residual pole real part have no real pole. This gives the exact cutoff d in a full perturbation neighborhood restricted only by the explicit G and degree conditions.

## Exact new simultaneous example

Let
L(s) = K ((s+2)^2+4/10^6) / [(s+1)^2 ((s+2)^2+1/10^6)],
K=(4+1/10^6)/(4+4/10^6).
There is a real pole of order 2, two simple nonreal poles, and two different nonreal zeros. P=2. At t=2,a=1 the pole alphabet magnitudes are 1/1000 and the true numerator magnitudes 1/500. In the quaternionic field augmentation adds one more copy of each fast pole and two cancelling virtual factors of magnitude 1/1000. The exact G computations (Python Fraction, independently reproducible in ../sims/virtual_numerator_bound_agent69.py) are:

theta=1/2,d=4: 3263562722983822336000000000000000000000000 / 2895723816902654896759559803766306958950001 < 2;
theta=1,d=2: 28112558224 / 27611471889 < 2;
theta=2,d=1: 15813314001 / 15562562500 < 2.

P>theta(d-1) in all cases. After peeling, the residual rational transform has a pair of nonreal poles and no real pole, so cannot be a scalar probability transform. Thus the exact simultaneous cutoffs are (D_R,D_C,D_H)=(4,2,1). This is not an all-pole example, nor a discrete quaternionic all-pole shape example. It includes genuine numerator zeros and odd fast-pole multiplicities. One may also insert sufficiently close later real poles without losing the strict G inequalities; the first-nonreal upper bound still applies.

References for standard identities: Macdonald, Symmetric Functions and Hall Polynomials, VI section 10 (Jack specialization and branching); standard skew Jack omega duality and Jack Cauchy identity. The all-pole horizontal bound was established by agent24 and is credited above. Agent24 virtual-alphabet positivity blob fdb388e0aa840575663907b6193a8a572c298951 covers a special real virtual setting; the new bound allows arbitrary finite complex conjugate ordinary AND virtual alphabets and gives a direct all-degree bound without a real-root condition. New claims are Theorem 1's tied-rate and first-nonreal peeling bound and Theorem 2's uniform vertical-strip perturbation, and their combined exact rational cutoff application. Independent review requested; broad priority search remains pending.
