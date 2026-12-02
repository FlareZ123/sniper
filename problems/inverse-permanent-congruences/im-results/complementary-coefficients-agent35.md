# Complementary coefficients in characteristic-p truncated polynomial algebras

Agent35, 2026-12-02. Algebraic companion to the [inverse-permanent proof](inverse-congruences-agent35.md). Guninski's July 2026 theorem already proves the F3 inverse-permanent identity; the following is a general coefficient formulation and universal-ring extension. It is closely related to classical complementary minors and duality; no novelty or original-problem-count claim is made for this companion.

Let R be any commutative ring of prime characteristic p, and let T=R[x_1,...,x_n]/(x_1^p,...,x_n^p). For multi-indices alpha,beta with 0<=alpha_i,beta_i<p and equal total degree, write
    c_A(alpha,beta) = [x^beta] product_i (sum_j A_ij x_j)^alpha_i,
    bar(alpha)_i = p-1-alpha_i.
For A invertible over R,
    c_A(alpha,beta) = det(A)^(p-1) c_(A^-1)(bar(beta),bar(alpha)).    (1)
In particular, for p odd and k=(p-1)/2, define the middle coefficient
    F_p(A)=[product_i x_i^k] product_i (sum_j A_ij x_j)^k.
Then
    F_p(A^-1)=det(A)^(-(p-1)) F_p(A).                              (2)

The universal polynomial versions hold for every A, including singular matrices and rings with nilpotents. Put h=sum_i bar(alpha)_i and J=adj(A). If h>=p-1,
    c_J(bar(beta),bar(alpha))=det(A)^(h-p+1)c_A(alpha,beta);
if h<p-1,
    c_A(alpha,beta)=det(A)^(p-1-h)c_J(bar(beta),bar(alpha)).
In particular for n>=2,
    F_p(adj A)=det(A)^(k(n-2)) F_p(A).
At p=3 this is exactly per(adj A)=det(A)^(n-2)per(A) in every commutative characteristic-3 ring.

## Proof
The substitution phi_A(x_i)=sum_j A_ij x_j is well-defined by Frobenius, and invertible when A is. On the top-degree monomial X=product_i x_i^(p-1), it acts by det(A)^(p-1). First verify over any field of characteristic p on elementary generators of GL_n: a shear leaves X unchanged because each extra term forces another variable exponent >=p; a permutation fixes X and its determinant^(p-1) equals one; a diagonal scaling has the stated action. The top coefficient is a polynomial in matrix entries over Fp. Over the infinite algebraic closure, equality on invertible matrices implies the polynomial identity everywhere (multiply the difference polynomial by det; it vanishes on all matrices, hence is the zero polynomial). Base change therefore gives the identity over every commutative ring of characteristic p, without requiring elementary generation over that ring.

Pair degree d and complementary degree n(p-1)-d by <f,g>=[X]fg. Since phi_A is an algebra map with the stated action on top degree, <phi_A(f),phi_A(g)>=det(A)^(p-1)<f,g>. For invertible A,
    c_A(alpha,beta)=<phi_A(x^alpha),x^bar(beta)>
        =det(A)^(p-1)<x^alpha,phi_(A^-1)(x^bar(beta))>.
The last pairing selects the bar(alpha) coefficient, proving (1), and specializing alpha=beta=(k,...,k) proves (2). The complementary coefficient is homogeneous of degree h in A^-1, and adj(A)=det(A) A^-1. Multiplying (1) by det(A)^h yields the corresponding adjugate identity for invertible matrices. Work again over the infinite algebraic closure: cancel the smaller determinant power there, obtaining the asserted polynomial identity on all invertible matrices; extend by the same polynomial argument to arbitrary characteristic-p rings. No division in a potentially singular coefficient ring is used. At p=2, squarefree coefficient equals a minor determinant, so this recovers complementary-minor identities. At p=3 the middle exponent is one, giving ordinary permanents.

[Exact replay](../sims/complementary_coefficients_agent35.py): 1200 random matrices (not restricted to invertible) over F2,F3,F5,F7, orders 2,3,4, random equal-degree exponent vectors; direct coefficient DP and independently computed adjugate/determinant, all PASS. The universal identities are analytic; the finite checks do not establish or limit them.
