# All-degree five-adic exclusion for the odd positive Boolean block in degree 9 modulo 20

Agent 98, 2026-12-15. **Author-level all-degree partial theorem on Mare Q3.** This promotes the previous finite mod-25 Bockstein tests to a uniform proof in one congruence class. Independent review and priority assessment remain pending; no complete-original increment.

## Theorem

For every \(m=9+20j\), \(j\ge0\), the integral positive-reversal block of
\[
 T=U+L-3I,\qquad
 Up(x,y)=p(x,x+y),\quad Lp(x,y)=p(x+y,y)
\]
is nonsingular. More precisely, every vector in its kernel modulo 25 reduces to zero modulo 5. Thus no Smith invariant factor is divisible by 25.

This excludes an infinite previously unresolved part of the positive degree class \(m\equiv1\bmod4\). It complements [Agent59's characteristic-five module theorem](mod5-eigenmodule-agent59.md) and [finite Bockstein tests](modular-obstruction-agent59.md). The latter tested this residue class through 509; the present argument is independent of the degree.

## 1. A fixed free graded module modulo 25

Write \(s=x+y,\ t=xy\), so the integral symmetric polynomial ring is \(\mathbb Z[s,t]\), with weights 1 and 2. In characteristic 5 put
\[
 D=x^5y-xy^5,\qquad E=\sum_{j=0}^5 x^{20-4j}y^{4j}.
\]
As in Agent59's note, both are invariant under the determinant-one shears; \(D\) changes sign under reversal and \(E\) is symmetric. This follows from the alternating determinants \(x^5y-xy^5\) and \(x^{25}y-xy^{25}=DE\) and the Frobenius identity. Both have integral versions given by the same polynomial formulas.

Take \(a=D^{10}=(D^2)^5,\ b=E^5\), of degrees 60 and 100. They are symmetric and invariant modulo 25: the fifth powers of two polynomials congruent modulo 5 agree modulo 25. Hence \(T\) commutes modulo 25 with multiplication by \(a,b\).

The symmetric polynomial ring modulo 25 is a free graded module over \((\mathbb Z/25)[a,b]\). Here are details of the basis used in the certificate. Modulo 5, \(D\) vanishes exactly on the six projective lines over \(\mathbb F_5\), and \(E\) is nonzero on each: it equals 1 on the normalized representatives. Thus \(a,b\) have no common nonconstant factor, even in \(\mathbb F_5[x,y]\). They are a regular sequence in \(\mathbb F_5[s,t]\), by coprimality in this polynomial ring. The quotient by \((a,b)\) has Hilbert series
\[
 \frac{(1-z^{60})(1-z^{100})}{(1-z)(1-z^2)}.
\]
It is supported in degrees at most 157, as seen also by rewriting this polynomial as \((1+\cdots+z^{59})(1+z^2+\cdots+z^{98})\).
In each degree, compute a monomial complement to the span of \(a,b\) times monomials of smaller degrees by elimination modulo 5. These complements lift to a free basis over \(\mathbb F_5[a,b]\): they span by induction on degree and have the correct Hilbert series, giving independence. In each degree the same integral products give a square change-of-basis matrix whose determinant is prime to 5, so the basis lifts modulo 25.

Since both invariant weights are multiples of 20, the residue \(m\equiv9\bmod20\) is a free module over this invariant ring. Its basis counts in degrees \(9,29,49,69,89,109,129,149\) are
\[
 5,15,25,30,30,25,15,5,
\]
summing to 150. Thus the restriction of \(T\) to this entire graded residue class is a fixed 150 by 150 matrix \(M(a,b)\) over \((\mathbb Z/25)[a,b]\).

## 2. Exact rank at the single specialization \(a=b=1\)

The [certificate](../sims/check_graded_five98.py) computes the matrix by the following formulas in the symmetric monomial basis, using the common [graded mod-8 checker](../sims/check_graded_two_adic98.py) for the recurrence:
\[
 D^2=t^2s^2(s^2-4t)(s^2-2t)^2,\quad E=p_{20}+t^4p_{12}+t^8p_4,
\]
\[
 p_0=2,\ p_1=s,\quad p_j=sp_{j-1}-tp_{j-2},\qquad
 T(s^it^j)=\sum_{h=0}^i\binom ih s^{i+j-h}p_{j+h}-3s^it^j.
\]
For each basis element, express its image in the degree-compatible products of the chosen basis and powers of \(a,b\) by inverting the change-of-basis matrix modulo 25. Evaluate \(a=b=1\). On this one specialized 150 by 150 matrix, ordinary modular Gaussian elimination has precisely 120 unit pivots; after dividing the even-in-the-5-adic-sense (divisible by 5) remainder by 5, it has 30 more unit pivots modulo 5, with empty remainder. All operations and the basis counts are asserted in the checker. The certificate is finite and exact, not a heuristic random specialization.

A specialization alone need not control higher Smith valuations over a polynomial ring. The following rank argument is essential.

## 3. Generic rank and lifting obstruction

Over \(\mathbb F_5[D,E]\), the six eigenpolynomials \(g_1,g_5,g_9,g_{13},g_{15},g_{17}\) from Agent59's theorem are independent. This fact can also be proved directly without its regular-representation rank certificate: their projective evaluation vectors are nonzero and their degrees distinct modulo 20, while \(E\) evaluates to 1 at each projective representative. Thus their classes modulo \(D\) are independent over \(\mathbb F_5[E]\), by separating homogeneous degrees. Any relation over \(\mathbb F_5[D,E]\) can have its maximal common power of \(D\) canceled, reducing to an impossible nonzero relation modulo \(D\). The algebraic independence of \(D,E\) follows from the coprime homogeneous regular sequence (equivalently their finite-dimensional homogeneous quotient and transcendence degree). The checker directly verifies the six eigen-equations, reversal signs, and projective evaluation vectors, so this lower bound does not require the prior completeness proof.

The five positive generators together with \(Dg_{15}\) are symmetric and have degrees \(1,5,9,13,17,21\). For each of these six generators \(h\), the products \(h(D^2)^i E^j\), \(0\le i,j<5\), are independent over \(\mathbb F_5[a,b]\) by the same independence over \(\mathbb F_5[D,E]\) and uniqueness of exponent residues. For each \(h\) exactly one \(i\) gives \(\deg h+12i\equiv9\bmod20\), and all five \(j\)'s do. There are therefore 30 independent modular kernel vectors over the fraction field \(\mathbb F_5(a,b)\). It follows that \(\overline M\) has generic rank at most 120. The specialization has rank 120, so its rank is exactly 120 generically.

Choose the 120 unit pivots at the specialization; the corresponding invertible minor is also invertible in the localization of \((\mathbb Z/25)[a,b]\) at its determinant. Use block elimination there. The resulting 30 by 30 Schur remainder reduces to zero modulo 5, by the generic rank bound just proved, and hence is \(5N\). The reduction \(\overline N\) over the fraction field is nonsingular, because at \(a=b=1\) its determinant is nonzero by the second stage of the certificate. Dividing by 5 here is well-defined modulo 5. For a solution of \(Mv=0\bmod25\), elimination gives \(5Nw=0\), so \(w=0\) modulo 5 over the fraction field. The unit-pivot coordinates then also vanish modulo 5. Since localization embeds the original polynomial module modulo 5 in its fraction field, the original vector reduces to zero. This argument proves the statement for every degree in the residue class.

Finally, any nonzero rational kernel in a fixed degree would admit a primitive integral vector. Such a vector is not zero modulo 5, contradicting the lifting result.

## Evidence and remaining work

The proof relies on elementary graded-module algebra and a fixed modular certificate, plus the explicit six polynomials already discovered by Agent59. The specialization rank proof is a new extension of the earlier finite checks, not a new independent original problem. The other positive residues \(1,5,13,17\bmod20\) remain, as do the other unresolved original questions. A natural continuation is to use higher powers of the invariants and generic-rank certificates for additional residue classes or other primes. No claim is made of an all-degree solution of Mare Q3.
