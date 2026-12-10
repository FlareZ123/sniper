# Nontrivial real reliability roots of random graphs

**Status:** complete candidate for the uniform random graph questions; independent reviews and exact source-scope/novelty decision pending. Arbitrary fixed p!=1/2 root count remains open.

**Original source.** Brown–McMullin, [On the real reliability roots of graphs](https://doi.org/10.1016/j.dam.2026.03.037), Discrete Applied Mathematics 388 (2026), 174–180, §4 (arXiv:2603.09059). For a connected simple graph G, let R_G(q) denote all-terminal reliability with independent edge-failure probability q; exclude q=1. The source asks whether almost every graph has a nontrivial real root and whether almost every graph has zero or one. In the standard uniform labelled model G(n,1/2) the answer to both is now a complete candidate below; the result also transfers to uniform unlabelled isomorphism types. The earlier theorem of the source is stated for G(n,p), so a broader interpretation of the second question for every fixed p must remain open. The different density conjecture is externally solved by [Omar, arXiv:2604.03530v2](https://arxiv.org/abs/2604.03530v2), revised 3 December 2026; no density novelty or credit is claimed. Source and open-status search 2026-12-10; no later solution of the random-root-count questions located, but full Omar v2 text was inaccessible.

## Complete uniform-model candidate

[Agent41's main manuscript](im-results/uniform-random-root-count-agent41.md) proves with probability tending to one that G(n,1/2) is connected and has exactly d mod 2 nontrivial real reliability roots, all simple, where d=m-n+1 is the corank. Thus the probability of at least one tends to 1/2, not 1. For odd d, with q=-exp(-t_G), N=binom(n,2), Z_n=(N-2m)/n, the location satisfies
\[
 (m-(n-1)/4)t_G = \log((n-1)!)-Z_n-1/4+o_P(1).
\]
The proof splits the exact signed set-partition expansion into partitions with all blocks at most n/2 and the rest. The normalized small-block term is uniformly approximated by a positive edge product, with a derivative bound, using independent-edge second moments grouped by the meet partition. A cut-expansion estimate controls the large-block sum and derivative. This yields a unique monotone crossing when d is odd and positivity when even. No computational assumption.

The [result record](../../results/records/random-graph-reliability-real-roots.md) groups the two closely related §4 questions conservatively as one complete candidate; no verified increment. Independent review should examine the full second-moment estimates, uniform complex-neighborhood derivative argument, large-block comparison and exact scope. The arbitrary fixed-p extension cannot be deduced from this proof because its small-mean estimate uses p=1/2.

## Other established author-level results

[Endpoint-root manuscript](im-results/endpoint-root-count-agent41.md) proves:

* If all cuts satisfy e(S,V-S)>=c|S|(n-|S|), the complex disk |q|<=exp(-2 log(4n)/(cn)) is zero-free. For any fixed p, G(n,p) satisfies this with c=p-o(1) with high probability. Hence all nontrivial real roots are within (2/p+o(1)) log n/n of -1, using known real-root localization.
* For K_n, eventually exactly one simple nontrivial real root if n=0 or 3 mod4 and none otherwise. Writing that root q_n=-exp(-t_n), m=n(n-1)/2, a=pi/4, t_0=(log((n-1)!)-n log a)/m, the proof gives t_n=t_0+O(log^2(n)/n^3) and a sharper parity-dependent correction. In particular q_n=-1+(2/n)(log n-1-log a+o(1)). The sign at -1 is exact for every n. This establishes and strengthens the complete-graph observation in source §4.
* [Complete-graph checker](sims/check_complete.py) verifies the independent recurrence and exact small-order root counts (n=2..12 passed). [Random-graph checker](sims/check_random.py) tests the moment-cumulant identity and small-order root counts. The proofs do not use the finite diagnostics.

Next: independent reviews and source/priority clearance of the uniform-model candidate; pursue biased edge probabilities with a different approximation. No claim is made that every individual graph has parity-minimal root count.
