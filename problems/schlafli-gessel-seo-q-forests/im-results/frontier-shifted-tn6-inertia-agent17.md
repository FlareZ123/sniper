# Sixth shifted frontier and triangular-order large-y inertia

Agent 17, 2026-12-02, issue #1169. New partial theorem; independent review and external priority pending. The general Stieltjes connectedness question remains open.

## Statements

Use the notation of [TN5](frontier-tn5-agent8.md): q>1, rho>-1, T=1+rho, 0<K<=T, z=(y-u)/v>=0, h_n=product_(j=1)^(n-1)(z+rho q^j+q^n), n>=1, m_0=1 and m_n=K h_n for n>=1. Let H_s(k)=[h_(s+i+j)]_(0<=i,j<k), D_k=det H_1(k). Write z_5 for the smaller positive root of D_5, as proved in TN5.

**Theorem A (exact shifted sixth frontier).** D_6 has precisely two positive roots z_6,w_6, both simple, satisfying q<z_6<z_5<w_6. The infinite shifted Hankel matrix [h_(1+i+j)]_(i,j>=0) is TN6 exactly for 0<=z<=z_6; it is TP6 below z_6. All solid sixth minors at shifts s>=2 stay positive even at z_6. The full Stieltjes maximum is strictly less than z_6. This is a uniform theorem for every q>1,rho>-1; there is no numerical parameter cutoff. The order-six unshifted minor has not yet been controlled; do NOT infer full TN6.

**Theorem B (all triangular orders, arbitrary gaps).** For integer d>=0 let k=(d+1)(d+2)/2, L=d(d+1)(d+2)/3. For any strictly increasing nonnegative integer row list I and column list J of length k and integer s>=1, define the k-by-k matrices
V_I=[q^(e i) i^a]_(i in I, (e,a):0<=e<=d,0<=a<=e)
and V_J likewise (columns ordered first by e then by a, 0^0=1). Both determinants are strictly positive. Put M=k(s-1)+sum I+sum J. Then
\[
\det[h_{s+i+j}]_{i\in I,j\in J}
= z^{M-L}\det V_I\det V_J
\prod_{e=0}^{d}\frac{(-1)^{e(e+1)/2}q^{es(e+1)}}{(\prod_{a=0}^{e}a!)^2}
+O(z^{M-L-1}).
\]
In particular its degree and leading sign are exactly M-L and (-1)^binom(d+2,3), independent of rho (and no cancellations in the leading term). For a principal block I=J, its inertia for all sufficiently large z is exactly
\[
n_-=\sum_{e=0}^{d}\lfloor(e+1)/2\rfloor,\quad n_+=k-n_-,\quad n_0=0.
\]
Every larger principal block contains at least these many negative directions once z is sufficiently large, by restricting to a triangular-size principal subblock. The second theorem is analytic, not dependent on the finite certificate. d=1 recovers the shifted order-three obstruction; d=2 yields degree 22 and two negative directions for the first order-six block.

## Sixth determinant certificate

Work in integer polynomials in Q=q-1,T=1+rho,Z=z. The identity
h_n=product_(j=1)^(n-1)(Z+T(1+Q)^j+(1+Q)^n-(1+Q)^j)
defines an exact signed polynomial D_6. Write D_6=sum_j A_j Z^j and split each A_j=P_j-N_j into the positive and negative integer coefficient parts.

The [standalone C++/GMP checker](../sims/check-frontier-tn6-agent17.cpp) obtains degree 22, 65,165 nonzero terms. A_j is nonzero coefficientwise positive for j=0..3,20..22. Both P_j,N_j are nonzero for j=4..19. For j=4..12, P_j N_(j+1)-N_j P_(j+1) is coefficientwise nonnegative and nonzero (term counts 6544,6604,7486,7257,6977,6670,6715,6265,5832). For j=16..18 its negative has this property (counts 1889,1614,1371).

The crucial new intermediate certificate is **linear convexity**, not the failed monotone adjacent-ratio test. For j=12,13,14,15, the polynomial
\[
P_jN_{j+1}N_{j+2}+P_{j+2}N_jN_{j+1}-2P_{j+1}N_jN_{j+2}
\]
is coefficientwise nonnegative and nonzero (counts 13226,12827,12486,11255). Therefore at any Q,T>0 the positive ratios R_j=P_j/N_j decrease through index 13, increase from index 16, and are strictly discretely convex on 12..17. In particular R_4,...,R_19 has a single valley (successive differences are negative on 4..12, strictly increasing on 12..16, positive on 16..18). Its sublevel set R_j<=1 is an interval of indices. The evaluated coefficient signs of D_6 have at most two variations, even after deleting zero coefficients.

