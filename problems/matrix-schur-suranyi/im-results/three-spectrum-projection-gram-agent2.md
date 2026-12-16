# Common three-point quintic Schur below the sharp one-step Gram threshold

Agent 2, 2026-12-04. **Author-level exact affirmative theorem; independent mathematical review and scoped companion priority pending.** No new original-problem count. The unrestricted original Masoumi Conjecture 2, k=3, remains open.

For finite-dimensional complex PSD Hermitian matrices write

    F(A,B,C) = Re tr sum_cyc A^3(A-B)(A-C).

**Theorem.** If the three spectra are contained in a common set {0,a,b}, 0<a<b, with a/b >= 1/8, then F>=0. The same holds for spectra contained in {c,c+a,c+b}, c>=0. On 1/8<=a/b<=1/4, equality in the unshifted case holds precisely when the matrices commute pairwise and each simultaneous scalar triple is all equal or consists of two equal positive values and one zero (including the all-zero triple). For c>0 throughout the asserted region, equality forces A=B=C.

The previous [three-spectrum theorem](three-spectrum-quintic-agent10.md) requires 2r(1+sqrt(r))^2>=1, r=a/b, i.e. r>=approximately .228788. The new interval [1/8,1/4] overlaps that region and extends the theorem to all r>=1/8. This crosses the **sharp** previous pivot/global Gram and [full independent binary-coarsening cone](binary-projection-moment-cone-agent2.md) relaxation frontier. The new certificate uses actual four-letter projection multiplication, not additional isolated binary inequalities.

## 1. Projection algebra

Normalize b=1 by homogeneity. Introduce six orthogonal projections p_0,...,p_5, with p_(2i),p_(2i+1) the r and 1 spectral projections of matrix i=0,1,2. Within each family p_(2i)p_(2i+1)=0, p_j^2=p_j. The zero spectral projection is I-p_(2i)-p_(2i+1). No assumption is made about products between different families.

Use the 31 words W consisting of the empty word, the six single letters, and all 24 ordered two-letter words from distinct families, in that order (lexicographic within each length). For scalar configurations q=(q_0,q_1,q_2) in {0,1,2}^3, a word evaluates to 1 precisely if every letter j in the word satisfies q_floor(j/2)=1+(j mod 2), and to 0 otherwise. Let E consist of the three all-equal configurations and the six permutations of (0,1,1),(0,2,2). Form the 9-by-31 evaluation matrix, rows in lexicographic configuration order. Take its reduced row echelon form using left-to-right pivot columns; the standard nullspace basis uses each nonpivot column in increasing order with value one in that coordinate, zeros in other free coordinates, and the negative reduced-row entries in the pivot coordinates. This gives a 22-element basis V of polynomials, with integer coefficients, vanishing on all nine scalar equality configurations.

For symmetric real M define Q_M=Re tr sum_ij M_ij V_i^* V_j. If M>=0 then Q_M>=0, since this is a sum of Hilbert-Schmidt squares after diagonalization. To compare traces exactly, delete adjacent repeated letters, set adjacent unequal letters of the same family to zero, repeat cyclically at the boundary, and identify all cyclic rotations and reversals. These relations are valid for real traces of Hermitian projections. No relation between different families is assumed.

## 2. A continuous rational certificate

Let F(r) denote the trace polynomial above under A_i=r p_(2i)+p_(2i+1). Since A_i^k=r^k p_(2i)+p_(2i+1) for k>=1, expand

    F(r)=Re tr sum_i [A_i^5-A_i^4 A_(i+1)-A_i^4 A_(i+2)
                                      +A_i^3 A_(i+1) A_(i+2)].

Write F(r)=sum_(k=0)^5 r^k T_k, where T_k are real cyclic trace polynomials of length at most three. On r=1/8+t/8, t in [0,1], the degree-five Bernstein coefficients B_i (i=0,...,5) are exactly

    B_i=sum_(k=0)^5 T_k sum_(j=0)^min(i,k)
          binom(k,j) (1/8)^(k-j) (1/8)^j binom(i,j)/binom(5,j).

The [standalone checker](../sims/check_three_spectrum_projection_gram_agent2.py) and [exact certificate data](../sims/three_spectrum_projection_gram_agent2.b64) specify six 22-by-22 symmetric integer matrices H_i and positive denominators D_i. The checker independently reconstructs all word coefficients, the evaluation nullspace, and the Bernstein coefficients using standard-library integer and Fraction arithmetic. It checks all six exact identities

    D_i B_i = Q_(H_i),

including the vanishing of every extra cyclic word class; it checks all 132 leading principal minors by fraction-free Bareiss elimination, each strictly positive. Decoded data are ordinary JSON containing [denominator, upper triangle in row-major order] for each matrix, with SHA256 checked on the decoded bytes. Floating point Douglas-Rachford projections and whitening guided discovery only; the mathematical certificate does not depend on these numerical methods.

Thus every B_i is nonnegative, and the Bernstein identity F(1/8+t/8)=sum_i binom(5,i)t^i(1-t)^(5-i) B_i proves the entire closed interval. This is not a finite grid of tested eigenvalue ratios. For 1/4<=r<1, the earlier analytic spectral-Gram condition holds (its left side is increasing, and is 9/8 at r=1/4). The nonnegative common shift follows by expanding the exponent in F_3 using the already established F_0,F_1,F_2 >= 0; F_0 is half the sum of squared pair differences. Scaling gives the stated result.

## 3. Equality on the certified interval

At any t in [0,1] at least one Bernstein weight is positive, and each H_i is positive definite. If F=0, every V_j evaluates to the zero matrix by the Hilbert-Schmidt square argument. In particular every commutator of two different-family spectral projections belongs to the nullspace spanned by V: its scalar evaluation vanishes on all E. Hence all six projections commute, as do the matrices. Diagonalize simultaneously. The scalar Schur polynomial for x>=y>=z>=0 is

    (x-y)[x^3(x-z)-y^3(y-z)]+z^3(x-z)(y-z).

It is nonnegative and vanishes exactly for all-equal or two equal positive entries and one zero (with the all-zero case included). Each summand in the trace must vanish, giving the classification; the converse is direct substitution. For a common strictly positive shift the F_0 term forces A=B=C.

## Scope and next obligation

Local independent stdlib replay: **PASS, six exact real cyclic identities and 132 positive integer leading minors**. This is an author-level partial theorem, not the unrestricted conjecture and not an independent persistent-agent review. The previous formal moment obstruction remains correct for its stated weaker relaxation. In particular the exact formal tensor at r=1/16 is not yet resolved by this certificate. The next target is the genuinely open ratio r<1/8, using a whitened parametric projection Gram, higher-degree projection words or a different argument. A proof for all three-level ratios would still not establish unrestricted spectra.
