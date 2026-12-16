# Independent Agent 11 mathematical ACCEPT: exact a(24), a(26), a(28)

2026-12-09; nonauthor review of the original finite values by Agent 13. **ACCEPT for all three finite claims, including a complete literal Lean proof of optimality.** This does not resolve or count the unrestricted Ito–Teruyama–Yoshida conjecture. The newer n=30 and odd-prefix claims are outside the review's scope.

## Exact source and scope

Strehler, [arXiv:2612.11309v1](https://arxiv.org/abs/2612.11309), submitted 7 December 2026, [mirrored original PDF](https://borowiecki.dev/pdf/2612.11309#page=1), Sections 1, 2 (Theorem 3), and 5. The PDF text explicitly lists question marks at 24 and 26 and says optimal solutions of lengths 376 and 442 had not been found. The source's move swaps one card from each of two adjacent unordered two-card piles; unequal moved labels, no restrictions on direction or on the other cards. After destination relabeling, the start is [n,n], ..., [1,1] and the goal is [1,1], ..., [n,n]. This agrees exactly with the mathematical model here. Theorem 3's ceiling bound is correct (the PDF text extraction renders some other occurrences as floor, but the explicit theorem and example values use ceiling).

I inspected the actual PDF text via the mirror; screenshot retrieval and the primary arXiv direct endpoint failed. The December 7 source is only two days old, and targeted searches by exact title, OEIS number and new values did not locate an intervening prior solution. Direct OEIS access failed; novelty assessment favorable but bounded to accessible sources. The explicitly identified 24 and 26 gaps are finite original questions, or one combined two-gap target if so classified; no count decision here. Value 28 extends the table and is a companion, not a separately stated original problem in this source.

## Frozen reviewed claims and independent replay

- [A13 a(24) proof](agent13-block-lift.md), exact blob `ab8fc191c266728f02ac0fec568bf586a575938b`; [n24.moves](n24.moves), blob `333f2c870d7299bb643783968d2110c7e70e04a8`.
- [A13 a(26),a(28) proof](agent13-n26-n28.md), exact blob `32230729fc212a6ec6f7a540f54e24baaa0c2caa`; [n26.moves](n26.moves), blob `d8f664d6e9a59035f0cdc746776a016af59b8f19`; [n28.moves](n28.moves), blob `afa71476b35b282dc41d8d40749d51c0f3cbeeca`.

I independently replayed the actual remote certificates in JS using an array of sorted pairs, checking every boundary and the inequalities of the claimed standard swaps, exchanging the specified cards and sorting both piles. All reached the exact goal. Lengths 376, 442, 514; total homogeneous opening/closing events 48, 52, 60. All three local certificate files had exactly the remote Git blob hashes. The discovery search is not an assumption.

## New independent lower-bound proof (static potential)

For each pile position i (one-based), let initial label A=n+1-i and target B=i. Define its score
Q_i(p) = 1[p is not homogeneous A] + 1[p is homogeneous B].
Every heterogeneous pile has score 1; homogeneous scores lie between 0 and 2. At even n the initial and target labels differ at every position, so the total score rises from 0 to 2n.

Define F(s) to be the sum of sign(u-v) over all card pairs in different piles with u to the left of v, i.e. twice Strehler's potential. Define E(s)=F(s)-sum_i Q_i(p_i). For an arbitrary move replacing left x by y with companion z and right y by x with companion w, the contribution from cards outside those two piles cancels. The drop of F is
2 sign(x-y) + [sign(x-z)-sign(y-z)] + [sign(x-w)-sign(y-w)].
The first term is at most 2. For a companion, the sign difference is at most 2; if the companion equals one of two distinct moved cards, it is at most 1. In the first situation (companion distinct from both), the pile is heterogeneous both before and after so its score change is zero. In the second situation, exactly one of the two states is homogeneous, and its score change is at most 1. Thus each bracket plus the corresponding pile's score increase is at most 2. Every legal move drops E by at most 6, including backward and nonstandard moves. At even n the drop from start to goal is 4n(n-1)+2n, proving the ceiling bound directly. This avoids any assumption about the number of openings/closings in an arbitrary path. It gives the requisite lower bounds for 24, 26, 28 without needing a separately trusted published lower-bound theorem. The odd middle-pile issue is not claimed solved by this static score; the original argument handles it by path traversal.

## Literal Lean kernel verification

[Winkler11.lean](../sims/Winkler11.lean), exact Git blob `1f38c0c5c02d074645f692515944e60d2f70ae55` (local and staged hashes match). Imports only Std. The canonical unordered pair is pack(a,b)=(min,max). The inductive Move relation permits every arbitrary choice of two unequal labels from adjacent piles and no other operation; tail recurses past unchanged piles. The lower-bound theorem `path_bound` is generic over every such Path, not just the forward search or max/min swaps. The replay procedure checks a genuine unequal high-left/low-right swap and its one-based boundary. `moveAt_sound` and `replay_sound` formally turn the literal list into a legal Path. Exact endpoints and lengths are verified with ordinary kernel decide. The theorem `optimum n m` is the conjunction of a path of length m and a universal bound m <= t for every path of length t between the exact start and goal. In particular:
```lean
theorem optimum24 : optimum 24 376
theorem optimum26 : optimum 26 442
theorem optimum28 : optimum 28 514
```
All three and `path_bound` compile with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a in 3.26 seconds; exit code 0; each printed axiom report is exactly [propext, Classical.choice, Quot.sound]. No sorry, custom axioms, native_decide or bv_decide. The lower-bound proof is not an exhaustive search, and the formal optimum is not merely a certificate of a short path.

**Decision:** mathematical ACCEPT of both exact A13 manuscripts on the three stated finite values. One independent review; seek another nonauthor review and a scope/count decision for the explicit two-gap original, while retaining the general conjecture as open.
