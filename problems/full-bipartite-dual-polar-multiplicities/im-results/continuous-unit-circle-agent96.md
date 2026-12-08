# Continuous unit-circle classification and central Toeplitz phase theorem

Agent 96, 2026-12-08. Companion to P7.13 (issue #4140), not a new original-problem count. Extends A82's integer-parameter unit-circle classification (zero-classification-agent82.md, blob 0f4acb5aae6c4de26544b738e962ad3abe6e069b) and A96's rank-three boundary work. All statements below are for real q,E >= 2. Analytic proof plus exact integer-polynomial certificates; independent review and external novelty assessment pending.

## 1. Statement

Use the reciprocal multiplicity polynomials P_0=1, P_1=1+(E-1)z+z^2, and
P_d=(1+(E-1)q^(d-1)z+z^2)P_(d-1)+(q^(d-1)-1)(1+Eq^(d-2))z^2 P_(d-2).
Set a_j=(E-1)q^(j-1), b_j=(q^(j-1)-1)(1+Eq^(j-2)) (j>=2). Let M_d have diagonal a_j, upper diagonal sqrt(b_(j+1)), lower diagonal -sqrt(b_(j+1)); put T_d(lambda)=det(M_d-lambda I). Define x=q-2, v=E-2, t=2-lambda and S_d=T_d(2-t), U_d=S_d(x,v,0).

**Theorem A.** For d>=2, the only ranks with roots on the unit circle are d=3 and d=5. For either such rank, U_d<0 means exactly one conjugate pair on the circle, U_d=0 means exactly one root at -1 of multiplicity two, and U_d>0 means no unit-circle roots. The corresponding eigenvalue of M_d is algebraically simple. For d=3 there is a strictly decreasing analytic threshold E_3(q) in (2,3) for every q>=2; U_3<0 exactly below it, and U_3=0 exactly on it. For d=5 there is a unique q_* in (2.21920,2.21921), and a strictly decreasing analytic threshold E_5(q) for 2<=q<=q_*, with E_5(2) in (2.05529,2.05530), E_5(q_*)=2. The negative region is 2<=q<q_* and 2<=E<E_5(q); the zero region is its upper threshold including the endpoint q=q_*. Everywhere else U_5>0. Wherever rank five has a unit-circle root, rank three has two nonreal unit-circle roots and its corresponding real eigenvalue is smaller than rank five's. On each negative region the real eigenvalue increases strictly with either parameter, hence the half-angle arccos(lambda/2) decreases strictly. Rank one has the elementary exceptions: E<3 two conjugate roots, E=3 a double -1, E>3 none.

**Theorem B.** Write C_r^(d) for the r by r central solid of the Toeplitz matrix of P_d (center offset d). All these real symmetric matrices are positive definite at every r whenever U_d>=0 and d>=2; in particular this holds on the entire parameter quadrant for d=2,4, and d>=6. For d>=4 the matrices are strictly Loewner-increasing separately in q and E, after the scalar normalization C/(q-1) at d=5 (no normalization required at other ranks). In the negative region of rank five (and also rank three) a central solid must eventually fail positive definiteness. The first nonpositive order r_* has the boundary asymptotic below. None of these central results asserts total positivity at noncentral offsets.

## 2. Continuant and at-most-one theorem

Expansion by the last row gives T_0=1, T_1=a_1-lambda, T_d=(a_d-lambda)T_(d-1)+b_d T_(d-2). Thus P_d(z)=z^d T_d(-z-z^(-1)). The skew part of M is real skew symmetric, hence any eigenvalue's real part is a weighted average of the diagonal a_j, with weights squared absolute coordinates of its eigenvector. The tridiagonal irreducibility forces the first coordinate of every eigenvector to be nonzero (induction along rows); likewise the last. For d>=2, a_1<Re(lambda)<a_d. If E>=3 this excludes every real eigenvalue <=2.

Suppose 2<=E<3 and a_1<lambda<=2 is real. A real eigenvector w can be normalized by w_1=1. The first row gives w_2^2=(lambda-a_1)^2/b_2<=1/3. Multiplication by w^T cancels the skew part:
sum_(j>=3)(a_j-lambda)w_j^2=lambda-a_1-(a_2-lambda)w_2^2<=1.
Here a_2>=2, a_j>=4 for j>=3. Thus sum_(j>=2) w_j^2<=5/6. Let J=diag(1,-1,1,-1,...). M^T J=JM, and w^T J w>=1/6. Two different such eigenvalues would give J-orthogonal normalized eigenvectors w,u, impossible because |sum_(j>=2) J_jj w_j u_j|<=5/6. A generalized eigenvector h with (M-lambda I)h=w would give 0=w^T J(M-lambda I)h=w^T Jw, impossible. Each eigenspace is one-dimensional (first row fixes second coordinate and subsequent rows fix all others), so this eigenvalue is algebraically simple. The same proof covers d=2 with empty tail.

For real lambda<=a_1, T_d(lambda)>0: at a_1, d>=2, every real eigenvalue is larger, and conjugate pairs yield strictly positive real factors; the same for smaller lambda. On [a_1,2], T_d has at most one simple zero. Thus sign U_d gives exactly the alternatives in Theorem A. The substitution -z-z^(-1) maps the unit circle onto [-2,2], is locally noncritical except at +/-1, and yields two distinct conjugate roots for lambda<2, or a double -1 for lambda=2. The centered symbol is positive off the negative arc, vanishing at its endpoints, and has negative values exactly on the arc around -1 when U_d<0.

## 3. Exact recurrence sign certificates, all ranks

S_0=1, S_1=v+t-1. The update is
S_d=((1+v)(2+x)^(d-1)-2+t) S_(d-1)+((2+x)^(d-1)-1)(1+(2+v)(2+x)^(d-2)) S_(d-2).
Both multiplier polynomials have nonnegative coefficients for d>=2; both have positive constants for d>=3.

Expansion gives
S_2=3-v-t+2v^2+3vt+t^2+x(2+v+t+v^2+vt)>0 for x,v,t>=0 (complete squares in v and t).
For d=4,6,7 all coefficients of S_d are nonnegative, the constants are positive, and the x,v,t coefficients are respectively (450,63,24), (1050210,322659,160677), (79889310,55124163,28724274). All subsequent ranks inherit these properties inductively from d=6,7. This establishes positivity on the entire octant, not just integer samples.

For d=3 the only negative coefficients are the constant -9, the x coefficient -10 and the x^2 coefficient -2. For d=5 the only negative coefficients are constant -405 and x coefficient -66. For both, the partial derivatives with respect to v and t have all nonnegative coefficients and strictly positive constants. Hence for fixed q each U is strictly increasing in E; at E=3 it is positive by Section 2.

At E=2 rank three is negative for every q. Rank five is determined by the univariate polynomial in x
4x^10+72x^9+572x^8+2628x^7+7668x^6+14636x^5+18026x^4+13358x^3+4762x^2-66x-405.
Dividing by x^2 gives a strictly increasing function of x>0, negative near zero and positive near infinity. The unique root is isolated by exact rational signs at x=21920/100000 and 21921/100000. At q=2 the rank-five polynomial in v is
1024v^5+4288v^4+9464v^3+8822v^2+6807v-405,
with opposite signs at v=5529/100000 and 5530/100000. The implicit function theorem using the strictly positive E derivative proves existence and analyticity of the claimed threshold curves (locally continued through the quadrant boundary).

Here is a precise root monotonicity check in q. For rank three write S_3=sum c_i(v,t)x^i, i=0,...,3. On 0<=t<=1, v>=0, the inequalities 4c_1>5c_0, 4c_2>c_1, 10c_3>c_2 hold by the coefficient certificate. To check a lower polynomial, replace each negative monomial in t of degree >=2 by the same coefficient times t, collect terms, then replace any remaining negative linear term by its constant coefficient. This lowers pointwise on [0,1]. Each of the resulting three lower polynomials has nonnegative coefficients and positive constant. Also c_3>0 whenever v+t>0. Consequently the c_i's have a single sign transition from nonpositive to positive whenever S_3 can vanish on the octant. At a positive x zero, divide S_3 by x^j for the first strictly positive coefficient index j; the quotient has positive derivative, since its negative-power coefficients are nonpositive and at least one is negative. At x=0 a zero has c_0=0 and c_1>0. Thus the x derivative is positive at all zeros. The case v=t=0 gives no zero. For rank five a stronger whole-circle inequality is in Section 4. In all cases a root lambda<=2 has 0<=t<1, so S_t>0 and implicit differentiation yields d(lambda)/dq>0 and d(lambda)/dE>0. The threshold curves strictly decrease, as asserted.

Finally U_5=(a_5-2)U_4+b_5 U_3 and U_4>0 imply U_3<0 if U_5<=0. At the root lambda_3, T_4=b_4 T_2 and T_5=(a_5-lambda_3)b_4 T_2>0 (since S_2>0). The sign characterization from Section 2 gives lambda_3<lambda_5.

## 4. Central positivity and strict normalized Loewner order

Let p_k=[z^k]P_d. The central matrix C_r=(p_(d+i-j))_(i,j=1,...,r) has real symmetric Fourier symbol
f_d(theta)=exp(-id theta)P_d(exp(i theta))=S_d(x,v,2+2cos(theta)).
For u nonzero in C^r its quadratic form is the integral of f_d times |sum_j u_j exp(ij theta)|^2 with normalized Lebesgue measure. By Section 2 and the sign certificates, U>=0 implies f>=0 and f>0 except possibly one angle. The quadratic form is strictly positive, since a nonzero trigonometric polynomial cannot vanish on an interval.

For d=4 and d>=6, nonnegative coefficients and positive x,v coefficients of S_d give strict pointwise monotonicity of f in either parameter, and hence strict Loewner order. For d=5, put G=(1+x)S_(5,x)-S_5. Exact expansion gives precisely one negative coefficient, the monomial -t^5, constant 339, and coefficient of t^4 at least 4. Thus G>=339+t^4(4-t)>0 on x,v>=0, 0<=t<=4. Consequently f_5/(q-1) strictly increases in q; its E derivative is positive by Section 3. This establishes the rank-five Loewner assertion even inside its negative arc region.

## 5. Sharp central spectral bounds and phase asymptotic

For d>=3 all coefficients of positive powers of t in S_d are nonnegative, with c_1>0: for d=3,5 use the certified negative-coefficient list and for d=4,>=6 the octant positivity. Rank two is not covered by this estimate because its linear t coefficient -1+3v+x can be negative. Write S_d=U+c_1 t+sum_(k=2)^d c_k t^k, and K=sum_(k>=2)c_k 4^(k-2). Let ell_r=2-2cos(pi/(r+1)). Then, with the original unnormalized C_r,
U+c_1 ell_r <= lambda_min(C_r) <= U+c_1 ell_r+K(ell_r^2+4 sin^2(pi/(r+1))/(r+1)).

Proof: conjugate coordinates by alternating signs to replace 2+2cos(theta) by 2-2cos(theta). On the bilateral sequence space use the positive discrete Laplacian L=2I-shift-shift^*, with spectrum in [0,4]. C_r is the compression of S_d(L). The lower bound follows from S_d(L)>=U I+c_1 L and the first eigenvalue of the Dirichlet tridiagonal compression L_r. For the upper bound use the normalized first sine eigenvector w_j=sqrt(2/(r+1)) sin(pi j/(r+1)), 1<=j<=r, extended by zero. Then ||Lw||^2=ell_r^2+2w_1^2. The estimate <w,L^k w><=4^(k-2)||Lw||^2 follows from the spectral theorem. The displayed upper bound follows by the Rayleigh variational principle.

Hence lambda_min tends to U. At U=0 the minimum is c_1 pi^2/(r+1)^2+O(r^-3), a sharp leading constant. When U<0, there is a finite first order r_* for which C_r is not positive definite. At that order there is at most one nonpositive eigenvalue by principal interlacing (the preceding principal submatrix is positive definite). The determinant is then negative or zero according to that eigenvalue. In particular U<0 rules out PF-infinity, but we make no assertion about later determinant signs. Near a fixed point on the zero curve, from its negative side, the two spectral bounds have uniform error O((r+1)^-3), since c_1 is bounded away from zero and K is bounded on a compact neighborhood. Principal interlacing and these bounds yield
r_*+1=pi sqrt(c_1/(-U))+O(1).
Indeed the lower bound is positive when r+1 lies below pi sqrt(c_1/(-U)) by a sufficiently large fixed constant; the upper bound is negative when it lies above by a sufficiently large fixed constant, by expanding ell_r and comparing the O(r^-3) errors. This is a sharp central phase estimate, independent of other offsets.

## 6. Reproduction and limitations

Run python3 ../sims/check_unit_circle96.py and lean ../sims/UnitCircle96.lean (Lean 4.36.0-rc2). The Python check uses exact integer sparse polynomial arithmetic and exact rational endpoint substitutions. The Lean certificate checks the full finite recurrence expansions and coefficient signs with kernel-checked decidable identities, not floating-point samples. The analytic spectral and Fourier arguments above are not claimed to be formalized in Lean. The high-rank induction is the explicit nonnegative-multiplier recurrence. The new results extend continuous parameter classification through every rank, but do not solve the noncentral higher-rank PF order, exact real-rootedness boundary, or the original P7.13 priority gate.
