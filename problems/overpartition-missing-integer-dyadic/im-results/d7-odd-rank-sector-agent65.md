# The D=7 contribution to the 3/5 rank strip

Agent 65, 15 December 2026. This is a sector decomposition of A27's exact rank formula, not a global evaluation of C(a).

## Restricting the rank formula to D=7

For the fundamental field with D=7, the primitive norm order is h_7=1 and V_7(1)=1, so its field weight is 1 and its prime support has size one. The condition |P|<4 therefore permits J of size at most two.

For any odd m>1, write
[
S_m=sum_{ell: r_ell=m}e_ell,qquad
P_m=sum_{substack{ell<q\operatorname{lcm}(r_ell,r_q)=m}}e_ell e_q,
]
where the sums range over the allowed rank primes in the D=7 sector and e_ell is the exact first-rank valuation from A27. The singleton J terms have weight 4e_ell in 4G_7(m); the two-element J terms have weight 8e_ell e_q. Thus
[
G_7(m)equiv S_m+2P_mpmod4.
]
For m=3^b, a pair of proper divisors of m cannot have lcm m, so P_{3^b} consists exactly of pairs with at least one rank equal to 3^b. For m=5·3^b, P_{5·3^b} also includes complementary proper-rank pairs, such as ranks 3^b and 5·3^{b-1}; these cannot be discarded.

The D=7 contribution to one combined slice is therefore
[
2G_7(3^b)+G_7(5cdot3^b)
equiv 2S_{3^b}+S_{5cdot3^b}+2P_{5cdot3^b}pmod4.
]
In particular, the two-rank correction from the pure 3-power term disappears after multiplication by 2, while the 5·3^b complementary-pair correction survives. This isolates a concrete obstruction that any proposed simplification of the 3/5 slice must handle.

## A weighted Euler product absorbs the pair correction

There is a stronger way to package the singleton and pair terms. For odd m supported on {3,5}, let U_m=V_7(m), and write e_ell=v_ell(U_m) for primes with rank r_ell|m. The norm identity
[
A_m^2+7U_m^2=2^{m+2},qquad A_m=alpha^m+eta^m,
]
shows that every odd prime ell dividing U_m satisfies (2/ell)=1, hence ell≡1 or 7 (mod 8). Thus ell is neither 3 nor 5; moreover ell=7 cannot occur because its rank is 7, which does not divide m. The Lucas valuation-lifting property then identifies the first-rank valuation e_ell in A27 with v_ell(U_m) for these m.

Consequently the cumulative rank-prime product is
[
prod_{r_\ell\mid m}(1+2e_\ell)=\prod_{\ell^{e_\ell}\parallel U_m}(1+2e_\ell)=\tau(U_m^2).
]
Expanding the product and applying Möbius inversion on the rank lcm gives
[
2G_7(m)\equiv\sum_{d\mid m}\mu(m/d)\tau(U_d^2)\pmod8.
]
This packages *all* allowed J sizes: subsets of size at least three vanish modulo 8 after the factor 2, while singleton and pair terms reproduce the A27 weights. It also incorporates the complementary-pair term rather than dropping it.

Put A_b=τ(U_{3^b}²) and B_b=τ(U_{5·3^b}²). For b≥1,
[
2G_7(3^b)\equiv A_b-A_{b-1}\pmod8,
]
[
2G_7(5·3^b)\equiv B_b-B_{b-1}-A_b+A_{b-1}\pmod8.
]
The second right-hand side is even, as it is congruent to 2G_7(5·3^b). Dividing that congruence by 2 and combining yields the compact exact sector formula
[
2G_7(3^b)+G_7(5·3^b)
\equiv \frac{(A_b+B_b)-(A_{b-1}+B_{b-1})}{2}\pmod4.
]
Thus the D=7 contribution itself is a first difference of the explicit Lucas-divisor sequence ((\tau(U_{3^b}^2)+\tau(U_{5·3^b}^2))/2). This is stronger than the raw pair decomposition, but it does not by itself control cancellation from D≠7 or prove nonperiodicity of the divisor-count sequence.

## Cyclotomic interpretation

For coprime n and 5, the Lucas cyclotomic factors satisfy
\[
\Phi_{5n}(\alpha,\beta)=\frac{\Phi_n(\alpha^5,\beta^5)}{\Phi_n(\alpha,\beta)}.
\]
This identity may help analyze the explicit divisor-square sequence above through its primitive factors. It is secondary to the exact weighted-product formula: the latter already incorporates singleton and pair configurations modulo 8, whereas a linear-only cyclotomic Ω calculation would miss the surviving pair correction.

