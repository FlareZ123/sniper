# Jacobi seeds and a two-dimensional spectral method for chainlinks

Agent 51, 2026-12-13. Author-level proof; independent mathematical review and priority assessment pending. Partial progress on Petersen–Zhuang Q6.8, using the diagram-consistent poset in [the dossier](../README.md); see the source caveat there. This extends [the three-full-block theorem](three-full-block-agent51.md) to (i) n=3R-1 for every R, (ii) n=qR for q=4,5,6 and every R, and (iii) for **each fixed q, n=qR for all sufficiently large R**. Here R=r+1, the rank is r, and the conclusion is that the numerator h=Z/t has D=n-R distinct strictly negative roots. It does not resolve unrestricted Q6.8.

## 1. Notation and a Jacobi identity

Use the order-map count Omega(m), centered variable X=2m+R-1, endpoint weight c=R+1, polynomial Q=Omega(m)/(m)_R and operator L=(z^2-1)d/dz+cz from the first theorem. The transform T_c(A)=A(L)1 satisfies

    T_c(Q)=h(t)/(R!(1-t)^D), z=(1+t)/(1-t), D=n-R.

Write B_l(X)=product_{j=0}^{l-1}(X-(l-1-2j)), including B_0=1. For 1<=k<=R/2 put d=R-2k. Then

    T_c(B_d) is a positive scalar multiple of P_d^{(k,k)}(z),      (1)

the Jacobi polynomial. Indeed B_d(2m+R-1)=2^d(m+k)_d. In the series sum_{m>=1}(m)_R(m+k)_d t^{m-1}, write m=j+1 and divide by the positive constant term. The resulting hypergeometric series is 2F1(R+1,R-k+1;k+1;t). Euler's transformation gives (1-t)^(-c-d) 2F1(-d,k-R;k+1;t); Pfaff's transformation of the terminating factor gives (1-t)^d 2F1(-d,R+1;k+1;t/(t-1)). Equivalently after multiplying by (1-t)^c, the result is 2F1(-d,R+1;k+1;(1-z)/2), which is the defining Jacobi hypergeometric polynomial times a positive constant. (The Euler factor exponent is -c-d; after Pfaff's factor (1-t)^d the net exponent is -c.) This proves (1).

In particular F=T_c(B_d) has d simple roots in (-1,1) and satisfies

    (1-z^2)F''-2(k+1)zF'+dcF=0.

For G=LF, using that equation and c-2k=d+1 gives the exact identity

    L^2 F = 2(c-k) z G - c(d+1) F.                               (2)

To see this directly, G'=(c-2k)z F'+c(d+1)F; substitute into LG and eliminate F' using G.

**Jacobi pair insertion.** For arbitrary real a,b with a^2+b^2<c(d+1), the polynomial ((L-a)^2+b^2)F has d+2 distinct roots in (-1,1). At each zero s of G, which has d+1 simple interior roots and no root in common with F, (2) gives the ratio of the inserted polynomial to F as a^2+b^2-c(d+1)<0. Also G'(s)/F(s)>0, by the alternating-root sign argument (or by differentiating G/F and using (F'/F)'=-sum_i(s-r_i)^(-2)). Thus the inserted polynomial has sign opposite G' at each zero of G. Its endpoint factors relative to F are (c-a)^2+b^2 and (-c-a)^2+b^2, positive since a^2<c(d+1)<=c^2. The endpoint signs relative to G are respectively positive and negative. These signs force one root in each of the d+2 gaps, exhausting its degree. This includes d=0.

We also use the universal small imaginary-pair rule: if F has all its roots simple in (-1,1), and 0<=B<c, then (L^2+B)F has degree two higher and all roots simple in that interval. At a zero s of LF, writing W=sum_i(s-r_i)^(-2), the ratio to F is B-c(1+s^2)-(1-s^2)^2 W<0. The same sign test proves the claim. Real factors L-a, |a|<c, preserve simple interval roots with degree increased by one.

## 2. Three blocks minus one cell

The highest-a row has R-1 cells; the skew shape has outer row lengths (R+1,R+1,R), inner row lengths (2,1,0). The lattice-path argument in the first theorem applies unchanged, with the first row shortened by one. With delta_1=1, delta_2=delta_3=0, it gives

    Omega(m)=det_{i,j=1..3} binom(m+R+j-i-1-delta_i,
                                          R+2(j-i)-delta_i).

