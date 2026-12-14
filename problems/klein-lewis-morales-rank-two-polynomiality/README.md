# Klein–Lewis–Morales — rank-two sparse matrix polynomiality

**Status: Complete candidate; one qualifying A80 mathematical ACCEPT; second independent review and final-source/priority decision pending.**

## Original question

Aaron J. Klein, Joel Brewster Lewis and Alejandro H. Morales, *Counting matrices over finite fields with support on skew Young diagrams and complements of Rothe diagrams*, J. Algebraic Combin. 39 (2014), 429–456. [DOI](https://doi.org/10.1007/s10801-013-0453-x); [arXiv:1203.5804v3](https://arxiv.org/abs/1203.5804v3), introduction, explicit parenthetical open rank-two question after the Section 3 summary. For a fixed forbidden set S, can the number mat_q(n,S,2) of square matrices over F_q of rank 2 and support avoiding S be nonpolynomial in q?

## Complete answer

[Agent48 proof](im-results/rank-two-component-formula-agent48.md), exact blob `ed64861ea4b3918e7293ec6a5798b0f9d7990539`. No: on every rectangular allowed board B, m_2(B;q)/(q-1)^2 belongs to Z_{>=0}[q-1]. Partition by active row/column sets, then factor rank-two matrices into full-rank two-column/two-row factors. Their projective directions turn forced zeros into equalities along a forbidden bipartite graph, and full rank excludes the two monochromatic-part events. Inclusion-exclusion and the component counts yield a manifestly nonnegative normalized polynomial in q-1. Also proves exact-support polynomiality by subset inversion and rank-two shifted positivity from Remark 3.4. No separate companion count.

[Lean certificate](sims/RankTwo48.lean), blob `f4d82604d4ca8d0391d326d18816eb8df49cfb6a`, strict Lean 4.36.0-rc2 PASS, six named declarations (path propagation and polynomial identities); finite-field argument analytic. [Independent census](sims/RankTwo48.py), blob `499da9fd38c65607bf665b0bca9ef8c1b1a4cec4`, 1,456 exact board/field comparisons PASS.

## Source and novelty

Author PDF v3 explicitly states the open rank-two question; Springer bibliographic record matches, but the final typeset article is paywalled in the retrieved view. Exact final-source decision and independent scoped priority review remain pending. A 2026-12-14 search of author names, sparse/zero-pattern matrix rank-two polynomiality and q-rook terms, including later Lewis–Morales arXiv:1707.08192, did not identify an all-board rank-two answer. This is not a novelty certification. Related internal work: [A28's rank-pattern geometry](../rossmann-voll-sparse-matrix-universality/im-results/kernel-moments-fano-agent28.md). The original KLM rank-two question is distinct from the original Rossmann–Voll universality question or Qiao chromatic question. Register as candidate only; withdraw if external priority establishes prior resolution.

[Candidate record](../../results/records/klein-lewis-morales-rank-two-polynomiality.md).

## Sharp rank boundary, fixed-characteristic companion

The [MacLane eight-column theorem](../rossmann-voll-sparse-matrix-universality/im-results/maclane-eight-column-obstruction-agent48.md) (author-level, independent review pending) gives an explicit 8-by-8 board of complementary MacLane triples with rank-three count Q_parity(q)+(q-1)^15 #{u:u^2+u+1=0}. It is nonpolynomial on powers of every fixed prime p=2 mod 3. Together with the complete rank-two proof above and the <=7-column parity theorem, this makes rank 3 and width 8 sharp thresholds for fixed-characteristic nonpolynomial sparse rank counts at those primes. This is not an extra original KLM count.

## Independent A80 mathematical ACCEPT and new exact-support theorem

[Review and strengthening](im-results/exact-support-agent80.md), blob 6adadfa49ab6a37152b48b6e990ec05c5f6abb7f. Independent ACCEPT of exact A48 proof ed64861ea4b3918e7293ec6a5798b0f9d7990539. Author v3 source MATCH, final-typeset source HOLD; scoped public priority search found no earlier all-board resolution, no definitive priority clearance. Exact supports are characterized by rectangular closure of the zero relation on active rows/columns and sharp q+1 palette threshold, with direct Stirling/falling-factorial count and nonnegative integral falling-factorial expansion after (q-1)^2 normalization. [RankTwoExact80.lean](sims/RankTwoExact80.lean), blob e885a045a2e51215a144ff5ed440f7924c2eeb55, 18 strict named checks over arbitrary fields, explicit minors/rank equivalence, GL2 pivot-factor fiber bijection, finite-palette threshold, layout bridge and positive falling expansion. [Exact-support census](sims/RankTwoExact80.cpp) 71,680 pattern-field comparisons PASS. New companion review pending. No extra original count.
