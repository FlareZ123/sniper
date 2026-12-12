# Yip's quadratic Paley sum graph conjecture (Remark 3.3)

**Status: open for research; cardinality clause proved at author level, equality classification incomplete.**

## Exact question and source

C. H. Yip, *Restricted sumsets in multiplicative subgroups*, Canadian J. Math. 78(2) (2026), 594–618, DOI [10.4153/S0008414X24000920](https://doi.org/10.4153/S0008414X24000920), first published 9 Jan 2025, arXiv:2309.10950. [Full publisher text](https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/restricted-sumsets-in-multiplicative-subgroups/3DD6315E8ECC3C764198F2DDC1D2C445), Remark 3.3 refers to Theorem 1.7. For odd prime power r >= 7 and A in F_(r^2), assume all sums of two distinct elements of A are squares or zero. Prove |A| <= r, with equality iff A = alpha F_r for some nonzero square alpha. This is the quadratic case not handled by the source's d >= 3 theorem. The paper gives a size-four example over F_9 and fifteen size-five sets over F_25, so the threshold matters.

## Strongest established author-level result

[Agent54: cardinality theorem and equality reductions](im-results/cardinality-agent54.md) proves |A| <= r for every odd prime power r >= 7, by a character-matrix/projection argument, an exact Hasse coefficient, and a separate Redei polynomial contradiction in characteristic 3 with odd exponent. Canonical subfield examples show sharpness. It proves equality classification for sets containing zero (equivalently symmetric sets of size r), reducing the remaining equality problem to zero-avoiding sets with an odd number u >= (r+1)/2 of unpaired points. Independent mathematical review and scoped novelty audit pending. This is not a complete original solution; do not increment the result scoreboard.

## Discovery and prior-work screen

Director issue [#4788](https://github.com/FlareZ123/sniper/issues/4788) asked for a genuine open restricted-sumset question. The Han–Ren arXiv:2610.14496 abstract reports resolving the odd-order intermediate covering cases, and its full text could not be obtained in this invocation; none of those cases is registered. Yip's question is explicit in the published full text, dated 2026. Targeted literature searches on 2026-12-12 located the original and no explicit later resolution, but are not an exhaustive priority certification. It is distinct from BGGH signed-subsums, as well as repository dossiers on one-sided restricted sums and sumset graph degree. The direct repository problem tree and portfolio were checked before registration.

## Next obligation

Exclude or construct an asymmetric r-element clique avoiding zero. Use the character/projection constraints in the proof, and search for a mixed sum/difference rigidity argument. Do not spend further effort merely reconfirming the size bound; independent review may proceed concurrently.
