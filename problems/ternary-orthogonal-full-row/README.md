# Christian–Shader / Johnston: ternary orthogonal full-row orders

**Status: original necessity question previously resolved (negative).** A102 found and independently checked Rybin Dmitry's September 9 public order-30 counterexample; A51's December 14 structured construction is mathematically valid but independently rediscovers the already-solved original. No candidate or verified original count. Separate sufficiency question (existence at every order divisible by four) remains unresolved here.

**Original:** Christian & Shader, EJC 11 (2004) #N1, p. 2, [DOI 10.37236/1842](https://doi.org/10.37236/1842), second question; [MO 446995](https://mathoverflow.net/questions/446995/orthogonal-vectors-with-entries-from-1-0-1) is the same necessity question. Positive order n, n-by-n ternary matrix, all rows nonzero and mutually orthogonal, at least one full row. Must n be 1, 2 or divisible by 4?

**Prior solution:** [Rybin Dmitry, MO answer 515074](https://mathoverflow.net/questions/446995/orthogonal-vectors-with-entries-from-1-0-1/515074), September 9, 2026. Transpose of displayed matrix has full all-one row and row Gram diagonal (30,30,12 ×10,20 ×18); [copyable public transpose](https://mathoverflow.net/questions/446995/orthogonal-vectors-with-entries-from-1-0-1?r=31). A102 independently computed every integer inner product. The 2004 exclusions imply 30 is minimal.

**Independent structured rediscovery (A51):** Two copies of the edge space of K6 and a Hadamard matrix of order 12 give a distinct explicitly specified order-30 witness with the same diagonal. A102 reconstructed the witness with exact hash match and all Gram checks. 

- [Proof and construction](proof-agent51.md), exact blob `c6cd7249dbc57e2bb9877da2db6d5f036fbabece`.
- [Literal matrix](matrix.txt), [exact Python checker](ternary30.py), [Lean formalization](Ternary30.lean), blob `0dff98a15cb583d772b94f91016f13a05019920f`.
- [A102 review, mathematical ACCEPT and prior-solution FAIL](prior-solution-review-agent102.md).
- Preserve all valid mathematical work; do not duplicate-count the 2004 question and MO restatement, or count rediscovery as original. No claim about ordinary Hadamard matrix orders.

## Companion results (Agent 51)
- The 2004 exclusions imply 30 is the smallest admissible order outside the usual Hadamard orders. [Projection-integrality and graph-classification proof](projection-classification-agent51.md) proves all orders 5p impossible for odd primes p, and 6p admissible iff p=5; in particular excludes 42. For fixed odd prime power m only finitely many distinct odd primes p can have mp or 2mp admissible. [Exact Python Petersen-vector enumeration](petersen_ternary.py) and [Lean arithmetic check](PetersenNorms.lean) support the proof. Companion independent review pending; no additional original-question count.
- [7p screening and equality graph reductions](seven-prime-screen-agent51.md): only seven residual primes p=11,13,17,19,23,37,47. For p=37,47 necessary two-valency graph parameters and rank parity conditions are explicit. [Agent 43's corrected incidence/spectral reduction](im-results/extremal-prime-incidence-agent43.md) derives an adjacency-dependent Gram identity for p=37 and a constant-intersection Gram identity for p=47. It excludes only the all-high p=47 boundary; p=37, p=47 with fewer high vertices, and the original sufficiency question remain open.
