# Finite-cut Darboux proof of Odake's Conjecture 1

Author: Agent 77. 2026-12-13. Author-level complete candidate; independent mathematical reviews and priority clearance pending.

## 1. Statement and conventions

S. Odake, *Recurrence relations of the multi-indexed orthogonal polynomials VI: Meixner–Pollaczek and continuous Hahn types*, J. Math. Phys. 61 (2020), 053505, [arXiv:1912.12381v1](https://arxiv.org/abs/1912.12381), Conjecture 1 after Theorem 2 (p. 12), asks for the constant-coefficient recurrence (3.15) for **any** parameter and index set of §2.2.1, not just orthogonal deformations. We keep the degree assumptions explicitly imposed there: the denominator polynomial has degree ell, and every indicated multi-indexed polynomial has degree ell+n (nonzero leading coefficients). Distinct virtual indices are required within each type. There is no parity restriction on ell.

Write Xi for the denominator polynomial, P_n for the ordinary polynomials, and Q_n=P_{D,n} for the multi-indexed polynomials defined by (2.21)–(2.27). Let Y be any polynomial and X satisfy
\[
 X(x+i/2)-X(x-i/2)=i\Xi(x)Y(x).
\]
For nonzero Y let L=ell+deg Y+1=deg X. The claim is
\[
 XQ_n=\sum_{k=-L}^{L}r_{n,k}Q_{n+k},\qquad Q_m=0\quad(m<0).
\]
The constant of X is immaterial. We prove this for both MP and cH, including arbitrary mixed type-I/type-II index sets. The argument does not assume simple roots of Xi, disjoint roots of its translates, existence of a Hermitian deformed parameter region, or any deformed orthogonality.

We first work over a characteristic-zero rational function field K of generic parameters: MP uses a and exp(i phi), cH uses independent a_1,a_2,c_1,c_2 (later c_s=conjugate(a_s)). For cH put S_s=a_s+c_s, b=S_1+S_2; for MP set S_1=2a and c_1=a_1=a. The number M of virtual indices is fixed. For M=0 the ordinary three-term recurrence immediately proves the assertion, so assume M>=1. All polynomial arguments below are in t=ix; the original variable is x=-it.

## 2. A rational lattice Darboux factorization

Let T f(t)=f(t+1). The ordinary second-order operator is
\[
 H=A(t)(T-1)+C(t)(T^{-1}-1),
\]
where A=v(a+t), C=v^{-1}(a-t), v=exp(i(pi/2-phi)) for MP, and A=product_s(a_s+t), C=product_s(c_s-t) for cH. Its ordinary polynomial eigenfunctions p_n(t)=P_n(-it) have eigenvalues E_n=2n sin(phi) (MP) or n(n+b-1) (cH), respectively (2.3)–(2.7), (A.14).

For a type s define an algebraic gauge g_s on the integer lattice by
\[
 {g_s(t+j+1)\over g_s(t+j)}
 ={1-c_s+t+j\over a_s+t+j}.
\]
It suffices to set g_s(t)=1 and use this recurrence for integer j; at a fixed lattice base all entries are rational functions of t. These gauges may be rescaled by an arbitrary nonzero common rational scalar per type. Let U_j be the row of M seed entries
\[
 U_{j,\nu}=g_s(t+j)\xi_{d_\nu}^s(-i(t+j)),
\]
using the source's virtual polynomials (2.16)–(2.17); s is the type of column nu. For MP there is only one type. The sequences are eigenvectors of H on this lattice: replacing a_s by 1-c_s and c_s by 1-a_s changes A and C to their twisted values A', C' after conjugation by g_s, with extra diagonal constant A'+C'-A-C. This is (1-2a)2 sin(phi) for MP and (1-S_s)S_other for cH. Adding the corresponding twisted polynomial eigenvalue gives precisely
\[
 \epsilon_\nu=2(d_\nu+1-2a)\sin\phi\quad\text{(MP)},\qquad
 \epsilon_\nu=(d_\nu+1-S_s)(d_\nu+S_{\rm other})\quad\text{(cH)}.
\]
The same calculation uses only (2.3)–(2.7) and the displayed gauge ratio. In particular it is valid as a rational lattice identity.

Let F be the forward determinant of (2.22) or (2.24), with output window anchored at its *left* node. Thus F has support T^0,...,T^M and
\[
 Fp_n(t)=q_n(t):=Q_n(-i(t+M/2)).
\]
It is a scalar multiple of the monic order-M Casoratian annihilator of the seed sequences. Here and below a row r of F is supported on columns r,...,r+M. To see the annihilation explicitly, the factors of (2.18)–(2.19) in a window of N consecutive nodes with left node t_0, indexed 0<=j<N, are
\[
 R^s_j=(-1)^j i^{1-N}(a_s+t_0)_j(c_s-t_0-(N-1))_{N-1-j}.
\]
Their successive ratio is the inverse gauge ratio; hence R^s_j g_s(t_0+j)=K_s is independent of j. In MP, multiplying each raw determinant row (seed columns g_1 xi and final column f) by R^1_j gives the source's determinant up to a nonzero scalar. In cH, multiply by R^1_j R^2_j, then remove the constant K_s from each seed column; this gives exactly the columns (2.27) and final column R^1_j R^2_j f. Division by the source factor B and the phase are scalar row normalizations. Thus F annihilates each U column. For a window of M nodes the same calculation with (2.21)/(2.23) gives
\[
 \det U_J=\kappa_J\,\Xi(-i(t_0+(M-1)/2)),\qquad
 \kappa_J=i^{-M(M-1)/2}
 {\prod_s K_s^{m_s}\over \prod_s\prod_{j=0}^{M-1}R^s_j}\,\mathcal A,
 \tag{1}
\]
where m_s is the count of seeds of type s, sum m_s=M, and
\[
 \mathcal A=1 \quad\text{(MP)},\qquad
 \mathcal A=\prod_{s=1}^2\prod_{h=1}^{m_{\rm other}-1}
 (a_s+t_0)_h(c_s-t_0-(M-1))_h\quad\text{(cH)}.
\]
Empty products are 1, including when m_other=0. These are precisely (2.25) and the phase in (2.21)/(2.23). A simultaneous column rescaling only changes kappa. The same relation for any subset of the seeds holds with the corresponding counts. The source leading coefficients (B.1), (C.1) are nonzero in K for each subset: within-type degree differences are nonzero, the virtual classical leading coefficients are nonzero, and the mixed factors are nonzero parameter polynomials. Consequently consecutive seed minors, including the first and last M rows of an M+1 window, are nonzero rational functions. Uniqueness of the monic annihilator follows by solving for its M lower coefficients against an invertible consecutive M by M minor.

We give the required Darboux identity rather than invoking deformed orthogonality. For a tridiagonal operator H_j=A_j T+C_j T^{-1}+D_j and a nonzero seed eigenvector u of energy epsilon, set r(t)=u(t+1)/u(t),
\[
 F_1=T-r(t),\qquad B_1=A_j(t)-{C_j(t)\over r(t-1)}T^{-1}.
\]
Expanding, the coefficients of T,T^{-1} in B_1F_1 are A_j,C_j, and its diagonal is -A_j r-C_j/r(t-1)=D_j-epsilon by the eigenvector equation. Thus B_1F_1=H_j-epsilon, and H_{j+1}=F_1B_1+epsilon is again tridiagonal with nonzero outer coefficients. H_{j+1}F_1=F_1H_j. Apply this successively to the transformed seed eigenvectors. They are nonzero, by the nonzero consecutive minors (the transformed next seed is a nonzero scalar times the next Casoratian divided by the preceding one). Equivalently, monicity and uniqueness show that a transformed seed is zero only if the augmented consecutive minor is identically zero. All these coefficients and seed ratios are rational on the lattice. The product F^mon of first-order forward factors is the monic annihilator above. The product B^mon of reverse factors in reverse composition satisfies
\[
 B^{\rm mon}F^{\rm mon}=\pi(H),\qquad \pi(z)=\prod_{\nu=1}^M(z-\epsilon_\nu),
\]
by intertwining at each step. Write F=h F^mon using the nonzero determinant normalization, and B=B^mon h^{-1}. We have
\[
 BF=P:=\pi(H),\qquad \operatorname{supp}B\subseteq\{-M,\ldots,0\}.
 \tag{2}
\]
P has polynomial coefficients in t. F maps K[t] to K[t], since p_n are a polynomial basis and q_n are polynomials by the source definitions.

A formal transpose property will also be needed. Let W_j be diagonal lattice weights, initially W_0(t+1)/W_0(t)=A(t)/C(t+1). For a single step put W_{j+1}(t)=-W_j(t)A_j(t)/r(t). Directly, B_1=W_j^{-1}F_1^T W_{j+1}, using W_j(t-1)A_j(t-1)=W_j(t)C_j(t). It follows that the next tridiagonal operator is symmetric for W_{j+1}, so the argument iterates. Here transpose means ordinary bilinear matrix transpose, not complex conjugation. Multiplying the steps and inserting the gauge h gives
\[
 B=W_0^{-1}F^T D,\qquad D=W_M h^{-2}
 \tag{3}
\]
with diagonal D. In particular B Z F is symmetric for W_0 for **any** diagonal multiplication Z; no analytic condition on D is needed.

## 3. Finite-cut pole cancellation (main lemma)

Work on the formal integer lattice of t+j. Fix row 0 of P=BF; all its entries are in K[t]. For a cut r with -M<=r<0 let
\[
 S^{(r)}_j=\sum_{s=-M}^r B_{0s}F_{sj}.
\]
If j<=r, S_j=P_{0j}; if j>r+M, S_j=0. The remaining M entries lie on J={r+1,...,r+M}. Since every row of F annihilates U, S U=0. Hence these remaining entries are the unique row solution of
\[
 S_J U_J=-\sum_{j\le r}P_{0j}U_j. \tag{4}
\]
The complementary row P_0-S also annihilates U and equals zero on j<=r, and P_{0j} on j>r+M; its remaining entries solve the corresponding equation with the right-side sum. These sums are finite. Define Xi_J=Xi(-i(t+r+(M+1)/2)), the denominator at the boundary midpoint.

**Claim:** Xi_J S^{(r)}_j belongs to K[t] for every j. In particular the claim allows any multiplicities or coincidences among translates of Xi.

We prove the claim prime by prime in K[t], using the valuation ord_f for a monic irreducible f. Apart from the base linear factors a_s+t+k and c_s-t-k (integer k), the R's, A-normalization in (1), and the rational gauge factors are units at f; rescale each type's gauge if necessary. Thus det U_J/Xi_J is a unit. Cramer's rule in (4), with regular seed rows and polynomial P entries, proves the claim at such f.

For the base linear factors we give the full valuation calculation; this is needed in the mixed cH case. Because the parameters are independent, the base orbits for different a_s,c_s are disjoint as irreducibles over K (also a+t+k and a-t-k are distinct over C(a) for MP). At f=a_s+t+k, the gauge ratio has a single simple pole at the edge j=k to j=k+1. Normalize its type-s gauge by a power of f so that
\[
 \operatorname{ord}_f g_s(t+j)=
 \begin{cases}1&j\le k,\\0&j\ge k+1.\end{cases}
\]
Other type gauges can be made units. All seed polynomial entries are regular. For any M rows, let u be the number on the unit side (j>=k+1); each determinant term uses m_s entries in the type-s columns and must use at least e=max(0,m_s-u) of the vanishing rows for those columns. Thus its determinant has valuation >=e, without any condition on its other factors.

For the consecutive boundary J, (1) shows exactly
\[
 \operatorname{ord}_f(\det U_J/\Xi_J)=e(J).
 \tag{5}
\]
Indeed if the edge is inside J, write its left position as h (0<=h<=M-2) relative to J's leftmost node. The R^s_j have valuation 1 for j>=h+1 and zero otherwise, so their product contributes u=M-1-h. The constant K_s has valuation 1. The source normalization contributes max(0,m_other-1-h), where m_other=M-m_s (zero in MP). Their combination is
m_s+max(0,m_other-1-h)-(M-1-h)=max(0,m_s-u).
If the edge is entirely outside J, R and A are units and K_s has valuation 0 when all rows are on the unit side, or 1 when all are on the vanishing side, giving the same formula. (Edges immediately adjacent to J are included here.)

In (4), a Cramer numerator replaces one boundary row by a linear combination of rows j<=r. Such a replacement cannot increase the number of unit-side rows: all replacing rows are to the left of J and the unit side is the right side. By multilinearity its valuation is at least e(J), as P_{0j} is polynomial. Equation (5) now implies ord_f(Xi_J S_j)>=0.

For f=c_s-t-k, the gauge ratio has a simple zero on the edge k-1 to k. Normalize so type-s rows vanish to order 1 for j>=k and are units for j<=k-1. The same determinant lower bound holds with the unit side now to the left. To verify (5), if the edge is internal and the first vanishing position is h+1 (0<=h<=M-2), the R^s_j contain f exactly for j<=h, the constant K_s has valuation 1, and the A-normalization has valuation max(0,m_other-1-(M-2-h)); the resulting valuation is max(0,m_s-(h+1)). This is (5). For external edges the previous all-unit/all-vanishing calculation applies. Now use the Cramer formula for the **complementary** row P_0-S, replacing a boundary row by rows j>r+M on its right. This cannot increase the number of unit-side rows, so Xi_J(P_0-S) is regular; Xi_J P_0 is polynomial, giving the claim for S. This also covers coincident Xi roots on a base orbit, since the *entire* factor Xi_J, not a radical, appears in (5).

As every irreducible valuation is nonnegative, the claimed rational functions are polynomials. This completes the finite-cut lemma. No generic coprimality assumption on the actual denominator polynomials was used.

Set Z_s=X(-i(t+s+M/2)), the output multiplication for F row s. Discrete summation by parts gives
\[
 (BZF)_{0j}=Z_0P_{0j}
   +\sum_{r=-M}^{-1}(Z_r-Z_{r+1})S^{(r)}_j.
 \tag{6}
\]
The midpoint of the two consecutive output nodes r and r+1 is exactly the midpoint defining Xi_J. The hypothesis on X says Xi_J divides Z_r-Z_{r+1}. The claim therefore proves that every coefficient in (6) is polynomial in t. The same argument for any base row, or simply translation of row 0, proves that
\[
 K_X:=BZF\text{ is a finite difference operator with polynomial coefficients.}
 \tag{7}
\]
Its support is in {-M,...,M}. This is the essential new step: partial sums are controlled by a single consecutive seed minor even when distant denominator shifts share arbitrarily many roots.

## 4. Membership of the polynomial image and upper degree band

We show B is injective on K[t], with deg at infinity Bf <= deg f-ell. Use the leading-coefficient formulas (B.2),(C.2) with the harmless affine change t=ix. In both cases F raises every polynomial degree n by ell and multiplies its leading coefficient by
\[
 \gamma(n)=g\prod_\nu(n+S_{s(\nu)}-d_\nu-1),
 \tag{8}
\]
where g=(-i)^ell(-1)^M c^Xi_D is nonzero and independent of n. For MP there is one S_1=2a. This follows by expressing a polynomial in the p_n basis; the top term is the one with index n.

For a nonzero rational finite-shift operator B, write the Laurent expansion at infinity
\[
 B(t^d)=t^d\sum_{h\le H_0} b_h(d)t^h,\qquad d=0,1,\ldots.
\]
Each b_h(d) is a polynomial in d over K, by the binomial expansion of (t+j)^d and the Laurent expansion of the finitely many rational coefficients of B. Some b_h is nonzero: otherwise B would annihilate every monomial, contradicting (2). Let delta be the largest h for which b_h is not the zero polynomial. For all sufficiently large n, b_delta(n+ell) is nonzero. In BF(t^n), the term of degree n+ell+delta then has nonzero coefficient gamma(n)b_delta(n+ell), while all lower terms of F(t^n) contribute smaller degree. On the other hand BF=pi(H) has degree n and leading coefficient pi(E_n) on t^n. Hence delta=-ell and, as a polynomial identity in n,
\[
 b_{-\ell}(n+\ell)\gamma(n)=\pi(E_n). \tag{9}
\]
In MP, pi(E_n)=(2 sin phi)^M product(n+2a-d-1). In cH, its factor for a type-s index is
\[
 E_n-\epsilon_\nu=(n+S_s-d_\nu-1)(n+S_{\rm other}+d_\nu).
\]
Cancel the common factors in (8)–(9). For MP b_{-ell}(d) is a nonzero constant; for cH it is a nonzero constant times product(d-ell+S_other+d_nu). In particular it is nonzero in K for every nonnegative integer d. Thus B is injective on polynomials, and the stated degree-at-infinity bound holds for every polynomial, including degrees below ell. This reasoning does not assert Bf is polynomial for arbitrary f.

Now K_X p_n is a polynomial by (7), of degree <=n+L by the bound just proved, since ZFp_n has degree n+ell+L. Expand in the ordinary basis:
\[
 K_Xp_n=\sum_{m=0}^{n+L}c_{mn}p_m.
\]
Since BFp_m=pi(E_m)p_m and pi(E_m) is nonzero in K, the polynomial
\[
 ZFp_n-\sum_{m=0}^{n+L}{c_{mn}\over\pi(E_m)}Fp_m
\]
is annihilated by B. Injectivity makes it zero. Thus multiplication by X preserves the multi-indexed polynomial space, with the upper degree band, over the generic parameter field.

## 5. The lower degree band without deformed orthogonality

From (3), K_X is symmetric for the ordinary weight W_0, since F^T D Z F is symmetric. This is a rational lattice relation
\[
 W_0(t)k_j(t)=W_0(t+j)k_{-j}(t+j)
\]
for the coefficients k_j of K_X. It can be integrated using only the ordinary classical weight, not the deformed one.

For MP specialize to a>M, 0<phi<pi, and for cH to Re a_s>M, c_s=conjugate(a_s), avoiding the finitely many parameter poles relevant to a fixed n,m,Y. These sets contain a Zariski-dense real open parameter locus: for cH the real and imaginary parts are independent real coordinates under an invertible complex linear change, and for MP exp(i phi) ranges over an open arc. The ordinary weight in x=-it is the square of (2.12):
MP exp((2phi-pi)x) Gamma(a+ix)Gamma(a-ix), and cH product_s Gamma(a_s+ix)Gamma(c_s-ix). Its shift ratio is exactly W_0(t+1)/W_0(t)=A(t)/C(t+1), by Gamma(z+1)=z Gamma(z).

On these specializations all shifts |j|<=M lie in a pole-free horizontal strip for the ordinary weight. Products of this weight with polynomials decay exponentially along horizontal lines in the strip (by the standard fixed-strip Gamma asymptotic; for MP both tails decay since 0<phi<pi). Thus termwise substitution x -> x-ij and contour displacement back to the real line is valid, with the connecting segments at real part +/-R tending to zero. The rational transpose relation above gives
\[
 \langle p_m,K_Xp_n\rangle_0=\langle K_Xp_m,p_n\rangle_0,
\]
where the bilinear pairing is the ordinary classical integral on x real. Its ordinary polynomials are orthogonal with nonzero norms by (2.11)–(2.13), (A.7); we use no statement about Xi zeros in this strip.

If n>m+L, deg K_Xp_m<=m+L<n, so the right side vanishes. It follows that c_{mn}=0 for m<n-L. For each fixed n,m and Y this is a rational identity over K, because it holds on the Zariski-dense set of parameter specializations just described. Therefore the polynomial identity of section 4 has exactly the desired band.

## 6. Specialization to every parameter of the question

This last step is important: the generic calculation did not require a deformed orthogonal region, and it also does not restrict the final parameters to a generic root configuration.

Fix D,n and a degree of Y. The identity just proved is polynomial in x and rational in parameters and coefficients of Y. Its recurrence coefficients can be found by descending degrees: start at n+L, divide the leading coefficient of the current polynomial remainder by the leading coefficient of Q_{n+L}, subtract, and continue down to max(0,n-L). This is the unique generic expansion and hence gives the very same coefficients as above. The only necessary divisions in this descending procedure are by the indicated nonzero leading coefficients of Q_m. The source determinant polynomials are regular on their defining degree-preserving parameter domain: the terminating hypergeometric expressions are interpreted after cancellation, and the cH denominator B in (2.26) is a fixed-degree polynomial in x with nonzero constant leading coefficient, so exact polynomial division introduces no exceptional parameter denominator. The inverse central difference defining X is triangular with nonzero integer leading factors and needs no parameter division. Consequently this descending procedure specializes to **every** parameter where the source's polynomials are defined with the stated degrees. The zero remainder is an identity of coefficients and remains zero after specialization. In particular no nonvanishing assumption on the intermediate seed minors or virtual energy differences is needed at the final specialization. If Y is zero, X is constant and the recurrence is trivial.

This proves Conjecture 1 for both families as stated, for all nonnegative n and all finite index sets (including degree-preserving nonorthogonal ones). The only classical analytic input was ordinary MP/cH orthogonality and an elementary contour shift for its Gamma weight. The new finite-cut argument is algebraic and is independent of deformed orthogonality. The separate diagonal-coefficient and closure conjectures (2 and 3 of the same paper) are not claimed here.

## Review checklist

1. Check the source's parameter and degree scope (§2.2.1) and the exact normalizing products (2.18)–(2.27), especially the mixed-type factor A in (1).
2. Independently reconstruct the finite-cut lemma, including both orientations of a base gamma-factor edge, and check that all irreducible valuations are covered.
3. Check the leading-coefficient argument (8)–(9), injectivity also below ell, and the transpose relation for the anchored-window shifts.
4. Check the ordinary-weight contour argument and rational specialization to all defined degree-preserving parameters.
5. Check priority: the 2019/2020 paper explicitly labels this extension a conjecture; search on 2026-12-13 found the original and its mirrors but no later full proof. The author's W/AW precursor arXiv:1804.10352, Appendix B, uses an orthogonality step; it does not itself settle this MP/cH nonorthogonal extension. Independent literature review is required. No internally verified count until two nonauthor mathematical accepts plus source/priority clearance.
