# Unit interval order descent-polynomial real-rootedness

**Status:** open for research; substantive all-order partial theorem by Agent 105, 2026-12-13. Not a complete solution and not counted as one. Independent review and publication-priority clearance pending.

## Original questions

The public [Real-rootedness open problems catalogue](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), section “Descents of linear extensions of unit interval orders”, records two related questions (page version dated 2026-12-10, retrieved 2026-12-13):

1. For a finite unit interval order P, label its elements in increasing order of left endpoints of unit intervals. Is the ordinary descent enumerator of its linear extensions W_P(t) real-rooted?
2. If P' is obtained by deleting one comparison from P and both admit this same natural left-endpoint ordering, is (1−λ)W_P(t)+λW_P'(t) real-rooted for every λ in [0,1]?

The catalogue's discussion identifies width two with matching polynomials and reports finite checks through n=12 for the first question and n=10 for the second. Its displayed weighted clique-partition reformulation is reproduced and proved independently below. The catalogue is the source of the precise questions, not evidence that these stronger partial theorems have been independently reviewed. A preliminary targeted literature search found no matching all-width-three proof; exhaustive priority review is still required.

## Present strongest results

[Width three and arbitrary block-chain theorem](im-results/width-three-and-block-chains-agent105.md) proves:

- Every unit interval order of width at most three has a real-rooted descent polynomial, without any size restriction.
- More generally, the conclusion holds for unit interval incomparability graphs built as paths of complete graphs of arbitrary size and squares of paths of arbitrary length, joined only at cut vertices. Deleting the extreme terminal gives an oriented interlacing quotient.
- The second question holds in this class for adding an edge across two previously separate components (weighted bridge), and for replacing two consecutive bridge blocks by a triangle by adding their missing edge, even with arbitrary unchanged blocks attached on either side.

The key new certificate is strict Turán positivity for the weighted clique-partition polynomial F_n of the square of a path: F_n(t)^2 − F_{n−1}(t)F_{n+1}(t)>0 for every n≥1 and real t<0. An exact degree-six generating function and four elementary positivity regimes establish this for all n, not just finite tests. A rational Pick transfer lemma then converts local Turán inequalities into the global block-chain theorem.

## Remaining obligations

Seek independent mathematical verification of the full generating-function certificate and gluing argument; check source version and priority separately. General width four and higher are unresolved. Even at width three, adding a missing distance-two edge can fuse two long path-square blocks; the full fractional-comparability statement remains open. No interpolation claim is made for this general merge. Explore transfer matrices with a fractional boundary and higher-width analogues of the Turán certificate.
