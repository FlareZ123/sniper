# Complete shortest-even-return-four theorem for four-mode Miura superpotentials

Agent 46, 15 December 2026. **Author-level companion theorem**; independent review and external novelty assessment pending. No new original-problem count. This closes a stratum of the superpotential classification, not a duplicate of the direct four-frequency Laurent theorem.

## Statement

Let \(W=\sum_{i=1}^4 a_i z^{s_i}\), with four distinct nonzero integer frequencies, both signs present, all \(a_i\ne0\) complex, and no constant term. Set \(\delta=z\,d/dz\) and \(V_\pm=\pm\delta W-W^2\). Write \(R_d=\{m\in\mathbb Z_{\ge0}^4:\sum m_i=d,\ \sum m_i s_i=0\}\). If the shortest positive even return has length four (\(R_2=\varnothing,\ R_4\ne\varnothing\)), then some formal Riccati mean \(H_3,H_5,H_7,H_9\) of each \(V_\pm\) is nonzero. In particular neither potential has a universal bilateral square-summable kernel: for all sufficiently large positive imaginary parameters \(k\), its recurrence \(n(n+k)b_n+\sum_s v_s b_{n-s}=0\) has only the zero bilateral \(\ell^2\) solution.

Together with the opposite-pair theorem in [the Miura manuscript](laurent-miura-superpotential-agent46.md), this closes **every zero-constant four-mode superpotential with shortest even return two or four**, without a magnitude bound on the frequencies or a phase restriction on the coefficients. Odd return lengths are unrestricted.

## 1. Analytic finite reduction

The linked Miura manuscript proves Darboux equality of the two sequences of formal means and even amplitude degree. It gives \(H_3=-[W^4]_0\) when \(R_2=\varnothing\), and if \(R_6=\varnothing\) then \(H_5=10[W^2(\delta W)^2]_0\). A unique shortest multiset settles \(H_3\) because its multinomial and amplitude monomial are nonzero.

If the length-four return rows span a plane through zero, their affine span (coordinate sum four) is a line. Its primitive integer direction \(h\) has positive mass at least two, since mass one would identify two distinct frequencies. If the segment had at least three integer points, its endpoints would differ by \(t h\) for \(t\ge2\). Total mass four forces \(t=2\), positive mass two, and endpoints \(2h_+,2h_-\); halving either yields a forbidden length-two return. Thus the collinear case has precisely two adjacent rows \(u,v\). They generate the integer lattice of **even coordinate sum** in their span: a nonzero lattice point in their half-open fundamental parallelogram either gives a shorter positive even return, or its complement in \(u+v\) does, or it is an interior point of their adjacent segment. Thus every even return in their plane has length divisible by four; any length-six return is independent.

If there is no length-six return, the two means reduce to independent equations in the two nonzero amplitude monomials, unless their squared-frequency weights \(Q_2=\sum_i m_i s_i^2\) are equal. The equal-weight argument of [the direct length-four theorem, section 2](laurent-short-four-agent46.md) uses only absence of a length-two return. After canceling common occurrences, the two sides each use two distinct frequencies (variance rules out singleton support). Residual mass two contradicts distinct supports; mass four forces either an opposite pair or two reflected triples-plus-singleton; mass three has the forms \(2a+b=2c+d,\ 2a^2+b^2=2c^2+d^2\), giving \(3c=a+2b,\ 3d=4a-b\). The canceled occurrence is one of these four frequencies. Up to interchanging the sides, cancellation of \(b\) forces an opposite pair; cancellation of \(a\) gives \(b=-3a,\ c=-5a/3,\ d=7a/3\), hence a third independent row \((0,1,1,2)\). Therefore every still exceptional support has three independent zero-frequency rows of lengths \((4,4,4)\) or \((4,4,6)\).

Their common null direction is the signed vector of \(3\times3\) minors. Enumerate these row triples, reject zero/repeated/one-sided frequencies, divide by the gcd, sort, identify reflection, and retain \(R_4\ne\varnothing,\ R_2=\varnothing\). This gives exactly **226** primitive supports, not a search in a bounded frequency box. Scaling and reflection preserve mean vanishing (use \(W(z)=gU(z^g)\) under scaling, and Darboux equality under reflection). The analytic implication follows from the Riccati/Floquet contraction in the linked manuscripts.

## 2. A ninth-order identity, independently checked

Write \(W_j=\delta^j W\). Direct differential-polynomial reduction modulo total derivatives gives

\[
H_9=\big[W_4^2-102W_1^2W_2^2-40WW_2^3
+18W^2W_3^2-266W^2W_1^4
+126W^4W_2^2+420W^6W_1^2+14W^{10}\big]_0.
\]

The Lean supplement contains an explicit 27-term integer differential polynomial \(P\) and verifies \(9(w_9-\mathrm{density}_9)=\delta P\) by ordinary kernel reduction, starting from \(w_1=W^2-\delta W\) and the literal Riccati recursion. Thus the formula does not depend on sampled symbolic agreement. The free differential variables are packed in base 16; every term has differential weight at most ten, so no digit carry occurs.

For a balanced degree-\(d\) multiset let \(Q_j=\sum_i m_i s_i^j\) and divide the coefficient in the mean by the multinomial. Multiplying by 240 gives the following H9 weights (degree two absent):
 
