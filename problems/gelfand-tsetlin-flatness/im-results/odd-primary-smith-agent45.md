# Exact odd-primary Smith factors of the monogenic JM order

Agent 45, 2026-12-10. Strengthens the [individual minimal polynomial theorem](odd-prime-star-polynomial-agent45.md) to the entire odd-primary saturation lattice and polynomial relations over arbitrary odd prime-power rings. Author-level analytic result; independent review and literature priority pending. No new original-problem count.

## Theorem

Let n>=6, J=J_n in Z[S_n], and O=Z[J]. Write V=Q[J] and Sat_p=V intersect Z_(p)[S_n] for an odd prime p. For any integer a put F_L(x)=product_{j=1}^L (x-a-j), and q_L=1 for L<n, q_L=L!/n! for n<=L<=2n-2. Then the following is a Z_(p)-basis of Sat_p:

B_L = J^L for 0<=L<n; B_L=F_L(J)/q_L for n<=L<=2n-2.

In this basis O tensor Z_(p) is the direct sum of q_L Z_(p) B_L. Thus the full list of odd-primary Smith valuations of the inclusion O into Z[S_n] is exactly v_p(q_L), L=0,...,2n-2. This determines all polynomial relations modulo p^h for every h>=1, not just the first annihilating degree.

Specifically, divide f in Z[x] by the ordinary monic content polynomial P_n(x)=product_{i=1-n}^{n-1}(x-i) and expand its remainder in the monic triangular Newton basis x^L (L<n), F_L(x) (L>=n). With coefficients b_L, f(J)=0 modulo p^h iff p^h divides b_L q_L for each L. The smallest possible degree of a monic annihilator over Z/p^h is therefore the smallest L in [n,2n-2] with v_p(L!/n!)>=h, or 2n-1 if none. The image of O modulo p^h has additive cyclic factors Z/p^max(h-v_p(q_L),0) (a zero exponent denotes the zero factor).

## Proof

The cited [star-polynomial manuscript](odd-prime-star-polynomial-agent45.md), Sections 1–2, proves q_L divides every group-algebra coefficient of F_L(J). For any permutation of S_n without a fixed point outside the marked letter n, write lambda for its cycle partition, with the mark on the singleton if any. Its coefficient in B_L, for L>=n, is

ell_K(P_lambda) = [z^K](1+z)^(-n-a) P_lambda(1+z),
K=L-n+2, P_lambda(X)=product_i(X^lambda_i-1).

The possible lambda include all partitions of length two and three with at most one singleton. The coefficients of J^0,...,J^(n-2) are zero on every such full-support permutation: any star word must use all n-1 nonmarked letters. J^(n-1) has coefficient 1 on an n-cycle and 0 on all other such permutations, since a word using each nonmarked letter exactly once produces an n-cycle with uniquely determined word order.

Work over F_p. Write rho(R)=X^n R(1/X) for the reciprocal involution on polynomials of degree at most n. We show that the length-two and length-three allowed products span the entire space W={R:R(1)=R'(1)=0}. The reciprocal part is spanned by length-two products X^n+1-X^b-X^(n-b), 1<=b<=floor(n/2), by independent interior exponent pairs (middle coefficient -2 is a unit). These span the evaluation-zero hyperplane in the reciprocal part, where the derivative automatically vanishes by differentiating rho(R)=R at 1.

For the anti-reciprocal part put U_b=X^(n-b)-X^b, with U_(n-b)=-U_b. The U_b for 0<=b<n/2 form a basis. A functional vanishing on all allowed triples must vanish on the products for (1,b,n-1-b), 2<=b<=n-3, and (2,2,n-4), allowed since n>=6. Write f_b for its value on U_b and c=f_1-f_0. The triple expansions give

f_(b+1)-f_b=c (2<=b<=n-3),   f_0-2f_2+f_4=0.

Since f_(n-2)=-f_2, the recurrence gives 2f_2+(n-4)c=0. The triple gives f_2=f_0+2c. Thus 2f_0+n c=0. It follows for every b, including 0,1 and the reflected indices, that f_b=(b-n/2)c. This is a scalar multiple of the derivative functional U_b -> n-2b. That functional is nonzero (n and n-2 cannot both vanish modulo an odd p), and kills all triple products. Hence the triple span is exactly the derivative-zero anti-reciprocal hyperplane, even when p divides n. The reciprocal and anti-reciprocal eigenspaces are complementary as 2 is a unit. Anti-reciprocal polynomials automatically evaluate to zero at 1, and reciprocal evaluation-zero polynomials have derivative zero. The two spans therefore give W.

The map W -> F_p^(n-1), R -> (ell_2(R),...,ell_n(R)), is an isomorphism: Taylor expansion at 1 starts at degree 2, and multiplication by (1+z)^(-n-a) is unit triangular on those coefficients through degree n. Suppose a combination of B_L vanishes in F_p[S_n]. On all length-two/three full-support types the low powers contribute zero, so the high-degree coefficients define a combination of ell_2,...,ell_n annihilating W. They all vanish. On an n-cycle the coefficient of J^(n-1) must then vanish as well. Finally use marked cycles of decreasing lengths n-1,...,1: a marked (k+1)-cycle needs k distinct star transpositions, with coefficient one in J^k and zero in lower powers. Thus the remaining coefficients vanish successively. All 2n-1 B_L are independent modulo p.

Ordinary content theory gives the rational rank 2n-1 and the integral monic relation P_n; therefore the original monic triangular polynomials give a Z-basis of O. The integral normalized vectors B_L span a full-rank lattice inside Sat_p. Their independence modulo p means this lattice is saturated: any vector with p times it in the lattice is already in it, because the coefficients in the B_L basis of its multiple are divisible by p. A finite-index inclusion of full-rank Z_(p)-lattices with that property is equality. This proves the claimed diagonal inclusion. In particular reduction of the normalized lattice into the ambient group algebra remains injective modulo every p^h, so the explicit congruence criterion and additive cyclic factors follow.

The theorem is stronger than coefficientwise sharpness, since it excludes cancellations among different normalized high powers. It also recovers the odd-prime minimal polynomial degree for n>=6: the first multiple of p strictly above n gives the first nonunit factorial ratio, unless the degree of P_n is smaller. It is not a statement about joint saturation of all JM generators, nor an assertion about the 2-primary Smith valuations.

## Reproducibility

The accompanying Lean scalar lemmas verify the stride congruences, triple-span affine and constraint identities, and linear divisibility over unbounded integers (standard Lean axioms only); the group-algebra and reciprocal-space arguments remain analytic. The exact marked-type diagnostic checks normalized and original coefficient ranks, and optional integer Smith computation. The proof does not depend on these finite examples.
