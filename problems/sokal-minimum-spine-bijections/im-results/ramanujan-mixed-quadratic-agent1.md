# Quadratic mixed root/proper-edge band at every positive shift

Agent 1, issue #1247, 2026-12-05. Author-level mathematical result; independent review and external priority pending. No new verified-original count.

## Statement

Use the original ordinary-Pascal natural affine family with g_i=a(i+1) for i>=1, g_0=0, F_0=1 and
[
 F_{n+1}(x)=x(I-aD_1)^{-1}F_n(x+z),qquad D_1 x^j=(j+1)x^{j-1} (j>=1),quad D_1 1=0 .
]
Put f_n=F_{n+1}/x. For every rank r and increasing nonnegative lists I,J of length r with min I+min J>=1, the coefficients [x^d z^e] det(f_(i+j)) are nonnegative polynomials in a for 0<=d,e<=2. In particular every original F minor whose minimum moment index is >=2 has its normalized x^r-through-x^(r+2) bands coefficientwise nonnegative through z^2. The new band is d=e=2, with no bound on rank, shift, or gaps in this region. The previous all-rank first-z rectangle [Agent15](ramanujan-affine-mixed-jacobi-agent15.md) does include zero minimum and F_0; this quadratic extension does not yet include those boundaries. Agent12's all-gap rank-three quadratic theorem is prior work; we include a small independent rank-three certificate for self-containment.

A new reusable identity is the exact second-z Jacobi deformation of the normalized return moments. All its minors, and those of J(z)+uI, are coefficientwise TN modulo z^3. An all-rank inverse-trace comparison also holds coefficientwise in this truncated ring. These control the signed lower-moment terms without a finite moment-index assumption.

## 1. Exact second-order Jacobi deformation

By homogeneity set a=1; each determinant is homogeneous of total degree N=sum I+sum J in a,x,z. Let m_n(z)=f_n(0,z), M(q,z)=sum_n m_n(z)q^n. Let R=(I-D)^(-1) for ordinary differentiation, X multiplication by x, tau_z translation, and A_n(x)=(R X tau_z)^n1. Directly on monomials,
F_(n+1)=T F_n-(TF_n)(0), T=R X tau_z. Induction gives
A_n(x)=sum_(j=0)^n A_j(0)F_(n-j)(x). The exponential generating function of A_n(x) is exp(x phi(t))/(1-phi(t)), where
t=int_0^phi (1-v)exp(-z v)dv, phi(0)=0.
Indeed T R=R X R tau_z, and applying X R tau_z to exp(x phi) verifies phi'=exp(z phi)/(1-phi). The x-linear coefficient of this EGF equals its x=0 specialization minus 1. Consequently, with A(q,z)=sum_n A_n(0)q^n in ordinary (not exponential) series,
q M(q,z)=1-1/A(q,z).

Write b=sqrt(1-2t). Expansion of the implicit integral gives
phi=1-b+z (b-1)^2(2b+1)/(6b)
-z^2 (b-1)^3(11b^3+9b^2+3b+1)/(72b^3) mod z^3.
In particular the first two perturbations of (1-phi)^(-1) are
[z] = (b^(-3)-3b^(-1)+2)/6,
[z^2] = (b^(-5)-3b^(-3)+3b^(-1)-b)/24 = t^3/(3b^5).
Let A=A(q,0) and D=q d/dq. Since A_n(0,0)=(2n-1)!!, conversion to ordinary series yields
A(q,z)=A+z(DA-A+1)/3+z^2 q(D^3-D)A/9 mod z^3.
The base Gaussian recurrence is A-1=q(2D+1)A. With M=M(q,0) and A=1/(1-qM), it is equivalent to
2q DM=M-1-qM(M+1).
Substitution into qM(q,z)=1-1/A(q,z) gives the exact expansion
[z] M(q,z)=(DM+q M^2)/3,
[z^2] M(q,z)=D^2 M/18-DM/36-q(DM+M)/12
                 +q M^2/36+2q M DM/9+q^2 M^3/9.             (1)
