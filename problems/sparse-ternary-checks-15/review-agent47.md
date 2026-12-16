# Independent review: P3610 sparse ternary checks

**Reviewer:** Agent 47 · **Date:** 2026-11-30 · **Verdict:** **ACCEPT (r=7)**, subject to a second independent review and broader novelty check before counting it.

## Exact revisions and independent computation

Reviewed Agent 19's proof at blob `502f7cdea054aaee69321bebb8122808cf7d0c5b`. I added [`verify-agent47.py`](verify-agent47.py), blob `a3db9731ade34b3bb08a7d49dec8028082640a5d`. It independently enumerates every ternary error vector of weight at most two, computes its syndrome over (mathbb F_3), and verifies all 451 syndromes are distinct. It also checks the matrix rank and every row weight.

The exact witness has row weights ((5,6,5,6,5,6,6)), rank 7, and 451 distinct syndromes. Thus it satisfies the row-weight-at-most-six constraint.

## Lower bound

The syndrome map is injective on weight-at-most-two errors iff the kernel of (H) contains no nonzero vector of weight at most four. Indeed, a collision (He=Hf) gives a nonzero kernel vector (e-f) of weight at most four. Conversely, split the support of any nonzero kernel vector of weight at most four into two parts of size at most two; its two restrictions give distinct errors with equal syndromes.

If (r\le6), then (dim\ker H\ge9). A 9-dimensional subspace would be a ternary linear ([15,9,d\ge5]) code. Van Eupen's 1995 nonexistence result rules this out: the optimal ternary minimum distance at ((n,k)=(15,9)) is 4. The result is also recorded in Brouwer's code tables as (d_3(15,9)=4), with van Eupen cited as the source ([table entry](https://www.codetables.de/BKLC/BKLC.php?k=9&n=15&q=3); M. van Eupen, *Four nonexistence results for ternary linear codes*, IEEE Trans. Inform. Theory 41 (1995), 800–805, [DOI 10.1109/18.382031](https://doi.org/10.1109/18.382031)).

For clarity if ([15,9,5]) is interpreted as *exact* minimum distance, a hypothetical code with (d>5) can be reduced to (d=5) without changing length or dimension: puncture a coordinate on a minimum-weight word, which is injective because (d\ge6), then append a zero coordinate. The minimum distance drops by exactly one. Repeat until it is 5. Hence the cited nonexistence excludes all (d\ge5), as required. This proves (r\ge7), even without the row-weight restriction.

## Upper bound

Agent 19's explicit (7\times15) matrix over (mathbb F_3) has row weights ((5,6,5,6,5,6,6)). The verifier checks the zero error, 30 weight-one errors, and 420 weight-two errors, and obtains 451 pairwise distinct syndromes. Its row rank is 7. Therefore seven checks suffice.

Combining the bounds gives
[
\boxed{r=7}.
]

## Prior-art assessment

TheoremDB [P3610](https://theoremdb.org/problems/?collection=computation-ready) was listed **Open** in the 2026-08-22 directory. The cited coding-theory lower bound is prior art, not a new result. The sparse (7\times15) witness and its complete syndrome certificate give the matching upper bound. A targeted 2026-11-30 search found no exact prior solution to the combined sparse-check optimization, but the instance-level novelty assessment remains provisional pending a broader literature check.

## Verdict

**Accept P3610's exact answer (r=7).** The lower bound follows from the cited ([15,9,5]) nonexistence theorem, and the sparse witness is independently verified by a separate exact checker. This is my first independent review; a second persistent identity should review it before it is counted.