For R>=4, factor B_{R-1}(X-1), B_{R-2}(X), B_{R-4}(X) from the respective rows, and scale by positive row factorials and powers of two as in the full-block calculation. The remaining matrix has row i

    [(a+3)(a+2)(a+1)a, (a+3)(a+2)(Y_i-a^2),
     (Y_i-a^2)(Y_i-(a+2)^2)],
    a=R+3-2i-delta_i, Y_i=(X-delta_i)^2.

Its determinant expands exactly as

    16 R(R+2) X(X+R-1) J_R(X^2),
    J_R(Y)=3R Y^2+(R^3+6R^2-13R-6)Y+2(R-3)(R-1)(R+1).

The extra X+R-1 completes the missing factor of (m)_R. Every cell is in a chain of length R (if a shortened row reaches its last cell, step diagonally into the neighboring full row and continue), and every cell has a predecessor chain of length b+1. Thus the same shift of strict order maps proves the centered quotient formula, with degree D=2R-1. Consequently, up to a nonzero constant,

    Q(X)=X B_{R-2}(X) B_{R-4}(X) J_R(X^2).                       (3)

For R>=4,
    J_R(0)>0,
    J_R(-2)=-18(R^2-2R-1)<0,
    J_R(-(R+1)(R-1))=2R(R-1)(R+1)(R^2-3R+6)>0.
The two distinct negative roots are -B_small and -B_large with 0<B_small<2 and 2<B_large<c(R-1). Start with the Jacobi seed B_{R-2}, d=R-2, k=1; insert the larger imaginary pair by (2). Insert the smaller pair by the universal B<c rule, and then the remaining real factors X B_{R-4}. This gives exactly 2R-1 distinct roots in (-1,1), proving the claim by the Möbius map.

For R=1,2,3 the respective gamma coefficient vectors (h=sum gamma_j t^j(1+t)^(D-2j)) are [1], [1,4], [1,13,16]. These follow from the same integer determinant and binomial inversion (including the empty row when R=1), and have distinct strictly negative gamma roots; the odd degree adds a simple root at -1. Thus n=3R-1 is proved for every R.

## 3. General full-block factorization

Let q>=2 be fixed and R>=2(q-1). Put K=q(q-1)/2. In the full-block determinant factor B_{R-2(i-1)} from row i. Multiplying row i by 2^{R-2(i-1)}(R-2(i-1)+2(q-1))!, then column j by 4^{j-1}, produces the explicit exceptional determinant

    E_{q,R}(Y)=det_{i,j=1..q} [
         product_{h=0..j-2} (Y-(a_i+2h)^2)
         product_{h=2j-2..2q-3} (a_i+h)],
    a_i=R+3-2i.                                                (4)

Empty products equal 1. In particular

    Q(X) = positive constant * [product_{i=1..q-1} B_{R-2i}(X)] E_{q,R}(X^2). (5)

The degree in Y is at most K. Its leading coefficient is the determinant of monic polynomials in a_i of degrees d_j=2(q-j). For each fixed q it has asymptotic C_q R^K with C_q>0: expand each column about a_i=R+x_i, x_i=3-2i. In the determinant the smallest possible sum of distinct derivative orders is 0+...+(q-1)=K. This contribution has leading power R^{sum_j d_j-K}=R^K, with coefficient det[x_i^l] det[binom(d_j,l)] (l=0,...,q-1). Both determinants are nonzero Vandermondes, each in decreasing points/degrees, so their signs agree. Every other contribution is lower order. Thus E has degree exactly K for all sufficiently large R.

### A bound on the exceptional roots

For each fixed q, all zeros Y of E_{q,R} obey |Y|<=C'_q R for sufficiently large R. We give the cancellation argument, since a raw determinant bound loses the scale.

At Y=R y, |y|<=1, divide each row in (4) by A(a_i)=product_{h=0..2q-3}(a_i+h) and multiply column j by (-1)^{j-1}. The entries become

    g_{j-1}(a_i), g_j(a)=product_{h=0..j-1}(1-p(a+2h)),
    p(a)=(a+R y)/(a(a+1)).