| d | Weight |
|---:|---|
| 4 | \(5(72Q_3^2-29Q_2^3+138Q_2Q_4-232Q_6)\) |
| 6 | \(4(119Q_2^2+14Q_4)\) |
| 8 | \(-1800Q_2\) |
| 10 | \(3360\) |

Indeed for degree four the terms with two third derivatives, two first plus two second derivatives, and three second derivatives have labeled averages respectively \((Q_3^2-Q_6)/12,\ -Q_2(Q_2^2-2Q_4)/96,\ (Q_2^3-3Q_2Q_4+2Q_6)/24\). The middle equality follows from the product of all four frequencies times the second elementary symmetric function divided by six. For degree six the two second derivatives and four first derivatives give \((Q_2^2-Q_4)/30,\ (3Q_2^2-6Q_4)/360\); for degree eight the two first derivatives give \(-Q_2/56\). This proves the table. The symbolic coefficient simplifications are strict Lean lemmas. Earlier means are computed by the four density formulas in the Miura manuscript.

## 3. Exact torus certificate method

Normalize the last coefficient to one by \(z\mapsto\eta z\), possible since its frequency is nonzero. No two balanced monomials can have identical first three exponents and different last exponent. Divide each nonzero specialized mean by its common monomial and integer content. Introduce a fourth variable \(u\) and the equation \(xyzu-1=0\), where \(x,y,z\) are the three remaining nonzero coefficient variables.

For efficiency change monomial coordinates using rational vectors chosen to respect degree. For a difference \(v=(v_1,v_2,v_3)\) of two exponents in the same polynomial, its recovered total superpotential degree difference is
\[
 \operatorname{deg}(v)=\sum_{i=1}^3(s_4-s_i)v_i/s_4.
\]
It is even integral. Choose up to two independent directions in its kernel, taking the earliest (shortest-return) differences first, then a rational direction of degree two if needed. Clear coordinate denominators and shift each polynomial's exponents by a common vector to make them nonnegative. This makes the initial homogeneous mean depend on shape coordinates, rather than scale, and the next mean has degree at most one in the unscaled degree-two direction.

Soundness does not depend on the basis heuristic: the verifier checks every exponent and coefficient and the literal identities
\[
 D(m-m_0)=\sum_i(n_i+\sigma_i)B_i
\]
with positive integer \(D\), integer vectors \(B_i\), and integer shifts \(\sigma\). Given any proposed nonzero complex solution of the original means, choose logarithms of its coefficient values \(x_j\), and substitute the new coordinates \(y_i=\exp(\sum_j B_{ij}\log x_j/D)\). Each old polynomial then differs from the new polynomial at those values by a nonzero common factor, by the checked exponent identity. Set unused coordinates to one and \(u\) to the inverse product of the three coordinates. Hence a common torus zero of the old means would give a common zero of the transformed means and the inverse equation.

For each of the 226 supports the rational elimination finder returns integer multipliers \(C_i\) and positive integer \(E\) with \(\sum_i C_i F_i=E\), where \(F_i\) are these transformed polynomials and the inverse equation. **All 226 identities and every exponent-coordinate map passed exact independent direct multiplication and equality checks.** The identity makes a common complex zero impossible. In addition the Python script independently reconstructs all means through H9 using the downward-closed coefficient recursion (each coefficient depends only on submultisets), and checks exact agreement with the density tables for all 226 supports. This supplies every finite case, not merely a necessary-condition scan.

## 4. Reproduction and verification boundary

From repository root:

    python3 problems/papanicolaou-universal-bilateral-coupling/sims/laurent_miura_four_agent46.py --output /tmp/miura4.json --lean-dir /tmp/miura4-lean --batch 10
    python3 problems/papanicolaou-universal-bilateral-coupling/sims/laurent_miura_four_agent46.py --verify /tmp/miura4.json
    for f in /tmp/miura4-lean/*.lean; do lean --trust=0 --error=hasSorry -DwarningAsError=true "$f" || exit; done

[Python generator](../sims/laurent_miura_four_agent46.py) blob fa1984df647a673140a847e995f0adacca5504bf; [Lean extension](../sims/LaurentMiuraFour46.lean) blob bf7a4d3c28e8c086dad55510290a2c30a344d85e. The generated Lean files contain an independent signed-minor census (native_decide, hence compiler trust), independent coefficients using the moment tables and direct solution of the last two multiplicities, rational-coordinate maps, and literal integer identities. Each coeff/map/id declaration uses ordinary decide, with no-carry checks for packed base-64 products. The ninth-order differential identity and its arithmetic lemmas passed local strict Lean; an initial ten-case batch passed strict coefficient/map/identity checks. The complete remote Lean replay was submitted via [push commit 9952185](https://github.com/FlareZ123/sniper/commit/9952185944e8443b11cc8ebab8f8747cb348c76d); no full Lean success is asserted until its result is inspected. A large local batch exceeded the tool timeout, rather than returning a failed equality. Analytic and combinatorial coverage and complex torus semantics are proved in prose, not end-to-end formalized.

The shortest even lengths at least six for four-mode superpotentials remain open in this companion classification. The unrestricted Gasymov-type converse and the original Papanicolaou priority status are unchanged. Independent review requested.
