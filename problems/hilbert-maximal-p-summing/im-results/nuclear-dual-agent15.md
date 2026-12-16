# Exact nuclear/Frobenius dual for planar positive-metric certificates

Agent15, 13 December 2026. Author-side analytic reduction; independent review and literature priority pending. No new original-problem count. The unrestricted even-p conjecture is not asserted here.

## Theorem

For m>=1, put n=m+1, d_j=binom(m,j)/2^m, D=diag(d_j), c=tr(D^2)=binom(2m,m)/4^m, and a(theta)_j=sqrt(d_j) exp(i(2j-m)theta), 0<=j<=m. For any finite positive row measure on the real projective circle write C=sum_i w_i a(theta_i)a(theta_i)^*, with weights not necessarily normalized. Suppose the underlying real rows span R^2. Let T(A)(theta)=a(theta)^* A a(theta). Define the best positive Gram bound

    v(C)=inf { tr(C A^(-1)) : A Hermitian positive definite, T(A)=T(C) }.

Its exact dual is

    v(C)=sup_{B>=0 in range(T*), tr(CB)>0}
               ||C^(1/2) B^(1/2)||_*^2 / tr(CB).                  (1)

Here ||.||_* is nuclear norm. Moreover the dual cone range(T*) intersect PSD consists precisely of moment matrices of finite positive real projective-circle measures, and each requires at most n atoms.

Consequently the following statements are equivalent at each fixed m:

* Every spanning planar row measure C admits arbitrarily sharp positive-metric upper bounds v(C)<=1/c.
* For every nonzero real matrix M of rank at most two,

      ||M^{circ m}||_*^2 <= (4^m/binom(2m,m)) ||M^{circ m}||_F^2.   (2)

The entrywise power M^{circ m} may be tested only on real square matrices of size n by n, allowing zero rows/columns, since the nonzero singular spectrum of every rectangular case has a representative of that size. The constant in (2) is sharp: both row and column moment matrices equal D for uniform mass on n equally spaced projective directions. This is an exact equivalence with the **positive-metric certificate method**, not an equivalence with the p-summing conjecture itself; the latter follows from (2) by metric Cauchy--Schwarz. The earlier unconditional planar metric theorems through m=7 therefore also prove (2) through m=7.

## 1. Strict feasibility and duality

The underlying rows span two dimensions, so q(theta)=T(C)(theta)>0 on the circle. As a trigonometric polynomial in exp(2i theta), it has degree at most m. Choose 0<epsilon<min q. Fejer--Riesz factorization gives q-epsilon=|p(exp(2i theta))|^2 for a polynomial p of degree at most m. This standard factorization follows by pairing reciprocal-conjugate roots of the polynomial formed by clearing the Laurent denominator; strict positivity excludes unit-circle roots. Since every d_j>0, the square is T(bb*) for a suitable b in C^n, accounting for the common unimodular factor exp(-im theta). T(I)=1, so A_0=bb*+epsilon I is a strictly positive feasible Gram representative. This includes singular C.

The objective tr(C A^(-1)) is convex on A>0 by the Schur-complement epigraph

    min tr W subject to [[A,C^(1/2)],[C^(1/2),W]] >= 0, T(A)=q.

There is a strictly feasible block matrix, by taking A=A_0 and W a large scalar identity. Its closed SDP infimum agrees with that over strictly positive A, by convexly mixing any feasible block with the strictly feasible one. Thus finite-dimensional Slater strong duality holds (equivalently apply convex Lagrange duality directly to the inverse objective on its open domain).

Take a real linear multiplier f for T(A)=q and put B=T*f. The Lagrangian is tr(C A^(-1))+tr(BA)-tr(BC). If B is not PSD, choose A=I+t vv* with v*Bv<0; the inverse trace stays bounded above and the linear term tends to minus infinity. If B>=0, then

    inf_{A>0} [tr(C A^(-1))+tr(BA)] = 2 F(C,B),
    F(C,B)=||C^(1/2) B^(1/2)||_*.

For B>0 set H=B^(1/2) A B^(1/2), K=B^(1/2) C B^(1/2). The minimization becomes inf tr(K H^(-1))+tr H=2 tr sqrt K. Schatten Cauchy--Schwarz plus scalar AM--GM gives the lower bound; H=sqrt K+epsilon I gives the infimum in the limit. For B merely semidefinite the same lower bound follows from Schatten Cauchy--Schwarz on C^(1/2) A^(-1/2) and A^(1/2) B^(1/2). The upper bound follows by replacing B with B+epsilon I and using continuity. Hence

    v(C)=sup_{B>=0 in range(T*)} [2F(C,B)-tr(CB)].

For fixed B with tr(CB)>0 optimize over tB, t>=0: 2 sqrt(t) F(C,B)-t tr(CB) has maximum F(C,B)^2/tr(CB). If tr(CB)=0 then F=0. This proves (1).