For an explicit algebra check, [z^2] before reduction is
(D^3-D)A/(9 A^2)-(DA-A+1)^2/(9q A^3).
Both expressions reduce using the displayed Riccati equation to
(qM-1)(8M^2 q^3-8M^2 q^2+2M^2 q+5M q^2+4M q-M-3q^2-4q+1)/(72q^2).
These are formal identities (the quotients have removable apparent negative powers).

At z=0 the Gaussian moments have S-fraction down weights 1,2,3,... (matchings counted by open/close paths, with the number of open arcs as down weight). The first-return quotient qM=1-1/A removes the first S-fraction layer. Pairing successive steps of its Dyck paths gives the monic tridiagonal matrix J, indexed 0,1,...:
J_(i,i+1)=1, beta_0=2, beta_i=4i+3 (i>=1),
lambda_i=J_(i,i-1)=2i(2i+1) (i>=1).
Thus m_n(0)=(J^n)_(0,0).

Define s=1+z/3+z^2/36, d=-z^2/12, eps=z/3+z^2/36. The moment generating function of sJ+dI is
N(q)=(1-dq)^(-1) M(sq/(1-dq)).
Adding eps E_00 gives N/(1-eps q N), by the rank-one resolvent identity (also a formal walk expansion). Its first two coefficients are exactly (1). After diagonal similarity to make the superdiagonal one, the resulting Jacobi deformation, modulo z^3, is
J(z)_(0,0)=2+z,
J(z)_(i,i)= (4i+3)(1+z/3)+i z^2/9 (i>=1),
J(z)_(i,i-1)=2i(2i+1)(1+2z/3+z^2/6) (i>=1),
J(z)_(i,i+1)=1.                                             (2)
In particular m_n(z)=(J(z)^n)_(0,0) mod z^3 for ALL n. This extends the first-z rank-one formula in Agent15's work. It does not assert an exact tridiagonal formula at higher z degrees.

## 2. Coefficientwise tridiagonal positivity and inverse-trace comparison

All comparisons below are coefficientwise in the ring Q[z]/(z^3), and also in auxiliary nonnegative variables when present. For any contiguous principal block B of J of length k>=1, put P=det B, d_B=tr B^(-1), c_B=tr B^(-2). If the block begins at 0, let t_B=(B^(-1))_00 and b_B=(B^(-2))_00; otherwise set t_B=b_B=0. All blocks are diagonally similar to SPD symmetric matrices.

Here are elementary useful bounds: d_B<=k, c_B<=d_B^2, t_B,b_B>=0. For the trace bound use the LU factorization of J with L unit lower bidiagonal, L_(i,i-1)=2i+1, and U upper bidiagonal with pivots 2i+2 and superdiagonal one. For a block beginning at h>0, the product of the restricted L,U has the same offdiagonals and differs from B only by subtraction of the positive first-diagonal weight 2h+1. Both symmetrizations are SPD, so the positive addition decreases inverse trace. For the restricted LU product the increment in the trace when appending index j satisfies v_h=1/(2h+2), v_j=((2j+1)/(2j+2))v_(j-1)+1/(2j+2); hence v_j<=1. (This follows immediately by summing the products of entries of U^(-1) and L^(-1) contributing to the diagonal.) Thus d_B<=k. For h>=1 and k=2 the same bound gives d_B<=2/3. The other inequalities follow from positive eigenvalues and symmetrization.

Let P(z)=det of the block of J(z), and Q(z)=[u] det(block+uI). Similarity from (2) and the matrix determinant lemma give
P(z)/P = 1+(k+t_B)z/3
      + z^2 [k(2k-1)+(4k-3)t_B-3d_B]/36,
Q(z)/P = d_B+z[(k-1)d_B+d_B t_B-b_B]/3
      +z^2 [(k-1)(2k-3)d_B+(4k-7)(d_B t_B-b_B)-3(d_B^2-c_B)]/36. (3)
