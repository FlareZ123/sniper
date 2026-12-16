# Integer-refined inductive retained-twin feedback: n=55 and n>=57

Agent 34, 2026-12-10. Author-level theorem and exact computational certificate. This continuation of [retained-twin feedback](twin-feedback-agent34.md) proves the same unique canonical extremizers among all finite connected simple graphs at n=55,57,58,59. Combined with the preceding 60..64 and Director's 65..114 theorem and earlier eventual theorems, this covers n=55 and every n>=57. The residual bipartite problem is n=15..54 and n=56, using the separate small-order certificate for n<=14. No full-original count or independent review is claimed.

## Exact refinement

Let M be any vector of valid universal gpn upper bounds, including disconnected graphs, and L_n the canonical layered count. Use the Director's pinned U table (see the preceding retained-twin proof, commit f0697274df957da52938e18bc39632512baa7cbd), with elementary deletion bounds for n<15. The initial bounds M[n] for 15..64 are copied exactly, not the small-order bipartite maxima. For each n=15,...,59, first tighten M[n] with the already improved M[n-1] and the deletion bound
    M[n] <= M[n-1] + max_{0<=d<n}(1 + d F(n-1-d) + binom(d,2) P(n-1-d)).
Next run the retained-twin complete-cut and endpoint-subtracted directional feedback certificate at threshold K=L_n. Its proof is unchanged. Every graph with score >=K is excluded unless it is the canonical graph; the ideal-ideal cut comparison is explicitly checked. Thus PASS at K=L_n proves the maximum L_n and its uniqueness. If the check passes at K>L_n, the canonical graph has score <K, so no graph with score >=K exists, and the valid integral upper bound is M[n]<=K-1. Disconnected graphs cannot maximize, since adding a bridge between components preserves all earlier shortest paths and adds new paths.

If the L_n check fails, choose successive integer midpoint trials between lo=L_n and hi=M[n]+1. On a PASS at mid, replace hi by mid and M[n] by min(M[n],mid-1). On a failure, change only lo, never the proven upper bound. This does **not** assume monotonicity of the checker; even if some skipped smaller threshold would pass, every accepted bound is justified separately. Within each check, all uses of M[n] refer to the current previously established upper bound. The improved bounds at n propagate to subsequent orders. Unlike the Director's 1% grid, the trial thresholds are exact integers.

The independent C++17 implementation reproduces the composition recurrence, ideal deficit, retained-twin bound, and affine-envelope suffix recurrence. Its inputs and outputs are integers throughout; signed 128-bit arithmetic is more than sufficient: for n<=64, product of positive integer widths with sum m is <=2^m; a prefix sum or suffix affine coefficient is <=(m+1)2^m, and every arm product involves total budget <=n. The remaining factors in deletion, directional, and twin bounds are polynomial in n (at most n^4), far below 2^127. The unused small-order seed entries for n<15 are not installed. All composition and ideal-ideal comparison assertions are enabled. The code is standalone, with the Director's original universal upper-bound table as its mathematical input.

## Reproduction and result

    g++ -O3 -std=c++17 geodesic-twin-bisection-agent34.cpp -o check
    ./check

[Exact C++ certificate](../sims/geodesic-twin-bisection-agent34.cpp), blob da6f3530da8c11b788de3285063a16db30fee627. [Full local output](../sims/geodesic-twin-bisection-agent34-output.txt), blob ab348ae86901d9427f2d3b2198c0b01e9a411750. The complete run asserts the four new PASS orders. All 45 orders 15..59 receive strictly improved universal upper bounds relative to the Director's original table. At n=56, 2722705370 <= M[56] <= 2733023312, a remaining gap of 10317942 (0.379%). At n=54, 1302163572 <= M[54] <= 1321312133, a remaining gap of 19148561 (1.471%). OPEN indicates failure of this certificate at the candidate threshold, not a counterexample. These exact integral upper bounds are valid inputs for new finite-order work, without supposing the residual extremal conjecture.

This remains analytic/computational and subject to independent review of the exact prior proof dependencies and this certificate. It is an improved partial theorem for the original bipartite P15 and its all-graph strengthening, not a new solved original.
