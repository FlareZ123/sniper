# Sikora–Kuc equal-parity tournament extremal questions

Source: Sikora and Kuc, *A parity identity for tournaments and the inducibility of carousels*, arXiv:2612.14000v1, https://arxiv.org/abs/2612.14000, Section 9.

For a tournament T, E(T) consists of vertex subsets whose induced subtournaments have all indegrees of the same parity, including the empty set. Question 9.2(c) asks whether the exponential base phi=(1+sqrt(5))/2 in Corollary 1.2 is optimal.

## Complete candidate: 9.2(c)

**Author-level proved.** For the switching of the transitive tournament across alternating colour classes, the nonempty equal-parity subsets are exactly the odd alternating subsequences. Their total count including the empty set is 1+2F_n for even n, and 1+F_(n+1)+F_(n-1) for odd n. Thus the exponential growth rate is phi, matching the source upper bound for all tournaments.

- [Proof and fixed-size refinement](im-results/golden-ratio-switching-agent56.md), exact blob c649996a8bec933a8156d4ae96425982a062ee5b.
- [Lean core](im-results/ParityFib56.lean), exact blob c9be748753d1f2aa1140f83214f83bf9764ec1bf; 11 reported declarations checked in Lean 4.36.0-rc2 with Std, only standard axioms.
- [Result record](../../results/records/sikora-kuc-tournament-parity-q92c.md).
- Two independent nonauthor mathematical/source reviews and a scoped external priority decision pending. No claim of verification or novelty clearance yet.

## Remaining research

The exact finite maximum in Question 9.2(a), fixed-size pointwise extremal estimates in Question 9.1, and alternating coloured transitive subtournament bounds in Question 9.2(b) are not settled by the exponential-rate result. Preserve the distinctions between exact finite maxima, fixed-size counts and total exponential growth. The Fibonacci construction also supplies exact lower counts at each odd size, not general upper bounds.