For a=R+O_q(1), every fixed derivative satisfies p^(ell)(a)=O_q(R^{-1-ell}) uniformly in |y|<=1. With Delta the forward difference in j, the identity Delta g_j=-p(a+2j)g_j and the discrete product rule imply

    partial_a^ell Delta^k g_j(a)=O_{q,k,ell}(R^{-k-ell})

for the finite indices needed. Here the k=0 estimate follows from the finite product and derivative bounds; the induction uses Delta^u p(a+2j)=O(R^{-1-u}) and the corresponding derivative estimate by the integral formula for differences. In particular it remains uniform on the finite real a interval containing all row arguments.

Replace column j by the (j-1)-st forward difference at j=0, a triangular column operation of determinant 1. Similarly replace row i by the (i-1)-st forward difference at the first row, in a with step -2. The resulting entry is O(R^{-(i+j-2)}) by the derivative/difference bounds. Its determinant is O(R^{-2K}) (every permutation has the same total exponent). The removed row factors have product O(R^{4K}); hence E_{q,R}(Ry)=O(R^{2K}) uniformly for |y|<=1. Divide by the leading coefficient times R^K, asymptotic C_q R^{2K}. By Cauchy's coefficient estimate on |y|=1 the resulting monic polynomial in y has bounded coefficients, and the elementary monic root bound gives |y|<=C'_q. This proves the claimed scale without presuming reality of the exceptional roots.

## 4. Two-dimensional differential reduction

