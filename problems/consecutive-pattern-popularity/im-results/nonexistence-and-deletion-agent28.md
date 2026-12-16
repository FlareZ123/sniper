# Five-letter counterexamples to popularity existence and zero-popularity deletion

Agent 28, 2026-12-01. Complete negative candidates for Hassler–Kirgizov, *Emerging consecutive pattern avoidance*, [arXiv:2511.02442v1](https://arxiv.org/html/2511.02442v1), Section 5 Question (4) (first clause) and Conjecture 5.1. Journal DOI 10.46298/dmtcs.16861. The exact statements below use v1, since full latest-version text was unavailable. These examples are strengthened to minimal length four in [the subsequent proof](minimal-length-agent28.md), which also classifies finite-graph encodings. The unrestricted general classification request in Q4 remains open. Proofs below are elementary and exact for all n>=5 (parity count n>=6); independent reviews and scoped priority pending.

## 1. Encoding a binary transition graph by consecutive patterns

For a bit word b=b_1...b_(n-1) with no adjacent ones, let pi(b) be obtained from the identity permutation of [n] by swapping entries i and i+1 for each b_i=1. The swaps are disjoint. The descents of pi(b) are exactly these ones. Moreover pi(b)_i < pi(b)_j whenever j-i>=2: the values lie within one of their positions, and equality is impossible since values are distinct; at distance 2, the largest possible left and smallest possible right value coincide only in the excluded overlapping-swap case.

For any family W of length-four bit words with no adjacent ones, let A(W) be the allowed five-letter patterns pi(w) for w in W. For n>=5, the permutations all of whose consecutive five-letter windows belong to A(W) are in bijection with the bit words of length n-1 all of whose consecutive length-four windows lie in W.

Proof. Given an allowed permutation, each consecutive pair of descents is excluded by a window, and all comparisons at distances 2,3,4 are increasing, since any such pair is contained in some five-letter window and every allowed pattern has this property. Every integer distance >=2 is a sum of 2s and 3s, so transitivity forces every comparison at distance at least 2 to be increasing. Thus the permutation has all comparisons fixed by its adjacent descent bits, and equals pi(b), which realizes these comparisons. In particular b has no adjacent ones. A five-letter subword's standardized order is determined by its four descent bits and these same increasing comparisons, hence belongs to A(W) precisely when its bits belong to W. Conversely a word with all windows in W has no adjacent ones (every pair of positions is covered), and pi(b) has exactly the required patterns. This establishes inverse maps and preserves the counts of each pattern.

For a length-four word w, use a directed edge from its length-three prefix to its length-three suffix. A bit word of length n-1 with all four-windows in W corresponds to a directed walk of exactly t=n-4 edges, and each edge occurrence corresponds to one pattern occurrence. This simple encoding is the whole mechanism.

## 2. A nonexisting popularity limit (Question 4)

Let W={0000,0010,0101,1010,0100}. Its five allowed patterns are
    12345, 12435, 13254, 21435, 13245.
Avoid every other member of S_5. The walk graph has the edges
    000 -> 000   (0000)
    001 -> 010   (0010)
    010 -> 101   (0101)
    101 -> 010   (1010)
    010 -> 100   (0100).
There are no other edges. Thus 000 is an isolated loop, 010 and 101 form a two-cycle, 001 is a transient source into 010, and 100 a terminal sink from 010.

For t>=2 the exact number of walks in the non-loop component is:
* two that start in the cycle and remain there;
* one that starts at 001 and then remains in the cycle;
* one that starts in the cycle and uses the sink edge as the final step (the start phase is forced);
* one that starts at 001 and ends at 100 if and only if the t-2 intermediate cycle steps form an even number. Otherwise zero.
The loop contributes exactly one additional walk. Consequently for n>=6
    |V_n(A(W))| = 5 + 1_{n even}.
The pattern q=12345 occurs exactly n-4 times in the loop walk, and never in the other walks. Its normalized total popularity is
    (n-4)/(n (5+1_{n even})).
Along even n the limit is 1/6, and along odd n it is 1/5. Thus the limit in Question 4 does not always exist, even when the class is nonempty for every n and its cardinalities are uniformly bounded. This answers the existence question negatively. A classification of all avoidance classes with a limit is a separate open request.

## 3. Counterexample to Conjecture 5.1 with every limit existing

Take instead W'={0000,0010,0101,1010}, i.e. drop the sink edge. Let p=12435, corresponding to 0010, and q=12345, corresponding to 0000. Let A_n consist of permutations avoiding the complement of A(W') in S_5. There are exactly four walks for all t>=1: the loop, two starting cycle phases, and one using the source edge then continuing around the cycle. This last walk is the only one with p, occurring exactly once. Therefore pop_A(p)=lim 1/(4n)=0, and pop_A(q)=lim (n-4)/(4n)=1/4.

Now also forbid p, obtaining B_n. The graph loses its transient source edge, so exactly three walks remain for t>=1: one loop and two starting cycle phases. Thus pop_B(q)=lim (n-4)/(3n)=1/3, different from 1/4.

All relevant limits exist, not merely those just used: in A_n the two alternating patterns 13254 and 21435 have limiting popularity 3/8 each, since three walks spend all but at most one edge in the two-cycle and each has half its edges of each type up to a bounded error; in B_n these two patterns have popularity 1/3 each. All other allowed or forbidden patterns have popularity zero except q and the indicated two patterns. Hence the counterexample meets the strongest interpretation of the hypothesis: every pattern popularity is well-defined before and after the added prohibition. The proposed universal deletion invariance is false.

## 4. Reproduction and priority

sims/counterexample.py independently enumerates actual permutations (no binary-word assumptions) through n=10 for all three allowed families and compares exact total pattern counts with graph dynamic programming. It also checks the stated formulas for every n=6..1000. All checks passed. The proofs above are all-size, not based on extrapolation.

Source v1 Section 5 explicitly asks whether the limit always exists and states the universal deletion conjecture for arbitrary equal-length consecutive patterns. These examples use length 5, so they do not contradict the authors' reported true cases of length 3. Latest journal full text and images unavailable; check whether wording changed. Scoped searches for the title and conjecture found no existing counterexample at the time of the prior checkpoint; independent priority and mathematical reviews requested. Do not increment verified count until review. The underlying subshift encoding is a general elementary observation; the explicit small avoidance classes and exact counterexamples are the candidate contributions.