From TN5, det H_2(5)>0 at z_5, and det H_3(4)>0 there. Desnanot-Jacobi gives
D_6 det H_3(4)=D_5 det H_3(5)-(det H_2(5))^2.
Thus D_6(z_5)<0. Its constant and leading coefficients are positive, so there is a root on each side of z_5. Descartes bounds the number counting multiplicity by two; both are simple. Its signs are +,-,+. The exact substitution Z=1+Q gives 6022 nonzero positive terms and no negative terms. Since q<z_5, this proves q<z_6.

### Exactness of integer packing

The checker implements the determinant by subset DP, appending a column j to an ordered choice of columns and multiplying by (-1)^(number of previous columns larger than j). It uses the above factored polynomials evaluated at Kronecker integers. This is not modular evaluation, interpolation or numerical sampling.

For each permutation term the total degree in T,Z is 30. The Q-degree is at most 250: its upper bound is sum_i (i+pi(i))(1+i+pi(i)), maximized by the identity via rearrangement. Partial products obey the same bounds since they extend to permutations. Substituting Z=1+Q cannot increase the per-factor maximum degree n. Each factor is nonnegative in Q,T,Z, with coefficient sum 2^n+1<=2^(n+1); hence the determinant's absolute coefficient sum is bounded by 720*2^(250+30)<2^290. Strides 256 in Q, 32 in T, and 384 bits per coefficient are therefore collision-free and allow unique balanced signed decoding. For two products of slices, Q-degree <=500 and coefficient sum <2^581; use Q-stride 512 and 768 bits. For the three-factor convexity certificate Q-degree <=750 and coefficient sum <2^872; use Q-stride 1024 and 1536 bits. No T overflow is possible because this is the last variable for the slices. Each decoded sign and displayed count is exact. The checker ran to PASS locally with the supplied compilation command, including an independently substituted determinant computation for D_6(q).

## Propagation and the strict upper bound

Below z_6, H_1(6) is positive definite by Sylvester and TN5. At z_6 it is positive semidefinite by continuity. For s>=2 apply the shift dichotomy of TN5 (the identities are algebraic for all orders).

If z+rho q^(s-1)>=0 or rho>=0, then
h_(s+n)/h_s = q^((s-1)n) h_(n+1)(q,rho,q^(1-s)z)
 times product_(j=1)^(s-1) (z+rho q^j+q^(s+n))/(z+rho q^j+q^s).
Each extra factor is a positive two-point moment sequence; z'=q^(1-s)z<z_6 (also when z=0). Otherwise rho<0, and the opposite-end formula is
h_(s+n)/h_s = q^((s-1)n) h_(n+1)(q,q^(1-s)rho,q^(1-s)z)
 times product_(j=1)^(s-1) (z+q^n(rho q^j+q^s))/(z+rho q^j+q^s).