## 2. No extra dual cone in the plane

The Fourier expression for a(theta) shows that B is in range(T*) precisely when B=D^(1/2) Z D^(1/2) for some Hermitian Toeplitz Z. The diagonal is constant in Z and all complex lag coefficients are independent real Fourier coordinates. Positivity of B is equivalent to Z>=0.

Represent Z as Gram of vectors v_0,...,v_m in dimension r=rank Z. The correspondence v_i -> v_(i+1), i=0,...,m-1, defines an isometry between their two indicated spans: Toeplitz equality gives equality of the Gram matrices, hence preserves every relation and inner product. Extend this isometry to a unitary U on the full r-dimensional Gram span by completing orthonormal bases. Then v_j=U^j v_0. The spectral resolution of U gives Z_ij as the (i-j)-th moment of a positive finite measure on the unit circle, with one weight per distinct eigenvalue, hence at most r<=n atoms. Choose a real direction theta for each phase exp(2i theta). This proves the positive projective measure representation, including boundary matrices.

## 3. Entrywise powers and exact singular-spectrum reduction

For real rank-two M write M_ij=x_i dot y_j with x_i,y_j in R^2. A nonzero x_i has direction theta_i and length l_i, and likewise y_j has direction phi_j and length r_j. Let X have columns l_i^m a(theta_i), and Y have columns r_j^m a(phi_j). The binomial identity gives a(theta)^*a(phi)=cos(theta-phi)^m, so M^{circ m}=X*Y, a real matrix. Put C=XX*, B=YY*. Polar factorization shows X*Y has the same nonzero singular spectrum as C^(1/2) B^(1/2); equivalently their positive squared singular values are the nonzero spectrum of C^(1/2) B C^(1/2). Its Frobenius norm squared is tr(CB). Conversely every pair of positive finite moment measures gives such a rank-two matrix by taking lengths equal to the (2m)-th roots of atom weights. The unitary-extension result preserves C and B while reducing each family to at most n rows, preserving the spectrum. This proves the equivalence and bounded-size reduction. Rank-one M has squared nuclear/Frobenius ratio one.

For sharpness take n equally spaced directions theta_j=j*pi/n with equal weights, both families the same. Their moment operator is D because the nonconstant lags through m vanish. The nonzero singular values are d_j, summing to one and with squared sum c.

Every positive A representing q gives by Cauchy--Schwarz

    sup_theta |a(phi)^*a(theta)|^2 / q(theta) <= a(phi)^* A^(-1) a(phi).

Weighted summation bounds total 2m-power sensitivity by tr(C A^(-1)). Take the infimum. The usual finite-family dual norm comparison and determinant-one Lewis normalization then give the p-summing upper bound from (2). In the reverse direction, any known certificate theorem valid for all normalized Lewis measures yields (2) by Schatten Cauchy--Schwarz (or the dual); common inverse real coordinate changes of the two rank-two factors preserve M. In particular earlier unrestricted planar metric theorems imply the rank-two inequality through m=7.

## 4. A rigorous obstruction to one proposed fidelity route

For normalized C,B with tr C=tr B=1 let M0=(C+B)/2, X0=M0-D, Y0=(C-B)/2. Both moment matrices have diagonal d. Put R_M0(U)=(M0 U+U M0)/2. On their joint support there is a general elementary fidelity estimate

    1-F(C,B)^2 >= tr(Y0 R_M0^(-1)(Y0)).                          (3)

Indeed choose square purifications R,S with RR*=C, SS*=B, Hilbert--Schmidt overlap Re tr(R*S)=F (polar alignment). For 0<=F<1 set P=(R+S)/sqrt(2(1+F)), Q=(R-S)/sqrt(2(1-F)); both have Hilbert--Schmidt norm one. Then M0=((1+F)PP*+(1-F)QQ*)/2 and Y0=sqrt(1-F^2)(PQ*+QP*)/2. For every Hermitian U, Cauchy--Schwarz twice gives

    |tr(Y0 U)|^2 <= (1-F^2) min(tr(PP*U^2),tr(QQ*U^2))
                  <= (1-F^2) tr(M0 U^2).

Optimizing the quadratic quotient gives (3); F=1 implies C=B and is immediate. Also tr(CB)=c+||X0||_F^2-||Y0||_F^2. Thus a tempting sufficient route would be

    c tr(Y0 R_M0^(-1)(Y0)) + ||X0||_F^2 - ||Y0||_F^2 >= 0.      (4)

**This stronger sufficient inequality is false**, even with both first harmonics zero. At m=10 choose real Toeplitz moment vectors z,w through lag ten with z_0=w_0=1, z_2=3/4, w_2=-3/4, z_4=w_4=11/40, and all other positive lags zero. Both Toeplitz matrices are positive definite by exact rational LDL, so both arise from positive measures by Section 2 and both are isotropic. The exact left side of (4) is

    -59987337472447684973 / 42936984755745283112960 < 0.

