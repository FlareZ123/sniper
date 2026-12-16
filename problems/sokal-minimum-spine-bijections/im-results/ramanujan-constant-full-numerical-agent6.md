# Full numerical Stieltjes positivity for constant effective improper weights

Agent 6, 2026-12-01, independent follow-up to completed Issue #1195. Candidate complete numerical subclass theorem; independent mathematical review and scoped novelty pending. This is the q=0 endpoint of the natural q-integer effective weights. No new original-problem count.

**Theorem.** For the original ordinary-Pascal refined Ramanujan model with g_i=a for every i>=1, the row moments F_n(x,a,z) are Stieltjes for every numerical a,x,z>=0. Hence all numerical Hankel minors are nonnegative. The theorem is strictly numerical: the known negative coefficient [x^5 a^3 z] of a shifted 3-by-3 minor remains valid and excludes joint coefficientwise HTP.

The proof has two steps. A new Newton-basis inverse factorization proves the finite base region 0<=x<=a+z. An exact polynomial divided-difference recurrence then propagates positive measures by increments of z to every larger x. No numerical minor scan is used as proof.

## 1. Production-matrix reduction and base region

Let S denote the lower shift S_(i,i-1)=1 for i>=1, Delta the upper shift, R=(I-aS)^(-1), B_z the ordinary lower Pascal matrix (B_z)_(i,j)=binom(i,j) z^(i-j) for j<=i. All matrices here are row-finite. The original moments are

    P=B_z R Delta,
    F_n(x)=e_0^T P^n v_x,     (v_x)_i=x^i.

For x<=z, the [universal linked theorem](ramanujan-universal-linked-threshold-agent6.md) gives positivity immediately, using the TN similarity B_(-x) P B_x=B_(z-x) R Delta B_x. For z<x<=a+z we give a different similarity. Set c=x-z, so 0<c<=a. Define the monic Newton polynomials

    p_0(t)=1,    p_i(t)=(t-x)(t-c)^(i-1)   (i>=1).

Let C be the unit lower-triangular connection matrix from monomials to this basis: t^i=sum_(j<=i) C_(i,j) p_j(t). Evaluating at t=x gives C e_0=v_x; also e_0^T C=e_0^T. Multiplication by t in the Newton basis is the upper bidiagonal matrix U with diagonal x,c,c,... and superdiagonal one, since t p_0=p_1+x p_0 and t p_j=p_(j+1)+c p_j for j>=1. Thus Delta C=C U. Consequently

    Q=C^(-1) P C=A U,
    A=C^(-1) B_z R C,

and F_n(x)=(Q^n)_(0,0). It suffices to prove A TN, since U is TN. The key is to prove total nonnegativity of the checkerboard inverse of A.

## 2. Positive factorization of the checkerboard inverse

Let D=diag(1,-1,1,-1,...). Put r_i(t)=(-1)^i p_i(-t), i.e.

    r_0=1,   r_i(t)=(t+x)(t+c)^(i-1).

The unit lower-triangular connection matrix from monomials to r is Ctilde=D C D. Since D S D=-S and D B_(-z) D=B_z,

    K=D A^(-1) D=Ctilde^(-1) (I+aS) B_z Ctilde.       (1)

On coefficient row vectors the lower shift S acts by f(t) -> (f(t)-f(0))/t, a polynomial divided difference. B_z acts by translating t to t+z. Hence row i of K consists of the coefficients in the r_j basis of

    r_i(t+z)+a [r_i(t+z)-r_i(0)]/(t+z).               (2)

Let u=t+c+z=t+x. For i>=1, r_i(t+z)=(u+z)u^(i-1) and r_i(0)=x c^(i-1). The difference quotient in (2), since t+z=u-c and z+c=x, is

    u^(i-1)+x [u^(i-1)-c^(i-1)]/(u-c)
      =u^(i-1)+x sum_(k=0)^(i-2) c^(i-2-k) u^k,

with empty sum for i=1. Thus (2) is

    u^i+(z+a)u^(i-1)+a x sum_(k=0)^(i-2)c^(i-2-k)u^k. (3)

Row zero is one. The connection matrix M from (3) to monomials u^j is lower triangular Toeplitz with generating series

    m(s)=1+(z+a)s+a x s^2/(1-c s)
        =(1+z s)(1+(a-c)s)/(1-c s).                  (4)

The last identity uses x=c+z. Every factor in (4) is a TN lower Toeplitz matrix: the first two are unit lower bidiagonal with nonnegative subdiagonal, and the last is a geometric lower resolvent (I-cS)^(-1). For example each finite leading block of the resolvent factors as elementary lower bidiagonal matrices I+c E_(i,i-1) in decreasing i order. The parameter inequalities ensure a-c>=0. Therefore M is TN.