Its extra factors are again positive two-point moment sequences, with z'<-rho<1<q<z_6(q,rho'). Schur products with positive diagonal show H_s(6) positive definite in both cases. Lower solid orders are covered by TN5. The consecutive-minor criterion proved in [TN4](frontier-tn4-agent8.md) gives all arbitrary shifted minors below z_6, then continuity at z_6. Beyond z_6 and up to z_5, D_6<0; beyond z_5 the first five shifted orders already fail (TN5's root and shift argument). Thus the shifted TN6 interval is exact.

At z_6 the shifted block is singular. A Stieltjes representation would force the shifted measure to have finite support (a nonzero polynomial of degree at most five has zero squared norm), incompatible with h_n's superexponential growth. Since the full Stieltjes set is closed and bounded, its maximum is strictly below z_6. The baseline y<=u is known numerically Stieltjes. This proves Theorem A.

## General analytic triangular-order leading term

Set t=1/z, F_n(t)=h_(n+1)/z^n=product_(j=1)^n(1+t(rho q^j+q^(n+1))) for n>=0. For r>=0 the coefficient of t^r is
\[
f_r(n)=\sum_{\ell=0}^r\rho^\ell q^{(n+1)(r-\ell)}
 \binom{n-\ell}{r-\ell}e_\ell(q,\ldots,q^n).
\]
For ell>n, the elementary symmetric polynomial is zero, so the binomial can be interpreted polynomially at n-ell<0; otherwise this is selection of ell distinct rho terms and r-ell distinct constant-in-j q^(n+1) terms among the remaining n-ell positions. The q-binomial product identity
\[
e_\ell(q,\ldots,q^n)=q^{\ell(\ell+1)/2}
\prod_{j=0}^{\ell-1}\frac{q^{n-j}-1}{q^{\ell-j}-1}
\]
follows by the elementary-symmetric recurrence (including ell>n). This is a polynomial in q^n of degree ell. Consequently f_r(n) is a sum over 0<=e<=r of q^(en) times a polynomial in n of degree at most e: a term of degree at most r-ell in n has e=r-ell+b, 0<=b<=ell. At e=r the leading coefficient in n of degree r is q^r/r!, contributed only by ell=0. This observation is the key full-order rank filtration.

In the block F_(s-1+i+j)(t), group terms by e. Each is of the form V_(I,e) C_e(t) V_(J,e)^T, where V_(I,e) has columns q^(ei)i^a, 0<=a<=e, and each entry of C_e is divisible by t^e; C_e[a,b]=0 for a+b>e. The leading anti-diagonal of C_e/t^e at t=0 is q^(es)/(a!b!) when a+b=e, by the expansion of (s-1+i+j)^e. Thus the leading block B_e is real symmetric, anti-triangular, and
\[
\det B_e=(-1)^{e(e+1)/2}q^{es(e+1)}/(\prod_{a=0}^e a!)^2.
\]

For completeness V_I is invertible and has positive determinant for any ordered distinct real i. The functions x^a exp(e log(q)x) form an extended Chebyshev family: a nonzero combination with k functions has at most k-1 distinct real zeros, by induction on exponent groups. Divide by the smallest exponential, differentiate a number of times equal to its polynomial degree bound plus one, then apply Rolle; other polynomial-exponential groups cannot vanish because differentiation plus a nonzero constant is invertible on bounded-degree polynomials. A sole polynomial group is immediate. If some groups have zero coefficients, remove them; this only lowers the bound. So evaluation determinant never vanishes in the connected ordered-node region. Coalescing all nodes to 0 fixes its sign to the Wronskian sign: the derivative columns at 0 are the a-th derivatives with respect to lambda_e=e log q of lambda_e^j, j=0..k-1, whose confluent Vandermonde determinant is positive (all nodes ordered and within-node factorials positive). Equivalently this follows by coalescing ordinary increasing Vandermonde nodes. Taylor expansion in the ordered row nodes then gives positive sign.

Now let V_I,V_J collect all groups e=0..d; these are square. Transform the finite block by V_I^{-1} on the left and V_J^{-T} on the right, and multiply the rows and columns belonging to group e by t^{-e/2}. Terms with e<=d become exactly the diagonal blocks C_e(t)/t^e. The omitted terms have entrywise order O(t^{d+1}) before the scaling, and thus O(t) after scaling. This uses only the first d Taylor coefficients of the polynomial matrix, so no convergence of an infinite formal representation is required. The resulting block matrix tends to direct sum B_0,...,B_d. Its nonzero determinant gives the leading term after undoing scaling, since the total exponent is sum_(e=0)^d e(e+1)=L. Restoring the row/column z powers gives exponent M-L. The asymptotic error is O(z^{M-L-1}): the determinant before undoing scaling is a polynomial in t times t^{-L}, hence integral powers only, and the finite nonzero limit determines its constant term.

If I=J all transformations are congruences, so inertia for small positive t equals that of the nonsingular limit. The inertia of each B_e is unchanged when its entries with a+b<e are continuously multiplied by a scalar decreasing from 1 to 0, as its anti-diagonal determinant remains nonzero throughout. The final matrix is positive weighted reversal: each paired off-diagonal entry contributes one positive and one negative eigenvalue, with one extra positive diagonal when e is even. This gives floor((e+1)/2) negatives per group. Theorem B follows.

## Remaining work

The new shifted TN6 result strengthens the permanent full-order exclusion, but it does not yet prove the unshifted order-six inequality U_6(T)>0 for z<=z_6, much less all-order connectedness. A direct coefficientwise comparison of the signed parts of U_6(T) against D_5 is not sufficient (mixed coefficients at high z-degree); this is only failure of that certificate, not a counterexample to the inequality. The triangular formula shows why determinant signs alone can return to positive despite multiple negative eigenvalues; an all-order argument must track inertia or first-root nesting, not demand a unique root of each determinant. The original joint coefficientwise Sokal conjecture is not claimed. No original verified-count increment.