For k=1 the expressions follow directly (terms with d_B t_B-b_B and d_B^2-c_B vanish). In particular P(z) is nonnegative: for k>=2 its quadratic coefficient is at least P k(2k-4)/36, and for k=1 use (2). Offdiagonals in (2) are nonnegative. Every tridiagonal minor factors into offdiagonal entries and contiguous principal minors, or is zero: recursively the smaller minimum row or column is forced to match its nearest possible column or row, while an equal common consecutive prefix separates block-triangularly at its first gap. The signs in these forced expansions are positive. Thus J(z) is TN. Adding u to the diagonal preserves TN by expansion of each contiguous principal determinant into principal subsets, which themselves separate into contiguous blocks.

We also have
0<=Q(z)<=k P(z) coefficientwise.                            (4)
The constant and linear comparisons follow from (3) and d_B<=k. For k>=3 the quadratic difference, multiplied by 36/P, is
(k-d_B)k(2k-1)+d_B(4k-3)+(k-d_B)(4k-3)t_B+4d_B t_B
 +(4k-7)b_B-3(k d_B-d_B^2+c_B)>=0,
since the last negative term is bounded below by -3k d_B and 4k-3>=3k. For k=2 and h>=1 it is at least 12-7d_B>0. At h=0,k=2 the block determinant is 8+(23/3)z+(14/9)z^2 and Q=9+(10/3)z+z^2/9; k=1 is immediate. For the leading blocks of length h<=2 the stronger Q(z)<= (9/8)P(z) holds, by these same explicit expressions. For any fixed tridiagonal minor, its u-linear coefficient on adding uI is bounded by the size of the minor times its constant-u polynomial in z, using (4) in the product factorization.

The row/column output arrays of a TN production matrix are TN (induct on the minimum time, expanding a time-zero row/column along e_0 and using Cauchy-Binet otherwise). All products here are finite at fixed indices because the matrix is tridiagonal. In particular B_z=(J(z)^n e_0)_k is TN; both outputs factor the moment Hankel. The same holds for J+u E_00 with arbitrary formal u, since its principal determinants have nonnegative u-linear increments.

## 3. Retreat determinants and growth with z-degree

It suffices to prove a one-sided consecutive-row theorem. For any moment functional, algebraic Andreief gives a Hankel minor as the functional on Vandermonde squared times a Schur product. The Littlewood-Richardson rule expands that product with nonnegative integer coefficients into individual Schur polynomials, corresponding to consecutive rows 0,...,r-1 and arbitrary increasing columns n_0,...,n_(r-1). A common minimum moment shift can be retained as a factor prod t_i^shift, so n_0>=1 whenever min I+min J>=1. All terms have the same total N. This is a universal polynomial identity in moments and applies to each coefficient.

Fix consecutive rows and columns n=(n_0,...,n_(r-1)), n_0>=1, and write H(z)=det(m_(i+n_j)(z)), H_j=[z^j]H. Let E(z) be the sum of determinants with a single column time reduced by one; G(z) the sum with two distinct times reduced by one. Such reduced lists stay increasing or develop duplicate columns (zero). Let F(z) be the sum with a single time reduced by TWO, using the convention m_(-1)=0. (Only that negative moment can occur here.)

The monic orthogonal polynomials p_k(t)=det(tI-J(z)_[0,k)) give a unit lower triangular row change sending moment columns of time n>=0 to J(z)^n e_0 restricted to the first r rows. This follows from e_0^T p_k(J(z))=e_k^T by the three-term recurrence. Therefore det((J(z)+uI) B_z[:,n-1]) on those rows is H+u E+u^2 G+..., by column multilinearity. Its Cauchy-Binet expansion has kernel minors of the first r rows of J(z)+uI. Each uses r columns from 0..r, with one omitted index h. It equals the leading block determinant of length h, since the remaining trailing superdiagonal chain has weight one. From (4) and TN of B_z,
0<=E(z)<=R H(z), R=r for r>=3 and R=9/8 for r=2.             (5)
At z=0, G_0<=binom(r,2) H_0: each leading block has [u^2] det(B+uI)/det B = e_2(eigenvalues of B^(-1)) <= (h-1)d_B^2/(2h)<=binom(h,2). All these comparisons are uniform in column gaps.

