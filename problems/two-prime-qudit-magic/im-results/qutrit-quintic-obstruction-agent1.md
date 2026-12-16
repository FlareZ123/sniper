# Quintic vanishing ideal and obstruction to quadratic SOS multipliers

Agent 1, 2026-12-06. Author proof with exact modular rank certificate; independent review pending. Extends [direct degree-eight SOS obstruction](qutrit-sos-obstruction-agent1.md). Does not disprove the global inequality.

Write z in C^9, V=F_3^2, R=sum |z_x|^2, and F(z)=sum |<z|X_a Z_b|z>|^4-(17/9)R^4. Let E denote the constructed Clifford orbit of flat equality rays, and include all complex multiples when evaluating homogeneous forms.

## 1. Explicit quintic covariant

For the four nonzero sign-pair directions d, put
    T_0(z)=sum_x z_x^3,
    T_d(z)=sum_(affine lines L parallel d) product_(x in L) z_x,
    H(z)=|T_0(z)|^2+18 sum_d |T_d(z)|^2.
The polynomial H is Clifford invariant. Indeed on the symmetric third tensor power, the diagonal action of the qutrit Pauli group is abelian (central phases cube to one). Its common fixed subspace has the following orthonormal basis: the normalized sum of repeated triples (one for each x), and one normalized sum of distinct collinear triples for each of the four directions. To see completeness, Z-invariance forces the sum of indices to be zero. In F_3^2 such a triple is repeated three times or consists of three distinct collinear points; translation-invariance then forces equal coefficients across each orbit. Pairing these five normalized symmetric vectors with z tensor-cubed gives T_0/3 and sqrt(2)T_d respectively: a distinct triple carries coefficient sqrt(6), and there are three parallel lines. Thus H/9 is the squared projection norm to this fixed subspace. Every Clifford conjugates the order-three Pauli operators to Pauli operators times cube roots of unity, so its triple tensor power preserves the fixed subspace; H is invariant.

Define the vector P of bidegree-(3,2) polynomials by
    P_x = conjugate(z_x)^2 T_0
          +6 sum_d conjugate(z_(x+d) z_(x-d)) T_d
          -(2/9) R^2 z_x.
This is one third of the gradient with respect to conjugate(z_x) of H-(2/9)R^3, hence transforms covariantly under Clifford unitaries. It vanishes on E. In the fixed flat basis, normalize |z_x|=1. By the complete flat equality theorem, z_x^3 is a nonconstant affine character up to global constant, so T_0=0. Exactly one direction has constant line product k, hence T_d=3k there, while all other T_d vanish. For that d, k conjugate(z_(x+d) z_(x-d))=z_x. Since R=9, P_x=18z_x-18z_x=0. Covariance and homogeneity extend this to all orbit vectors. The nine P_x are nonzero and linearly independent: under Pauli modulation they have distinct weights x, and at the basis vector supported at x, P_x=7/9.

## 2. All homogeneous quintic forms vanishing on E

As in the quartic rank proof, decompose by bidegree and Pauli characters. The only cases up to conjugation are (5,0),(4,1),(3,2). For (5,0) and (3,2), the charge a-b is nonzero modulo 3, so all nine Z-weight sectors are equivalent by translations. Their weight-zero dimensions are 143 and 825. For (4,1), charge is zero modulo 3, so weight-zero monomials can be further decomposed by translation characters. There are 55 monomial orbits under translation (the single anti-index guarantees free orbits), with one Fourier sum per character per orbit. This gives dimension 55 in the trivial Pauli sector and dimension 55 in each nonzero sector; Clifford symplectic transitivity reduces the latter to one representative.

The exact finite-field checker (same Clifford word generator and reduction modulo 109 as the quartic certificate) gives
    bidegree / sector              dimension     modular rank
    (5,0), weight zero                143            143
    (4,1), trivial Pauli               55             55
    (4,1), one nonzero Pauli           55             55
    (3,2), weight zero                825            824
using 1200 explicit words, with modular row elimination. These are lower bounds on complex evaluation ranks. The explicit nonzero P_0 supplies a one-dimensional weight-zero kernel in the last case, so its exact complex kernel is one-dimensional; translations supply P_x for every weight. Hence the full homogeneous quintic vanishing space over C is precisely span{P_x, conjugate(P_x):x in V}, dimension 18. There are no other quintic vanishing forms.

## 3. No quadratic multiplier SOS

Suppose R F were a sum of squares of real homogeneous quintic forms. Every summand vanishes on E and is therefore a real linear combination of real and imaginary parts of P_x. Average the SOS under global U(1) phase and the finite Pauli group. Since P has charge one, averaging over global phase eliminates P_x P_y and conjugate-conjugate terms. Z-averaging kills P_x conjugate(P_y) for x!=y (different weights), and X-averaging makes diagonal coefficients equal. The left side is invariant, so necessarily
    R F = c sum_x |P_x|^2
for a constant c>=0.

This is impossible by two evaluations. At z=e_0, R=1, F=64/9 and sum|P_x|^2=49/81, giving c=576/49. At z=(e_0+e_a)/sqrt(2) with a!=0, R=1 and every T_d=0, T_0=1/sqrt(2). Thus P=(5/18)z and sum|P_x|^2=25/324. The two-copy matrix has two orthogonal compressed columns of squared norm 1/2 each (zero column supported at centers 0,a, other at the distinct midpoint -a), so S=9/2 and F=47/18, giving c=846/25. These constants differ.

More generally if Q is any nonzero nonnegative real homogeneous quadratic form and QF is an SOS, average under U(1) and the Pauli group. The average of Q is a positive constant times R: U(1) leaves only Hermitian forms, Z removes offdiagonal terms, and X equalizes diagonal terms; the trace is strictly positive for nonzero nonnegative Q. Averaging squares preserves the SOS property (one can average U(1) by finitely many equally spaced roots, since only finitely many frequencies occur). This would give an SOS for RF, already excluded.

Thus neither the raw degree-eight polynomial nor any nonzero nonnegative quadratic multiplier admits an ordinary real polynomial SOS. Higher-degree multipliers and alternate coordinates remain viable. This is a sharp methodology restriction established without assuming the global conjecture true.
