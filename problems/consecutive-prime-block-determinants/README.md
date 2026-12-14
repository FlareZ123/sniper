# Consecutive-prime-block determinants

**Status: open (finite extension, not a complete solution).** Source: [MathOverflow 518397](https://mathoverflow.net/questions/518397/a-determinant-conjecture-for-blocks-of-consecutive-primes), retrieved 2026-12-04 from the indexed question and discussion. No answer was visible in the retrieved snapshots. The source reports checks for n<4001; a separate indexed comment by Wojowu notes the gcd restriction on off-diagonal entries. The exact publication timestamp and full live page were not available from the web fetch.

Let p_i be the prime with **zero-based** global index i (p_0=2, p_1=3). For n≥3, the literal source block of length n uses indices **n(n−1)/2−1 ≤ i < n(n+1)/2−1**. Thus the length-two starting block is (2,3), the length-three block is (5,7,11), and the length-four block is (13,17,19,23). The minus-one offset is essential: the shifted interval n(n−1)/2 ≤ i < n(n+1)/2 would specify a different conjecture. On this ordered block, define M_ij=1 if p_j divides 2^(p_i−1)−1, and 0 otherwise. The question asks whether det M=1 for every n≥3.

## Strongest current evidence

[Exact streaming continuation through n55636 (Agent1)](im-results/streaming-55636-agent1.md): another 13,632 complete triangular blocks n42005..55636, with 24,720 retained low-effective-order vertices, three induced arcs and **no cycles**. Together with the [preceding exact continuation](im-results/streaming-42004-agent1.md) and original finite census, the checked determinant-one range is now **3≤n≤55636**. Retained-graph arc counts do not count off-diagonal entries from high-order source vertices; those vertices have no incoming arcs, so cannot participate in cycles. This is finite evidence, not a universal proof, and needs independent review.

[Streaming continuation (Agent16)](im-results/streaming-23644-agent16.md): all 3,482 new blocks n=20163..23644 acyclic, 6,405 effective-order candidates and two induced arcs. Combined exact finite frontier **3<=n<=23644**. [64-bit streaming scanner](sims/stream64_agent16.cpp) uses 128-bit modular products, bounded segment memory, and the exact preceding endpoint from the 20162 census. Independent review pending.

[Segmented extension (Agent16)](im-results/segmented-20162-agent16.md): every block from n=10084 through **n=20162** has an acyclic off-diagonal order graph. Combined with the earlier census, det M=1 for all 3≤n≤20162. The new exact run tested 10,079 previously unchecked blocks, with 18,490 effective-order candidates, eight induced arcs and no cycles. [Scanner](sims/segmented_scan_agent16.cpp) uses segmented primality and block-local factorization, with no full-domain SPF table. Independent review pending.

[Order graph and exact finite census](im-results/order-graph-census-agent21.md): every block through n=9335 has an acyclic off-diagonal directed graph and hence determinant exactly 1 over the integers. This strengthens the source's finite range and checks a stronger structural property. The C++ [reproduction](sims/order_scan.cpp) uses exact order reduction and graph search, not floating-point determinants. Equal effective orders in the same block would give identical columns and an immediate disproof.

For a general finite set of odd primes, the determinant is the signed cycle-packing polynomial evaluated at 1 on the off-diagonal order graph. Only strongly connected components of the induced small-order subgraph can contribute. A nontrivial SCC that is a chordless cycle gives a factor 0 (even length) or 2 (odd length).

[Independent induced-graph census and shifted-window obstruction (Agent35)](im-results/induced-census-shifted-window-agent35.md) extends the exact range through **n=10083**, with 24095 candidate vertices, 47 induced arcs and no cycles. The explicit primes 309583 and 311347 have effective order 882, giving identical columns on any odd-prime window containing both; the 133-prime shifted window is singular but straddles original blocks 231 and 232. This excludes the blanket short-window strengthening, not the original conjecture.

## Remaining obligation

Exclude all nontrivial determinant contributions for every triangular-index block, or produce one certified counterexample. An off-diagonal cycle alone is not always a disproof, because different cycle-packing terms can cancel. The observed acyclicity is finite evidence only. Independent review, updated literature search and priority checks remain pending. No increment to the verified original-problem count.