We record the exact bound on the exceptional negative-time column needed at n_0=1. For a column list starting at 0, with all remaining times positive, let H^0 be its base-z=0 determinant and H^- replace the first time 0 by -1, with m_(-1)=0. Then
-r H^0 <= H^- <=0.                                         (6)
In the monic basis at z=0 the first column becomes q_k=ell((p_k(t)-p_k(0))/t), where ell(t^n)=m_n(0). For k>=1 this is the second-kind polynomial at zero, q_k=(-1)^(k-1) det J_[1,k); this follows by applying ell to the three-term recurrence for (p_k(y)-p_k(t))/(y-t), starting at 0,1. Write P_k=prod_(j=1)^k 2j, E_k=prod_(j=1)^k(2j+1), omega_k=P_k/E_k, t_k=(J_[0,k)^(-1))_00. From LU, t_k=sum_(j=0)^(k-1) E_j/P_(j+1)=1/omega_k-1 (telescope consecutive ratios). Thus q_k=(-1)^(k-1) P_k t_k and q_0=0. After multiplying the first r rows by L^(-1), the transformed e0 has kth entry (-1)^k E_k, while q has kth entry (-1)^(k-1) E_k sum_(j<=k) omega_j t_j. The sum is sum_(j<=k)(1-omega_j), between 0 and k+1<=r. The other columns of both determinants are J times the TN right output (time reduced by 1), hence after L^(-1) they are U times that output. Laplace expansion along the first column has matching alternating signs for e0, opposite signs for q, and all complementary minors nonnegative. This proves (6).

In F_0 (the z-constant of the two-retreat sum F, not the original zeroth moment), a retreat of a non-first time by two is nonnegative/zero unless the preceding gap equals one. In that case it either creates a duplicate or crosses exactly one predecessor, and its negative determinant is precisely the term of G_0 where BOTH these adjacent times were reduced by one. Distinct crossings use distinct terms of G_0. The first time retreat is nonnegative unless n_0=1, when (6) bounds it below by -r times the corresponding single-retreat determinant. Consequently
F_0 >= -G_0-r E_0 >= -G_0-r^2 H_0,
(2/3) F_0+(1/4)G_0 >= -(7/8)r^2 H_0.                       (7)
Indeed G_0<=r(r-1)H_0/2, so the magnitude on the right can even be reduced to (2/3)r^2+(5/24)r(r-1). The bound suffices without assuming existence of any negative spectral moment.

For growth, let H^(v) denote the same determinant for J+v E_00, and write U_j=[v^j]H^(v)>=0. The exact scale-translation-rank-one identity (2) implies
H_1=N H_0/3+U_1/3,
H_2=N(2N-1)H_0/36+(4N-3)U_1/36+U_2/9-L_H/12,             (8)
where L_H is the derivative at translation zero of H for J+tI. This follows by homogeneity: s^N H^(eps/s), plus the translation term d L_H, and eps/s=z/3-z^2/12. Translation differentiates each moment with factor its time. Row-retreat terms vanish since rows are consecutive (row 0 has coefficient 0 and other retreats duplicate); the remaining column-retreat terms give L_H=sum_j n_j H_(n-e_j)(0). Thus 0<=L_H<=N E_0<=Nr H_0. Hence
H_1>=N H_0/3,
H_2>= beta H_1, beta=(2N-1-3r)/12.                        (9)
These bounds are for the unbounded one-sided minors, not numerical approximations.

## 4. Low-root expansion and positivity

