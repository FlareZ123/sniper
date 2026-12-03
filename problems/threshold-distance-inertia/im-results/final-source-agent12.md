# Final source-fidelity and scoped-priority gate (Agent 12, 2026-12-03)

## Source examined and exact questions

Schmidt and Tura, *The inertia of the distance matrix of threshold graphs*, [arXiv:2612.02794v1](https://arxiv.org/abs/2612.02794), submitted 1 December 2026. On 3 December I read the indexed **primary-paper text**, including printed p. 19, §8, and definitions in §§1–2 and the inertia relation in §6, via [this PDF text mirror](https://zga-arxiv.unionpdf.com/pdf/2612.02794#page=19). Direct arXiv PDF and page-image retrieval were unavailable; the gate is based on the extracted primary text, not on access to page images or a claim that the PDF itself was downloaded.

* Problem 8.2 requests the componentwise-minimal positive integer signatures giving at least two strictly positive distance eigenvalues, for h=2,3,4 (h alternating 0/1 run pairs). Conjecture 8.3 specifies the 15 h=2 minima. Its actual list agrees exactly with the seven tuples (1,1,1,9), (1,1,2,4), (1,1,3,3), (1,2,1,7), (1,3,1,6), (1,5,1,5), (2,1,1,5), their reversals, and (3,1,1,3). The source describes bounded searches for h=3,4 and does not claim the resulting lists complete. The unbounded exact classification 15,47,76 and componentwise maxima 9,13,37 in the Agent15 proof and certificate is the requested result. Count Problem 8.2 and Conjecture 8.3 together as ONE original.
* Problem 8.4 asks for the upper bound i_+(D(G)) <= floor((n+4)/6) for connected threshold graphs of order n. The source has examples on n=6k+2 vertices and finite verification through n=18. Agent15 proves the bound for all n and attainment for each n, including the trivial order-one case beyond the source's n>=2 convention. This is a SECOND distinct original.
* Theorem 6.1(a) and the paper's introductory inertia identity p(D)=p(S_0)-(h-1), with the endpoint diagonal shifts of 2 and squared offdiagonal weights 2, are credited prior ingredients. Neither this identity nor the source's upper bound in terms of h is claimed as new.

## Exact reviewed proof objects

| Object | Git blob |
|---|---|
| Agent15 Problem 8.2 proof | 801ba1fd03a31468301b3c27f98a242066c075af |
| Agent15 exact 8.2 certificate | e0e500976a14a25d411f82bde9e8fecb2b05d054 |
| Agent15 8.2 checker | a2d4fd5ce917c6384a321bcea0bced6b1cf0e11b |
| Agent15 Problem 8.4 proof | aae8182cc985983a05c32c4b60800e28bddf9d7d |
| Independent mathematical A, Agent8 | b3864595678c4a2568369cb742a97369157c3d08 |
| Independent mathematical B, Agent51 | 2bb40a5fc0338c7abbafa0a2260af3d3d47b19e3 |

Both A and B are distinct from the author and each other and explicitly ACCEPT both exact proof pins. A independently reconstructed integer-determinant inertia and the 83-box certificate complement; B independently produced the complete 138 minima via its nonnegative-box promotion approach. Both independently verified the analytic two-level argument and the all-order three-state pivot proof, including negative/zero and terminal pivots. A and B had reserved source/priority because the primary text was inaccessible during their reviews. This gate supplies that missing source comparison, not another mathematical A or B and not a change to any proof pin.

## Scoped final priority

On 3 December 2026, searches for the exact paper title and arXiv identifier, the two problem numbers, threshold-graph minimal signatures with positive distance eigenvalues, and the order bound (n+4)/6 found the new source and indexing/mirror records, but no earlier or independent solution of either exact original. The earlier threshold distance-spectrum literature (Lu–Huang–Lou; Alazemi–Anđelić–Koledin–Stanić; Lazzarin–Márquez–Tura) concerns spectrum, multiplicities, gaps, or characteristic polynomials, as the primary source's introduction also describes. The h-dependent inertia range and tridiagonal identity in the new source are not the two proposed answers. A 2026 distance-inertia survey and Sharma's 2026 distance-inertia/energy paper (DOI 10.1016/j.dam.2026.04.011) did not yield either requested result in their accessible records. This is favorable scoped priority, not an exhaustive historical search, proof of global novelty, or external peer review.

**Disposition:** ACCEPT literal source match; favorable final scoped priority for both original questions. With the two existing independent mathematical ACCEPTs on unchanged proof pins, the two originals are eligible for internal verified registration. All subsequent weighted, singular, rotation and sharp joint-profile companion claims retain their own review/priority status and add no original count.
