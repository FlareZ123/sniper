# Spectral centralizer proof of Odake's diagonal and closure conjectures

Author: Agent 77, 2026-12-13. Author-level complete candidates for Conjectures 2 and 3 of arXiv:1912.12381v1. Depends on the [finite-cut recurrence theorem](../results/finite-cut-darboux-agent77.md), exact blob a43f0e3f17376ece0cf11a08da782630973b2354. Independent mathematical reviews and source/priority clearance pending.

## 1. Exact statement, result, and degree qualification

The original source is S. Odake, J. Math. Phys. 61, 053505 (2020), [arXiv:1912.12381v1](https://arxiv.org/abs/1912.12381). Conjecture 2 (3.21) says that the diagonal recurrence coefficient satisfies
\[
 r_{n,0}=-I(E_n)/D_L(E_n),\qquad
 D_L(z)=\prod_{j=1}^L\alpha_j(z)\alpha_{2L+1-j}(z),
\]
with I a polynomial of degree L in the MP case and at most 2L in the cH case. Here the alpha's are the paired spectral shifts of (4.7)–(4.10); X has degree L and satisfies the central-difference condition of Theorem 2. Conjecture 3 (4.5), (4.13)–(4.14) is the generalized closure relation with R_{-1}=-I.

We prove the entire spectral-polynomial and operator-closure assertions for both families, on the full degree-preserving parameter domain of Conjecture 1, without requiring deformed orthogonality. In fact
\[
 \deg I\le L\quad\text{(MP)},\qquad
 \deg I\le \lfloor3L/2\rfloor\quad\text{(cH)}.
\]
For real MP parameters with sin(phi) nonzero the degree is exactly L except when L is odd and cot(phi)=0, when it is strictly less. Thus the literal unconditional equality "deg I=L" in C2 is false, even in a genuinely orthogonal example; section 6 gives an explicit example and proves the precise generic equality. In the cH case the claimed degree upper bound is strengthened. At a zero of D_L(E_n) the division in (3.21) must not be made; the multiplied identity I(E_n)=-D_L(E_n)r_{n,0} and the closure identity remain valid. In the source's distinct-frequency region b_1>2L all these denominators are nonzero.

## 2. A centralizer lemma for classical polynomial difference operators

Use t=ix and T f(t)=f(t+1), as in the recurrence proof. Work over the characteristic-zero generic parameter field K. The ordinary operator H=A(t)T+C(t)T^{-1}+D(t) has nonconstant polynomial A, polynomial C,D, and a polynomial eigenbasis p_n of every degree. For MP deg A=1 and for cH deg A=2.

**Lemma 1.** If S is a finite rational difference operator commuting with H and mapping K[t] into K[t], then S is a polynomial in H over K.

First, the coefficients of S themselves are polynomials: for S=sum_{j=m}^s s_j(t)T^j evaluate on the monomials 1,t,...,t^{s-m}. The matrix with entries (t+j)^h has nonzero constant Vandermonde determinant, so solving for the s_j over K[t] proves polynomiality. The same argument shows a finite rational difference operator annihilating every polynomial is the zero operator.

Suppose S is nonzero and s is its largest shift with s_s nonzero. The coefficient of T^{s+1} in [H,S]=0 gives
\[
 A(t)s_s(t+1)=s_s(t)A(t+s).
\]
For s>=0 its rational solutions are
\[
 s_s(t)=c\prod_{h=0}^{s-1}A(t+h),\quad c\in K.
\]
Indeed division by the displayed nonzero product yields a rational function of period 1, necessarily constant: a finite pole would have infinitely many translates, and a polynomial of positive degree cannot be periodic in characteristic zero. The same argument for s<0 gives
\[
 s_s(t)=c\Big/\prod_{h=s}^{-1}A(t+h).
\]
This is not a nonzero polynomial since A is nonconstant. Thus s>=0. For s>=0 subtract cH^s, whose largest-shift coefficient is exactly the product above. This removes shift s while retaining both polynomiality and commutation. Descend finitely through the nonnegative shifts. A nonzero remainder supported only at negative shifts is impossible by the same argument. This proves the lemma, including deg_H S<=max shift of S. It uses no general centralizer theorem.

The ring of finite rational difference operators has no zero divisors: the coefficient of the greatest shift in a product of two nonzero operators is the product of their greatest-shift coefficients, one translated, and is nonzero. We will use this elementary fact for cancellation.

## 3. Darboux transfer to the deformed polynomial space

Keep the notation and exact parameter scope of the finite-cut recurrence proof: M virtual indices; denominator Xi of degree ell; F maps p_n to q_n(t)=P_{D,n}(-i(t+M/2)); B is the rational reverse and BF=pi(H), pi(z)=product_nu(z-epsilon_nu). For M=0 take F=B=1 and pi=1. The source's deformed eigenoperator (A.35)–(A.38), in the same anchored output coordinate, is denoted by H_D. It satisfies H_D q_n=E_n q_n. This equation is explicitly asserted in §2.2.1 for the determinant polynomials, with the displayed leading-coefficient assumptions. Equivalently H_D is the gauge-normalized Darboux transform.

Thus (H_D F-FH)p_n=0 for all n, and Lemma 1's Vandermonde argument gives H_D F=FH as an operator identity. Then (BH_D-HB)F=0 by BF=pi(H), and the no-zero-divisors fact gives BH_D=HB.

**Lemma 2.** Any finite rational difference operator Z diagonal on all q_n is a polynomial in H_D over K.

Indeed [Z,H_D]F annihilates all p_n, so it vanishes; cancellation gives [Z,H_D]=0. Consequently S=BZF commutes with H and is diagonal on p_n (with eigenvalues pi(E_n) times those of Z), hence maps every polynomial to a polynomial. Lemma 1 gives S=P(H). Each virtual seed sequence u_nu of the recurrence proof satisfies F u_nu=0 and H u_nu=epsilon_nu u_nu; hence P(epsilon_nu)=0. The virtual energies are distinct over K: for MP their differences are proportional to distinct index differences; for cH within type s the difference for d,e is (d-e)(d+e+1-S_s+S_other), and across types it is (d+e+1)(d-e+S_other-S_s), with S_s=a_s+c_s. None of these is identically zero for allowed distinct indices within each type. Thus P(z)=pi(z)Q(z) for a polynomial Q. By the intertwining identity,
\[
 BQ(H_D)F=BFQ(H)=\pi(H)Q(H)=BZF.
\]
Cancel the two nonzero operators B,F. This proves Z=Q(H_D).

This transfer is algebraic; it does not depend on completeness in a Hilbert space, and the conclusion is a genuine finite-difference operator identity rather than only an identity on physical states.

## 4. Closure defect is a polynomial in the deformed Hamiltonian

Let X mean multiplication by the original X at the anchored output coordinate. By the finite-cut recurrence theorem,
\[
 Xq_n=\sum_{k=-L}^L r_{n,k}q_{n+k},\quad q_m=0\text{ for }m<0.
\]
The commutator is [H_D,X]=H_DX-XH_D. Induction gives
\[
 (\operatorname{ad}H_D)^i Xq_n
 =\sum_{k=-L}^{L} (E_{n+k}-E_n)^i r_{n,k}q_{n+k}.
\]
For i=0 this means the multiplier 1, including k=0. Terms of negative index are simply omitted.

Define G(u,z) by pairing the positive and negative k shifts:
\[
 G(u,z)=\prod_{k=1}^L(u-\alpha_{+k}(z))(u-\alpha_{-k}(z))
       =u^{2L}-\sum_{i=0}^{2L-1}R_i(z)u^i.
\]
For MP the paired sum is 0 and product -4k^2 sin^2(phi); for cH the paired sum is 2k^2 and product k^2(k^2-4z-(b-1)^2), b=a_1+a_2+c_1+c_2. Thus all R_i are polynomials and the signs agree exactly with (4.13). As an unordered pair evaluated at E_n, the roots are E_{n+k}-E_n and E_{n-k}-E_n, using the polynomial expression for E even for negative labels. No choice of square-root sign matters. G(0,z)=D_L(z), since there are 2L roots.

Consider the finite rational difference operator
\[
 Z=(\operatorname{ad}H_D)^{2L}X
   -\sum_{i=0}^{2L-1}(\operatorname{ad}H_D)^i X\,R_i(H_D).
\]
Order matters: R_i(H_D) acts on the right, exactly as in the source. The recurrence and G give Zq_n=D_L(E_n)r_{n,0}q_n: every nonzero k is a root and vanishes. Lemma 2 now yields Z=Q(H_D). Define I=-Q. Then
\[
 I(E_n)=-D_L(E_n)r_{n,0},\qquad
 (\operatorname{ad}H_D)^{2L}X
 =\sum_{i=0}^{2L-1}(\operatorname{ad}H_D)^i X R_i(H_D)-I(H_D).
 \tag{1}
\]
The latter is exactly (4.17), or (4.5) after the source's similarity transformation. It has been proved as an operator identity over the generic rational field, with no division by the frequencies.

## 5. Degree estimates, including a stronger cH bound

For a rational function f(t), let deg_inf f be its Laurent degree at infinity (deg_inf 0=-infinity); for a finite difference operator let deg_inf be the maximum of its coefficient degrees. Shifts preserve this degree, products have degree at most the sum, and
\[
 \deg_{\infty}[A_1,A_2]\le
 \deg_{\infty} A_1+\deg_{\infty} A_2-1 .
 \tag{2}
\]
Indeed the coefficient contribution from f(t)T^j and g(t)T^k is f(t)g(t+j)-g(t)f(t+k); the leading terms cancel since both shifts preserve them. Sum the pairwise contributions.

The coefficients of H_D in (A.35) have Laurent degree at most p, with p=1 for MP and p=2 for cH. Its coefficient of T^1 has degree exactly p, because all ratios of shifted denominator polynomials tend to 1 and the original potential is degree p with nonzero leading coefficient. Anchoring is a constant translation and does not change degrees. Hence the largest-shift coefficient of any nonconstant Q(H_D), deg Q=d, is the leading coefficient of Q times the product of d shifted leading-shift coefficients of H_D, of Laurent degree exactly pd. For a nonzero constant polynomial the assertion is also true at d=0.

Multiplication by X has degree L. Equation (2) gives
\[
 \deg_{\infty} (\operatorname{ad}H_D)^i X\le L+i(p-1).
\]
In MP all R_i are constants; therefore deg_inf Z<=L, proving deg I=deg Q<=L.

For cH each paired quadratic in G(u,z) has coefficients of z-degree zero in u^2 and u and degree at most one in the constant term. To obtain u^i, any occurrence of a z factor costs a drop of two in u-degree from the maximal 2L. Consequently
\[
 \deg_z R_i\le\lfloor(2L-i)/2\rfloor.
\]
The i-th summand of Z has Laurent degree at most L+i+2 floor((2L-i)/2)<=3L, and its initial commutator also has degree at most 3L. Therefore 2 deg I<=3L, proving the strengthened bound.

## 6. MP leading coefficient and literal-degree counterexample

We prove equality in the MP bound generically and exactly characterize the possible strictness for real phi.

For an operator of Laurent degree at most p, define its degree-p symbol as the Laurent polynomial in y formed by the t^p coefficient of each shift T^j, represented by y^j (zero coefficients allowed). For operators of respective bounds p,q, the degree-(p+q-1) symbol of their commutator is
\[
 \sum_{j,k}(qj-pk)a_{j,p}b_{k,q}y^{j+k}.
 \tag{3}
\]
This follows by expanding the shifts to first order in 1/t; the terms involving one subleading coefficient cancel pairwise. The leading symbol of H_D at p=1 is the same as the undeformed H: in the source (A.35) all ratios of shifted Xi tend to 1, and parameter and anchor shifts do not change the linear potential's leading terms. Thus for MP the degree-L symbol of each iterated commutator, and hence of Z, depends only on the leading coefficient c_X of X in x, phi and L; it is precisely the symbol for the undeformed case D=empty, multiplier c_X x^L. The R_i are the same constants there. Since Z=Q(H_D) with degree <=L, its degree-L symbol is [z^L]Q times the L-th power of the nonzero common degree-one symbol of H_D. Hence [z^L]Q is exactly the undeformed value. No assertion about lower symbol degrees is needed.

For the ordinary MP polynomials the three-term recurrence (3.2) has coefficients
\[
 A_n=(n+1)/(2\sin\phi),\quad
 B_n=-(n+a)\cot\phi,\quad
 C_n=(n+2a-1)/(2\sin\phi).
\]
For fixed L and n>=L, the diagonal coefficient of x^L is a sum over walks of L steps, increments -1,0,1, total increment 0. Every path contributes a polynomial of degree at most L in n; the coefficient of n^L is
\[
 C_L(\phi)=[y^0]\left(\frac{y+y^{-1}}{2\sin\phi}-\cot\phi\right)^L.
\]
Thus in general
\[
 [z^L]I(z)=-D_L\,c_X\, C_L(\phi)/(2\sin\phi)^L,
 \qquad D_L=\prod_{k=1}^L(-4k^2\sin^2\phi).
 \tag{4}
\]
For real sin(phi) nonzero, terms in C_L have the form L!/(j!j!(L-2j)!) (2 sin phi)^(-2j)(-cot phi)^(L-2j). If cot phi is nonzero, all nonzero terms have the same sign (as L-2j has fixed parity), so their sum is nonzero. If cot phi=0, it is nonzero for even L (the j=L/2 term) and zero for odd L. The leading coefficient c_X is nonzero by definition of L. Formula (4) proves the stated precise degree claim.

For a concrete counterexample to the printed unconditional "deg I=L" choose MP a=3, phi=pi/2, D={2}, Y=1. The virtual polynomial is P_2^{(1-a)}(x;pi/2)=2x^2+2, so Xi=2x^2+2 and its roots are +/- i, outside the closed strip |Im x|<=1/2. This satisfies the source's ordinary/virtual parameter conditions and Hermitian deformed strip condition (A.27), not just the nonorthogonal extension. Its degree ell=2 is even, and (B.1)–(B.2) have nonzero leading coefficients for every n>=0. The central-difference inverse with zero constant is X=(2/3)x^3+(13/6)x, so L=3. By parity (2.28), q_n has parity (-1)^n in the original x-coordinate. Multiplying by the odd X changes that parity. The unique recurrence therefore has r_{n,0}=0 for every n. The MP denominator D_L is a nonzero constant, and the distinct energies E_n=2n imply I identically zero. It cannot have degree 3. This directly falsifies the literal degree equality within the intended orthogonal setting, while (1) and the upper bound prove the substantive conjectured form. The source's generic-degree interpretation is true by (4).

## 7. Specialization and scope

As in the finite-cut proof, all identities are over K initially. Fix D, the degree L of X, and a degree-preserving specialization of the source parameters and X. By (B.3)/(C.3) the polynomial Xi at the shifted parameter lambda+delta in (A.35) is nonzero: its scalar multiple is P_{D,0}, and the scalar is the nonzero product of leading factors at n=0. The original Xi is nonzero by assumption. Thus H_D is a well-defined rational difference operator there. The coefficients of I can be specialized with no hidden singularity: choose d+1 nonnegative labels with pairwise distinct specialized energies, where d is the upper bound in section 5. Such labels exist because the MP spectral slope is nonzero and the cH eigenvalue is a nonconstant quadratic. For these fixed labels r_{n,0} is regular at the specialization by descending polynomial comparison as proved in the recurrence manuscript. Interpolate the polynomial I of degree <=d from the values -D_L(E_n)r_{n,0}. The interpolation Vandermonde is nonzero at the specialization, showing its coefficients are regular there. The generic identities (1) now specialize; equality of rational difference operators can also be checked after clearing the nonzero polynomial denominators of H_D and their shifts. Degree bounds remain valid. No assumption of distinct virtual energies is needed at the final specialization.

If D_L(E_n) vanishes, (1) remains an identity and the quotient in (3.21) is only meaningful where its denominator is nonzero (or under a justified parameter-continuation convention). This issue is distinct from the MP degree counterexample, whose denominator never vanishes. In the source's physical distinct-frequency regime b>2L and n>=0 the division is harmless. The generalized closure is unconditional on the degree-preserving rational domain. This establishes the original C3 and the precise C2 verdict stated in section 1.

## Independent review obligations

Check (i) the elementary rational centralizer lemma and seed-energy divisibility, (ii) exact signs/order of R_i and the closure defect, (iii) the Laurent degree inequality and cH improvement, (iv) the principal-symbol comparison and the literal orthogonal MP example, and (v) the specialization argument. C1 is a separate dependency; the closure proof uses its recurrence but would already settle C2/C3 on the orthogonal domain using the source's Theorem 2. For mathematical review of C3 on the original orthogonal domain, C1 review is not logically necessary. Scoped searches on 2026-12-13 for later MP/cH generalized closure proofs and the original identifier found the original paper and the author's list through April 2026, but no later full proof. The literature/source decision is independent of author-level proof status. Do not equate numbered consequences or generic/literal versions with extra original counts beyond the distinct C2 and C3 questions.