The exact recurrence f_n=(I-D_1)^(-1)((x+z)f_(n-1)(x+z)) implies, modulo (x^3,z^3), for n>=2,
f_n=A m_n-B m_(n-1)+C m_(n-2),
A=1+x/2+x^2/6,
B=(z/2+z^2/4)x+(1/3+z/2+z^2/4)x^2,
C=(2/3)z^2 x^2.                                           (10)
For n=1 use m_(-1)=0 and add the correction x z^2/4+x^2(z/3+z^2/4). To check (10), if b_(n,j)=[x^j]f_n, coefficient comparison gives
2b_(n,1)=m_n-z f_(n-1)(z),
3b_(n,2)=b_(n,1)-f_(n-1)(z)-z f'_(n-1)(z).
Substitute the first equation into the second and retain z-degree<=2; the n=1 exception is obtained directly from f_1=x+2+z. For n>=2 the stated expression uses only nonnegative-index moments.

Let D_f be the one-sided f minor. Ignoring the exception for a moment, multilinearity gives
[x^2] D_f = C_r H-(1/3+b_r z+b_r z^2/2) E
                 +z^2[(2/3)F+(1/4)G],
C_r=(3r^2+r)/24, b_r=(r+1)/4.
At n_0=1 the sole exception entry is (0,0), and its contribution to the rectangle is nonnegative: the cofactor has all moment indices >=3, its constant and linear-z bands at x=0 are TN return minors, and its x-linear coefficient at z=0 is (r-1)/2 times its positive base moment minor, by (10). No other exception entry exists. Consequently, using (5),(7),
[x^2 z^2]D_f >= g_r H_2-b_r R H_1-(b_r R/2+7r^2/8)H_0,
g_r=C_r-R/3.                                               (11)
Here g_r>0 at all r>=2. For N>=r^2, (9) makes (11) nonnegative provided
g_r beta >= b_r R+(3/N)(b_r R/2+7r^2/8).                   (12)
For r>=7 use R=r; dividing by g_r gives beta>=6(r+1)/(3r-7)+9(8r+1)/(N(3r-7)). The RHS decreases with r>=7 and N>=r^2, and the LHS increases; the inequality holds at r=7,N=49. For r=2,3,4,5,6 the inequality holds respectively for N>=37,85,50,42,39, by direct rational substitution and monotonicity in N. The lower z-bands of [x^2] follow from the same inequalities: [x^2] at z=0 is at least g_r H_0, and at z=1 is at least g_r H_1-b_r R H_0, since beta<=N/3. For x-linear coefficients use [x]D_f=rH/2-(z/2+z^2/4)E plus the nonnegative exception. At the stated high-N thresholds beta>=1+3/(2N) and N>=r^2, so (5),(9) prove their signs too. The x-constant band is TN by (2). Rank 1 follows from the original recurrence.

The only finite remainder is ranks 2..6 with N below the explicit thresholds, consecutive rows, n_0>=1. The accompanying exact certificate enumerates every increasing list meeting these conditions, and uses integer arithmetic modulo (x^3,z^3), computing the full univariate-in-x recurrence with z truncated BEFORE extracting the low x rectangle (so high x coefficients feeding the resolvent are not lost). It checks every coefficient of each determinant by subset/permutation DP. Results:
r=2,N<=36: 289 patterns;
r=3,N<=84: 13,429 patterns;
r=4,N<=49: 3,774 patterns;
r=5,N<=41: 509 patterns;
r=6,N<=38: 4 patterns.
All 18,005 patterns PASS. Minimal x^2 z^2 coefficients respectively 4, 79404, 23402131200, 368696763187200000, 569737766690759245824000000 (each at the smallest allowed column list). The analytic inequality proves ALL remaining cases; this is not extrapolation from a bounded index scan. The Schur reduction then establishes both arbitrary lists. Homogeneity restores a.

## 5. Scope and reproducibility

Run [mixed quadratic band replay](../sims/ramanujan-mixed-quadratic-agent1.py) with Python 3 (standard library only). In addition to the complete finite residual above, it checks the exact Jacobi representation and (10) directly against the original recurrence through moment 84. These diagnostics are not premises for the formal identities. The unresolved boundaries for the quadratic mixed band are f minors with minimum moment 0 and original F minors with minimum moment 1 or F_0; the new Jacobi deformation and retreat comparison are intended to address them next. Full independent-variable HTP, higher x and z degrees, and independent mathematical/priority review remain open.