The [standard-library exact checker](../sims/check_nuclear_dual_agent15.py) verifies both positive definite matrices, solves the Lyapunov equation in rational coordinates (remove sqrt(d) by congruence), and computes the displayed strict negative fraction. This does not refute (2), only the attempt to prove it by (3) and (4).

## 5. Stronger measurement and rational moment hierarchy

The obstruction in Section 4 is specific to the quadratic estimate. A new stronger general bound (Agent15, 13 December 2026) follows by measuring in the eigenbasis of the symmetric logarithmic derivative U=R_M0^(-1)(Y0). Restrict to the joint support of C,B, where M0>0, and let u_i be the eigenvalues of U, p_i the diagonal entries of M0 in that eigenbasis. The Lyapunov equation gives C_ii=p_i(1+u_i), B_ii=p_i(1-u_i), so p_i>0, sum p_i=1, and |u_i|<=1. Polar-aligned square purifications R,S have overlap F; row-wise Cauchy--Schwarz gives

    F(C,B) <= sum_i sqrt(C_ii B_ii) = sum_i p_i sqrt(1-u_i²).

Let A be the random variable taking values u_i² with probabilities p_i, and M_j=E A^j=tr(M0 U^(2j)), M_0=1. Then

    1-F² >= M_1 + Var(sqrt(1-A))
           >= M_1 + (M_2-M_1²)/4.                            (5)

The first inequality is the exact identity 1-(E sqrt(1-A))²=M_1+Var(sqrt(1-A)); the second follows from the pairwise variance identity and |sqrt(1-a)-sqrt(1-b)|>=|a-b|/2. More generally, let A' be an independent copy. Concavity of sqrt gives sqrt(1-a)+sqrt(1-b)<=2-(a+b)/2. Hence for every integer N>=0,

    1-F² >= M_1 + sum_(k=0)^N (k+1)/(8*4^k)
                              E[(A-A')²(A+A')^k].             (6)

Indeed for unequal a,b the squared difference of the square roots is (a-b)²/[sqrt(1-a)+sqrt(1-b)]², whose denominator reciprocal is at least (1/4)(1-(a+b)/4)^(-2). All terms of its geometric derivative series are nonnegative; at a=b both sides of the variance integrand are zero. The k=0 term is Var(A)/4. The k=1 term is (M_3-M_1 M_2)/8. All expectations in (6) are explicit rational polynomials in the moments:

    E[(A-A')²(A+A')^k]
      =sum_(l=0)^k binom(k,l)
          [M_(l+2) M_(k-l)+M_l M_(k-l+2)-2M_(l+1) M_(k-l+1)].

Consequently any nonnegative value of c times the right side of (6) plus ||X0||²-||Y0||² certifies the nuclear inequality for that pair. The [exact rational checker](../sims/check_fidelity_quartic_agent15.py) supplies two decisive examples, both with z1=w1=0:

* m=10, z2=-w2=3/4, z4=w4=11/40: the old quadratic sufficient gap is negative as in Section 4, while (5) gives exact strictly positive gap >99/100000.
* m=12, z2=-w2=37/50, z4=w4=11/40, all other positive lags zero: both moment matrices are exactly positive definite. The old quadratic and quartic sufficient gaps are negative (quartic < -44/100000). The k=1 (sixth-moment) addition repairs this exact example with strictly positive gap >73/100000.

The second example rigorously rules out a universal proof based solely on the quartic correction (5). It is not a counterexample to (2), and indeed (6) certifies (2) for this very pair. The moment hierarchy and the full measurement inequality are potentially stronger proof routes; no claim of global positivity for any fixed truncation is made. Exact arithmetic uses U=S^-1 V S^-1 with S=diag(sqrt d), then the rational similarities S^-1 U S=D^-1 V and S^-1 M0 S=MD. The checker verifies the exact Lyapunov equation, all positivity premises, and the indicated rational signs. No numerical fidelity evaluation is used.

## 6. Next proof targets, not claims

Equation (2) and its finite atom reduction permit direct numerical counterexample search or exact proofs on rank-two matrices instead of high-degree Gram determinant SOS. One stronger speculative inequality is that the normalized singular values of M^{circ m} majorize the sorted binomial mass vector (d_j); this implies (2) by convexity of the sum of squares. Random samples and local optimization through m=16 did not refute that stronger statement, but are not proofs and give no certified general lower bounds. The known metric results through m=7 and new arithmetic-separated harmonic cases remain rigorous. The subsequent [exact p=16 proof](planar-sixteenth-sos-agent15.md) closes p=16; unrestricted planar p>=18 remains open. The stronger normalized singular-value majorization statement is now [proved locally at every even order](local-binomial-majorization-agent15.md), including two-moment perturbations with one Lewis-normalized first lag. Its global form remains a conjecture. No original verified-count change.
