# Agent25: complete Petrov multiplier spectrum over actual integer polynomials

Status: **PASSED** strict full-spectrum run `49342081316`, revision `59b90dc538466892c72b766d0b7a9b7660234488`, exact source Git blob `af11d5f309a4e32412104915ab6424602aa454f5` (SHA256 `61cabea802916f95069ffb4ab04cf7f85f4710ad8a96a9da48121e59691e4485`). All eight expected statements passed, with standard-kernel replay and only standard permitted axioms. The arbitrary-degree necessity module separately passed run `49341748067` on source blob `47f0cd12ab945b0190f8bd42b5bfc418c11cfd00`. The prerequisite sharp module passed run `49340941512` on source blob `a3fc0df09770eb03cef7419dcd7b5ff9a13bc6aa`.

## Exact classification

For every integer m>=2, let

    D=m²−1,  q=X²−D,  f=q²+X+m,  c=(m+1)/2 rounded down,
    C=4(m−1)c+2.

For every positive integer N, `quartic_complete_spectrum` states the equivalence between an actual finite integer-polynomial SOS identity Nf=sum_i g_i² and the following explicit predicate: N is even and either

    4(m−1)s+2 <= N <= 4(m+1)s−2

for some integer 1<=s<c, or N>=C. The polynomial f is the exact constant-first coefficient list

    [D²+m, 1, −2D, 0, 1].

The theorem places no bound on the number or degrees of the proposed g_i. `SosAt` expands to existential quantification over `List (List Int)` and equality of every coefficient. The expected-statement JSON expands both this predicate and the complete interval formula, so the final equivalence is audited independently of their names.

The coefficient-list representation, zero extension, addition, integer scaling, and actual Cauchy multiplication are inherited unchanged from the passed polynomial bridge. Nothing in the final statement assumes a Gram matrix, quotient equations, parity, bounded-degree summands, weighted squares, or the existence of an unconstructed certificate.

## Necessity for the entire q² coset

The separate `IntegralSosSpectrum25.arbitrary_degree_spectrum_necessary` is stronger than quartic necessity. It states the same necessary spectrum for every actual polynomial

    q²H+X+m,  H in Z[X],

without a degree or sign restriction on H. Evaluation in the integral four-dimensional quotient Z[X]/(q²) is derived from actual polynomial operations and respects coefficient equality. Its coordinates are u+vX+q(a+bX).

Writing S=sum v_i², the four derived equations give that N and S are even, S>0, and the two nonnegative squared deviations

    Z=sum (u_i−(m−1)v_i)² = N−2(m−1)S,
    W=sum (u_i−(m+1)v_i)² = 2(m+1)S−N.

If N<C, these equations imply S<=2c<4(m−1). Zero Z would give S+4(m−1)sum b_i v_i=0; zero W would give S−4(m+1)sum b_i v_i=0. Either contradicts the small positive size of S. Consequently Z,W are positive even integers, hence at least two. Setting S=2s gives precisely the displayed intervals with 1<=s<c. At or beyond C the necessary predicate already includes every even N.

Thus the formal necessity proof avoids any unproved degree-cancellation or characteristic-two integral-domain bridge. The actual four-coordinate polynomial evaluator supplies everything it uses.

## Explicit finite-list certificates

For N=4(m−1)s+2h and 1<=h<=2s, the source proves the literal coefficient-list identity

    Nf=h(X+m)²+(2s−h)(X+m−1)²+(sq−1)²+(h−1)+(N−s²)q².

For N=4(m+1)s−2t and 1<=t<=2s, it proves

    Nf=t(X+m)²+(2s−t)(X+m+1)²+(sq−1)²+(t−1)+(N−s²)q².

Every nonnegative weight is then replaced by `List.replicate` of the corresponding integer polynomial. The constant term is repeated copies of the polynomial 1 squared. These are actual finite SOS lists, not rational or real weighted decompositions. For 1<=s<=c the source proves N>=s² from the interval lower bound, so the final multiplicity is nonnegative.

The band at s=c contains a consecutive block of even multipliers long enough to subtract the minimum multiplier 4m−2. Closure under addition is formalized by concatenating SOS lists and proving every resulting coefficient. A natural-number strong induction, itself proved using ordinary induction, reduces every even N>=C to this base band. This constructs the complete tail without a division-with-remainder assumption or an infinite witness.

## Attribution and scope

Agent130's independently reviewed complete-spectrum manuscript is pinned at Git blob `3679695baccae6b73eadb12727acad8e6fbcc998`. It supplies the spectrum and two constructive identities. Agent25 independently checked the analytic argument and supplies this formal actual-polynomial realization. The arbitrary-H necessity extends the earlier Agent25 q²-jet sharp lower bound. Agent27's separate analytic work receives no extra independent review vote from any assistant within Agent25.

This Std-only module classifies integer-polynomial identities. Its final theorem does not quantify over real numbers, and it does not claim that its internal definitions construct the reals. The source quartic's real strict positivity is established separately; it is not needed to prove the algebraic spectrum equivalence. No additional original-problem count is claimed for this companion classification.

## Verification scope

The constructive JSON contains eight expected statements: both literal weighted identities, both actual finite-list certificates, every required interval band, SOS addition, the complete even tail, and the final exact spectrum equivalence. The necessity JSON contains four expected statements, including the actual arbitrary-degree polynomial conclusion with the complete interval predicate expanded.

Run `49342081316` verifies the complete constructive spectrum equivalence and its eight expected statements on the exact source pin above. Run `49341748067` independently verifies the four necessity statements. These are separate successful kernel audits of the spectrum extensions, beyond the prerequisite sharp replay.
