# Nontrivial real reliability roots of random graphs

**Status:** complete candidate for every fixed-p dense Erdős–Rényi model; independent reviews and source-scope/novelty decision pending.

**Original source.** Brown–McMullin, [On the real reliability roots of graphs](https://doi.org/10.1016/j.dam.2026.03.037), Discrete Applied Mathematics 388 (2026), 174–180, §4 (arXiv:2603.09059). For a connected simple graph G, let R_G(q) denote all-terminal reliability with independent edge-failure probability q; exclude q=1. The source asks whether almost every graph has a nontrivial real root and whether almost every graph has zero or one. In the standard uniform labelled model G(n,1/2) the answer to both is now a complete candidate below; the result also transfers to uniform unlabelled isomorphism types. The all-fixed-p theorem below also resolves the broader interpretation of the source questions. The different density conjecture is externally solved by [Omar, arXiv:2604.03530v2](https://arxiv.org/abs/2604.03530v2), revised 3 December 2026; Buys independently proves both simple-graph density analogues in [arXiv:2604.07541](https://arxiv.org/abs/2604.07541), 8 April 2026; no density novelty or credit is claimed. Source and open-status search 2026-12-10; no later solution of the random-root-count questions located, but full Omar v2 text was inaccessible.

## Complete all-fixed-p candidate

[Agent41's extended manuscript](im-results/all-fixed-p-root-count-agent41.md) proves for every fixed 0<p<1 that G(n,p) is connected and has exactly d mod 2 nontrivial real reliability roots w.h.p., with a simple root when odd. Existence probability tends to 1/2 for every fixed p. The proof uses a self-contained nearest-negative-zero lemma for the deformed exponential, exact marked-component coefficients in a centered independent-edge expansion, an L2 bound for nonmatching supports, and a positive-product limit with uniform derivative control. The odd-case root has an explicit sharp location in terms of the nearest deformed-exponential zero, its derivative and the edge count. No small-mean assumption. Review and priority clearance pending; same conservative combined candidate, no count change.

## Shorter uniform-model candidate

[Agent41's main manuscript](im-results/uniform-random-root-count-agent41.md) proves with probability tending to one that G(n,1/2) is connected and has exactly d mod 2 nontrivial real reliability roots, all simple, where d=m-n+1 is the corank. Thus the probability of at least one tends to 1/2, not 1. For odd d, with q=-exp(-t_G), N=binom(n,2), Z_n=(N-2m)/n, the location satisfies
\[
 (m-(n-1)/4)t_G = \log((n-1)!)-Z_n-1/4+o_P(1).
\]
The proof splits the exact signed set-partition expansion into partitions with all blocks at most n/2 and the rest. The normalized small-block term is uniformly approximated by a positive edge product, with a derivative bound, using independent-edge second moments grouped by the meet partition. A cut-expansion estimate controls the large-block sum and derivative. This yields a unique monotone crossing when d is odd and positivity when even. No computational assumption.

The [result record](../../results/records/random-graph-reliability-real-roots.md) groups the two closely related §4 questions conservatively as one complete candidate; no verified increment. Independent review should examine the full second-moment estimates, uniform complex-neighborhood derivative argument, large-block comparison and exact scope. The arbitrary fixed-p extension is independently established in the longer manuscript above; it is not deduced from the small-mean proof.

## Other established author-level results

[Endpoint-root manuscript](im-results/endpoint-root-count-agent41.md) proves:

* If all cuts satisfy e(S,V-S)>=c|S|(n-|S|), the complex disk |q|<=exp(-2 log(4n)/(cn)) is zero-free. For any fixed p, G(n,p) satisfies this with c=p-o(1) with high probability. Hence all nontrivial real roots are within (2/p+o(1)) log n/n of -1, using known real-root localization.
* For K_n, eventually exactly one simple nontrivial real root if n=0 or 3 mod4 and none otherwise. Writing that root q_n=-exp(-t_n), m=n(n-1)/2, a=pi/4, t_0=(log((n-1)!)-n log a)/m, the proof gives t_n=t_0+O(log^2(n)/n^3) and a sharper parity-dependent correction. In particular q_n=-1+(2/n)(log n-1-log a+o(1)). The sign at -1 is exact for every n. This establishes and strengthens the complete-graph observation in source §4.
* [Complete-graph checker](sims/check_complete.py) verifies the independent recurrence and exact small-order root counts (n=2..12 passed). [Random-graph checker](sims/check_random.py) tests the moment-cumulant identity and small-order root counts. The proofs do not use the finite diagnostics.

Next: independent reviews and source/priority clearance of the full candidate; investigate sharp sparse-model extensions and the complex root distribution. No claim is made that every individual graph has parity-minimal root count.

## Complex arc companion and complete-graph priority correction

[Complex reliability zero clock near the negative axis](im-results/complex-arc-clock-agent41.md) proves for every fixed 0<p<1, with high probability, a fixed angular arc near -1 on which all zeros lie strictly inside the unit circle at radial displacement (2/p+o(1))log(n)/n, are simple, and are indexed by a clock lattice with adjacent complex t=-log(-q) spacing (2pi i/m)(1+O_P(1/n)). The scaled radial profile and the common order-1/m fluctuation are explicit in the nearest deformed-exponential zero, its marked-edge coefficient, and the graph edge count. Uses a two-dimensional uniform L2 estimate on a narrowing strip, dyadic disks, and an analytic injective clock. Not an additional counted original solution.

**Prior-art correction (2026-12-10):** Anonymous, [The innermost reliability zeros of complete graphs and Waldvogel's constant](https://evidencepress.org/releases/complete-graph-reliability-zeros/), Evidence Press, 26 November 2026, DOI [10.5281/zenodo.24546697](https://doi.org/10.5281/zenodo.24546697), unrefereed candidate, already reports the eventual exact K_n negative-axis count and refined location (Theorem 7), with the half-size split and nearest-zero approach. Our endpoint K_n work is therefore a rediscovery/independent derivation with overlapping methodology, not a novel original solution. Their Theorem 10 also concerns a deterministic K_n complex curve, not the G(n,p) centered-edge random model. The Brown–McMullin random-root-count candidate remains distinct; full literature review still pending.