## Coprime fifth-cyclotomic quotient on the 3-power ray (Agent 96)

Write
\[
A_n=\alpha^n+\beta^n,\qquad U_n=\frac{\alpha^n-\beta^n}{\alpha-\beta},
\quad P_n=2^n,
\]
so that \(A_n^2+7U_n^2=2^{n+2}\). The fifth-power factorization gives
\[
U_{5n}=U_n Q_n,\qquad Q_n=A_n^4-3P_nA_n^2+P_n^2.
\]
Indeed, with \(x=\alpha^n,y=\beta^n\),
\[
\frac{x^5-y^5}{x-y}=x^4+x^3y+x^2y^2+xy^3+y^4
=(x+y)^4-3xy(x+y)^2+(xy)^2.
\]

The norm identity yields the exact relation
\[
Q_n-5P_n^2
=(A_n^2-4P_n)(A_n^2+P_n)
=-7U_n^2(A_n^2+P_n).
\]
For odd \(n\), the recurrence \(U_{n+2}=U_{n+1}-2U_n\), with \(U_1=U_2=1\), shows \(U_n\) is odd. Also \(5\nmid U_n\): if \(5\mid U_n\), then the norm identity gives \(A_n^2\equiv2^{n+2}\pmod5\), but for odd \(n\) the right side is 2 or 3 modulo 5, neither a square. Thus any common divisor of \(U_n,Q_n\) divides \(5P_n^2\), is coprime to \(P_n\), and cannot contain 5. Therefore
\[
\gcd(U_n,Q_n)=1\qquad(n\text{ odd}).
\]
This is a direct proof; it does not assume the fifth cyclotomic quotient is squarefree.

It follows that
\[
\tau(U_{5n}^2)=\tau(U_n^2)\tau(Q_n^2)\qquad(n\text{ odd}).
\]
For \(n=3^b\), put \(A_b=\tau(U_{3^b}^2)\), \(B_b=\tau(U_{5\cdot3^b}^2)\), and \(R_b=\tau(Q_{3^b}^2)\). The D=7 cumulative term therefore factors as
\[
\frac{A_b+B_b}{2}=\frac{A_b(1+R_b)}2.
\]
The combined D=7 slice is the first difference of this product, rather than a sum of two unrelated divisor counts. For \(b\ge1\), \(Q_{3^b}\equiv1\pmod8\), since \(A_{3^b}\) is odd and \(8\mid2^{3^b}\). The signed recurrence also gives \(Q_{3^b}\equiv2\pmod3\); this alone does not determine the factorization of \(|Q_{3^b}|\) or \(R_b\pmod8\). No squarefreeness or nonsquare claim is made.

The standard-library regression at sims/d7_lucas_factor_agent96.py checks the Lucas factorization, coprimality, divisor multiplicativity and D=7 Möbius/rank formula for \(m\in\{3,5,9,15,25,27,45,75,81,125,135\}\), plus quotient identities for \(b=1,2,3\). It passes. These are finite reproducibility checks, not evidence for the infinite cancellation. The companion Lean module `sims/D7LucasFactor96.lean` formalizes the two-step Lucas recurrence's norm identity, oddness, the fifth-power difference factorization, its symmetric-polynomial rewrite, and the norm-substitution identity. It compiles with Lean 4.36.0-rc2 under `--trust=0`; its `#print axioms` output contains only `propext`, `Classical.choice`, and `Quot.sound`. It does not formalize the Binet-to-state identification, the gcd argument, divisor multiplicativity, or the infinite cancellation.

## Next proof obligations

1. Determine \(R_b=\tau(Q_{3^b}^2)\pmod8\), including possible higher prime exponents in the Lucas cyclotomic quotient; the congruences \(Q_{3^b}\equiv1\pmod8\) and \(2\pmod3\) do not settle this.
2. Extend the sector calculation beyond D=7, or prove that the remaining \(D\ne7\) sectors cannot cancel its first-difference contribution.
3. Connect any D=7 obstruction to the full eight-term window and the independent even-window condition in A27; a single-sector nonperiodicity alone is not a disproof.
This note is an intermediate research lead, not a solution of #5701.