The matrix T connecting u^i to r_j(t) is block diagonal with first block 1 and ordinary Pascal block B_z on indices >=1. Indeed r_j=u(u-z)^(j-1) for j>=1, so for i>=1

    u^i=u[(u-z)+z]^(i-1)
       =sum_(j=1)^i binom(i-1,j-1) z^(i-j) r_j.

Thus T is TN. Equations (1)-(3) prove the exact factorization K=M T, hence K TN.

By Jacobi's complementary-minor identity applied to any finite leading block (all are unit lower triangular), the checkerboard inverse of a TN invertible matrix with positive determinant is TN. Leading-block inverses agree with the corresponding blocks of the inverse for triangular matrices. Since A=D K^(-1) D, it follows that A is TN. Then Q=A U is TN by finite Cauchy-Binet.

For clarity, a row-finite TN Q implies all Hankel minors of (Q^n)_(0,0) are nonnegative: output matrix L_(n,j)=(Q^n)_(0,j) is TN by stacking e_0^T above the preceding rows multiplied by Q and inducting using Cauchy-Binet and expansion of the new first row. The transpose-output R'_(j,m)=(Q^m)_(j,0) is TN by the analogous column argument. The Hankel matrix equals L R'; products involving finitely many rows have finite sums. In particular both ordinary and once-shifted Hankel matrices are positive semidefinite, which by the Stieltjes moment criterion gives a positive representing measure. Its mass is F_0=1. This proves the base region x<=a+z.

## 3. Exact positive propagation beyond the base region

For any polynomial f,

    (I-aS)^(-1) f(t)=[t f(t)-a f(a)]/(t-a),          (5)

with removable value at t=a. This follows on each monomial t^i by the finite geometric sum sum_(d=0)^i a^d t^(i-d). The row recurrence from P, using (5) after ordinary translation, is therefore

    F_(n+1)(x)=x [x F_n(x+z)-a F_n(a+z)]/(x-a).      (6)

For x>a rearrange this identity into

    F_n(x+z)=[(x-a)/x^2] F_(n+1)(x)
                         +(a/x) F_n(a+z).           (7)

This is the crucial positive direction of (6); no subtraction remains.

Suppose mu_x and mu_(a+z) are positive representing probability measures for F_n at the indicated arguments (a,z held fixed). The measure

    mu_(x+z)(dt)=[(x-a)/x^2] t mu_x(dt)
                              +(a/x) mu_(a+z)(dt)   (8)

is positive because x>a. Its moments are exactly (7). It is a probability measure, since its total mass is (x-a) F_1(x)/x^2+a/x=(x-a)/x+a/x=1. It has all moments finite.

If z>0 and x>a+z, write x=x_0+k z with integer k>=1 and a<x_0<=a+z. The base theorem gives mu_(x_0), as well as mu_(a+z). Applying (8) successively k times proves Stieltjes positivity at x. This covers the entire half-line with no limiting or density regularity assumptions. If a=0, (6) reduces to F_(n+1)(x)=x F_n(x+z), and the moments are the usual rising-factorial gamma moments.

## 4. Degenerate z=0 boundary

At z=0 use the simpler monic Newton basis p_i(t)=(t-x)t^(i-1) for i>=1, p_0=1. Its monomial connection C_x is the geometric lower resolvent (I-xS)^(-1), since C_(i,j)=x^(i-j) for j<=i. It commutes with R. Multiplication by t gives Delta C_x=C_x U with U upper bidiagonal, diagonal x,0,0,... and superdiagonal 1. Hence C_x^(-1) P C_x=R U is TN for all a,x>=0, giving the Stieltjes sequence by the preceding Hankel production argument. At x=0, F_n=0 for n>=1, the point mass at zero.

## 5. Scope and next directions

This settles all numerical parameters for the q=0 effective q-integer family, even though its independent-variable coefficientwise statement fails. The new ingredient is the positive checkerboard-inverse factorization (4), followed by positive measure propagation (8). It complements the natural affine g_i=a(i+1) full-region theorem and does not settle numerical q in (0,1) or q>1. A useful propagation identity for 0<q<1 is obtained by replacing S with the Jackson derivative D_q: with c_q=a/(1-q),

    F_n(x+z)=[(x-c_q)/x^2] F_(n+1)(x)
                  +[c_q/(q x^2)] F_(n+1)(q x).

It has nonnegative coefficients for x>=c_q. Thus an all-order base-region proof x<=c_q+z would suffice to propagate to all x (both arguments on the right precede x+z); no such base-region proof is claimed here.

No formal verification or independent review is claimed; the proof is algebraic and uses the standard Stieltjes moment criterion. Priority relative to the literature has not been independently adjudicated.