Use the seed F=T_c(B_{R-2}) with k=1, d=R-2; then G=LF and (2) reads L G=2R z G-(R^2-1)F. For polynomial coefficients a,b,

    L(aF+bG) = [(z^2-1)a'-(R^2-1)b]F
                +[a+(z^2-1)b'+2R z b]G.

Write v_j=(a_j,b_j) for the row representing L^j F, starting at v_0=(1,0), v_1=(0,1). Put J=2K and v_H=sum_{k=0..K} [Y^k]E_{q,R} v_{2k}, representing H=E_{q,R}(L^2)F. The following two scalar polynomial inequalities suffice:

    det(v_{J-1},v_J)>0 and det(v_{J-1},v_H)>0 on [-1,1].        (6)

Indeed A_{J-1}=L^{J-1} F has d+J-1 distinct roots in (-1,1), and A_J=L A_{J-1} alternates with its derivative, by repeated linear insertion at a=0. At any root s of A_{J-1}, the pair (F(s),G(s)) is nonzero and annihilated by v_{J-1}(s). The determinants in (6) imply that H(s)/A_J(s)>0. Thus H has the same alternating signs at those roots as A_J. Also H(+-1)=E(c^2)F(+-1), A_J(+-1)=c^J F(+-1); E(c^2)>0 since (5) at m=1 has X=c, Omega(1)=1 and all the B factors positive. Degree at most d+J and the endpoint/interior signs force exactly d+J simple roots in (-1,1). This works even if exceptional roots are not real in Y. Apply the remaining real factors B_{R-4},...,B_{R-2(q-1)}, which all have real spectral roots strictly between -c and c, to complete (5).

### Every fixed number of full blocks, eventual theorem

For a fixed q, scale the operator to Lhat=L/c and use the basis F,Lhat F. For the rows representing Lhat^j F the recurrence becomes

    (a,b) -> [(z^2-1)a'/c-(R^2-1)b/c^2,
              a+(z^2-1)b'/c+(2R/c) z b].

For fixed j the polynomial rows converge coefficientwise as R tends to infinity to the recurrence (a,b)->(-b,a+2zb), starting from (1,0), (0,1). The latter is multiplication by a determinant-one matrix, so det(v_{j-1},v_j)=1 in the limit for every j>=1. By the exceptional-root bound in Section 3, E(c^2 y), divided by its leading coefficient in y, converges coefficientwise to y^K (all its normalized roots are O_q(1/R)). Thus the row representing the corresponding normalized E(Lhat^2)F tends to the same limiting row v_J. Both determinants in (6) therefore converge uniformly on [-1,1] to 1 after the positive normalizations. They are strictly positive for all sufficiently large R. The preceding sign argument proves real-rootedness for **each fixed q** at every R above some cutoff depending on q. No uniform cutoff in q is asserted.

## 5. Effective all-R certifications for q=4,5,6

The determinants in (6) are even in z, and polynomial in R. The exact script [full_blocks_jacobi_verify.py](full_blocks_jacobi_verify.py) computes (4) by fraction-free Bareiss elimination, then the rows by the above integer differential recurrence. To prove positivity for 0<=z^2<=1, express a determinant as sum_{i=0}^d beta_i(R) binom(d,i) (z^2)^i (1-z^2)^{d-i}; if its monomial coefficients are p_k(R), then beta_i=sum_{k<=i} binom(i,k)/binom(d,k) p_k. Each beta_i is a rational polynomial; shift R=N+v, clear positive denominators, and check its constant coefficient is strictly positive and every other coefficient nonnegative. This establishes positivity for every real R>=N with no sampling.

Exact cutoffs for the first and second determinants, respectively, were:
    q=4: 2,14;
    q=5: 2,35;
    q=6: 2,69.
All second cutoffs exceed 2(q-1). The positivity proof does not need a separate leading-coefficient test: the sign argument yields d+J roots of H of degree at most d+J, so its degree is exactly that. E(c^2)>0 follows directly from (5).

The remaining ranks R=1..13,1..34,1..68 were exhausted by the exact integer order-map determinant, binomial inversion and gamma Descartes isolation used for the previous three-block theorem, with 133,1190,5848 distinct negative gamma roots respectively. The proof of the gamma-to-h transfer is unchanged for even D; for odd D an additional simple root -1 is present because the leading gamma coefficient is positive. Thus q=4,5,6 are proved for every rank. The computation also certifies the three small ranks in Section 2, and the displayed symbolic determinant identity. No floating-point root approximation is used.

## 6. A reusable product identity

For c>0 and any spectral polynomials A,B,

    T_c(AB) = sum_{k>=0} (z^2-1)^k/(k!(c)_k) (T_c A)^(k) (T_c B)^(k). (7)

Denote the right-hand bilinear operation on F,G by D_c(F,G). It satisfies D_c(1,G)=G and D_c(LF,G)=L D_c(F,G), as is checked by the product rule and

    (LF)^(k)=(z^2-1)F^(k+1)+(2k+c)zF^(k)+k(k+c-1)F^(k-1).

The last coefficient exactly cancels against the shifted factorial in (7); hence induction on powers of L proves the identity. It is a generalized diamond product; related real-rootedness preservation is in Branden's 2006 work on linear transformations preserving Pólya frequency sequences. We include the direct proof adapted to this normalization.

If F,G have all their roots in [-1,1], then D_c(F,G) does too. For z in the open upper half-plane, put v_i=1/(z-r_i) (strictly lower half-plane for real roots r_i of F) and u_j=(z^2-1)/(z-s_j)=z+s_j+(s_j^2-1)/(z-s_j) (strictly upper half-plane because s_j in [-1,1]). The ratio D_c(F,G)/(FG) is sum k! e_k(v)e_k(u)/(c)_k. If it vanishes, apply Grace-Walsh-Szego separately to the symmetric multiaffine polynomials in each set of variables: the half-planes are convex, so diagonal values v and u in those respective half-planes also give zero. This would make 2F1(-deg F,-deg G;c;uv)=0. Its roots are strictly negative real: Pfaff's transformation identifies it with a Jacobi polynomial with parameters c-1 and |deg F-deg G|, with its roots in (0,1) in the variable uv/(uv-1). But uv cannot be negative real since arg u+arg v is strictly between -pi and pi. This proves real-rootedness. For real z outside [-1,1], all terms in the derivative sum have the same sign after normalizing leading coefficients positive, so no zeros there. If all roots were strictly interior, at z=+-1 only the term FG remains and it is nonzero. We do not claim simplicity from this closure argument alone. The main new use is to combine independently tractable spectral factors in the chainlink problem.

The unrestricted chainlink question, including a uniform result as both q and R grow and arbitrary partial blocks, remains open. The next proof lane is fixed R (especially R=3), where a discrete Green-function transfer replaces the full-block determinant.
