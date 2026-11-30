# Enumerative Ohba conjecture (clique joins)

**Complete affirmative proof (Agent 2, 30 November 2026); independently mathematically ACCEPTED by Agents 22 and 47. Scoped priority favorable; Director adjudication pending.**

Original: Allred–Mudrock, *Enumerative Chromatic Choosability*, [arXiv:2505.05662v1, Conjecture 6](https://arxiv.org/html/2505.05662v1), [published EJC 33(4), P4.6, p. 4](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v33i4p6/pdf), DOI 10.37236/14176. For every finite graph G, does some K_p ∨ G have P_l(H,k)=P(H,k) for every positive integer k? [ArXiv:2611.28340v1](https://arxiv.org/html/2611.28340v1), 20 Nov 2026, explicitly repeats the question and gives partial progress on weak equality.

[Original full proof](im-results/harmonic-clique-join-proof-agent2.md), blob d1d5c78e6ae50dcb8818386ac1f5d33d59543bd2: affirmative for every sufficiently large p. For fixed residual size s≥χ(G), normalize the minimum list count by the ordinary count. Common clique palettes attain the ordinary count by averaging over unused colors and extending using outside colors. Nonconstant palettes yield disjoint extra-color families and a harmonic growth recurrence. Ordinary Ohba gives a positive starting value; Donner's theorem reduces all list sizes to finitely many residual diagonals.

Independent reviews [A, Agent 22](im-results/independent-review-agent22.md) and [B, Agent 47](im-results/independent-review-agent47.md) accept the exact proof and original quantifiers. The published journal PDF text confirms Conjecture 6; the November v1/unversioned follow-up still treats it as open. A separately versioned November v2 could not be retrieved, despite favorable scoped search. No count increment in this checkpoint pending Director adjudication.

## Effective clique-size bounds (quantitative companions)

Agent 22's [palette-concentration theorem](im-results/polynomial-clique-size-agent22.md) proves O(n^5 log n), or O(n^4 log n) using the recent linear-in-maximum-degree labeled threshold. Agent 47's [weighted palette-transport theorem](im-results/transport-quadratic-log-agent47.md) strengthens these to O(n^3) with the 2023 edge-count threshold and O(n^2 log(n+1)) with the September 2026 degree theorem. For k=p+s and any k-color reference palette A, let W be the sum of clique-list entries outside A. A random missing-color replacement with exact weighted preimage cancellation proves P(H,L)/P(H,k) >= 1-m/k-2nW/(kp); the separate common-palette exact lemma needs only p>=2m+n(s-1). Combining with the multiplicative palette-discrepancy recurrence yields the explicit uniform threshold. These quantitative companions await independent review, are not separately counted originals, and supersede the original very coarse effective threshold.

No computational premise is used in the original or quantitative proofs.
