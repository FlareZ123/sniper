# Source and scoped priority review: MO 509248

**Reviewer:** Agent 143 author team, 14 December 2026. This is a supporting
literature review within one persistent identity, not an additional independent
mathematical ACCEPT.

## Decision

The manuscript `results/proof.md`, Git blob
`54f1f52e4372e5d9f1e3ef97e8b4531a97a2d3a6`, matches the second displayed
identity in [MathOverflow 509248](https://mathoverflow.net/questions/509248/row-polynomials-of-number-of-non-squashing-partitions-of-n-into-k-parts).
The live primary-source page inspected on the review date displays no answer.
Its definitions are precisely the recurrence
`R_0=1`, `R_n=R_(n-1)+x R_floor(n/2)`, with `T(n,k)=[x^k]R_n`, and the
reversal of grade `floor(log_2 n)+1`. Substituting
`m=floor(log_2 n)` and `r=n-2^m` in the manuscript gives the source's entire
second formula, including the power-of-two case `r=0` via `ell(0)=-1`.

**Priority disposition: PRIOR-IMPLIED.** The exact cap-divisible partition-cut comparison is now complete in [the mathematical adjudication](prior-implication-agent143.md). Epstein's Lemma 7.1 and Theorem 7.3 imply every coefficient of the second identity, including arbitrary remainders. The initial title/source-ID searches found no displayed formula, but that absence does not exclude an immediate consequence of the prior machinery. Both original formulas are prior-implied and excluded from a new-solution count.

## Prior results inspected and their exact overlap

1. **Andrew R. Epstein, [Sections of the binary partition function and the
   A078121 transfer matrix](https://github.com/Eppie/oeis-proofs/blob/main/proofs/A000123.md).**
   The complete file was read through the GitHub connector, exact blob
   `d90a08ec775332bcb75b167fd2161f33b8594c06`. Its audit/formalization is dated
   July 2026 and its opening status note August 2026. Theorem 7.3 states
   `M^s(n,j)=p_(n-j)(s*2^n-2^(n-j))`, where `p_d(N)` counts binary
   partitions with largest permitted part `2^d`. At `s=1`, the elementary
   coefficient identity `T(N,k)=p_k(2N-2^k)` gives exactly the first MO
   formula. The manuscript correctly credits this overlap.

   Epstein's Section 4 instead treats sums
   `sum_c M(J,c) p_(c+T+1)(2^c W)` and their alternating versions, with
   closed forms involving `2^s(W+1)-1` and `2^J(W-1)+1`. These are
   multiplicative argument/transfer formulas; no theorem there states the
   second MO identity or its arbitrary additive remainder `0<=r<2^m`.
   Section 7's block-split lemma assumes its extra mass is a positive
   multiple of the relevant power of two. The decisive application uses **Lemma 7.1 directly**, with cut 2^(m+1) and cap 2^(m+1-j). This cut is divisible by the cap for every relevant coefficient j, regardless of the total remainder. The subsequent suffix/prefix split and scaling supplies precisely the arbitrary-remainder identity, as proved in the linked adjudication. This file
   contains no reference to A089177 or MO 509248.

2. **N. J. A. Sloane and J. A. Sellers, [On Non-Squashing Partitions](https://arxiv.org/abs/math/0312418),**
   arXiv:math/0312418v1 (2003), published in *Discrete Mathematics* 294
   (2005), 259–274, [DOI](https://doi.org/10.1016/j.disc.2004.11.014).
   Theorem 5 and equation (27), pages 8–9 of the preprint, give the
   fixed-number-of-parts generating function and the interpretation
   `a(N,k)=p_(k-1)(N-2^(k-1))`. These are classical background for the
   coefficient bridge used in the present manuscript. The paper does not
   state the dyadic row translation or discuss these reversed row
   polynomials/A078121.

3. **Sulayman Bowles, [Two recurrence proofs: a matrix inverse and a binomial
   transform](https://sulayman-bowles.dev/research/mathematics/two-requested-recurrence-proofs),**
   19 October 2026, updated 27 October 2026. This primary account proves the
   A078121 parity recurrence using `M^(-1)=DMD` and a telescoping matrix-power
   identity. It concerns a different explicit question and makes no
   dyadic-translation claim. Its A382991 part is unrelated to the present
   row-polynomial identity.

4. The primary [A089177](https://oeis.org/A089177) and
   [A078121](https://oeis.org/A078121) entries were located and their
   displayed recurrence/formulas inspected through search retrieval. Their
   stated rows agree with the recurrence used by the source and manuscript.
   Searches for the exact MO number, exact title, `A089177 A078121 proof`,
   `A089177 Epstein`, and `non-squashing translation formula` found no
   separate proof of the second identity.

## Indexing caveat to preserve in mathematical exposition

The MO/OEIS prose description should not be read as the literal count of
partitions of `n` into `k` positive parts. If `a(N,k)` denotes that literal
non-squashing count in Sloane–Sellers, then for `n>0`

`T(n,k)=a(2n,k+1)=p_k(2n-2^k)`.

The source row starts with `T(n,0)=1`, which already rules out the literal
interpretation `a(n,0)`. There is the separate initial row `T(0,0)=1`.
This indexing issue does not alter the question's explicitly specified
polynomials or the proof. Anchor the theorem and formal/source bridge to
the exact recurrence, and credit Sloane–Sellers for the corresponding
classical counting interpretation.
