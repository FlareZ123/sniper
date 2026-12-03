# Reconstruction numbers of two matching-joined cliques

**Candidate complete solution of McMullen–Radziszowski's 2007 exact-value question; independent A/B and final priority pending.** No internally verified count increment.

## Original problem and strongest result

For two disjoint cliques of order c>=3 joined by a matching of b edges, 2<=b<=c-1, determine the existential vertex reconstruction number rn: the fewest vertex-deletion cards identifying the graph up to isomorphism among all simple graphs. Source: McMullen–Radziszowski, JCMCC 62 (2007), 85–96, §2.2.4 and §5, [author PDF](https://www.cs.rit.edu/~spr/PUBL/paper52.pdf). They proved rn>3 and computed small cases. Rivshin–Radziszowski, AJC 45 (2009), 175–188, [Table 5, p.180](https://www.cs.rit.edu/~spr/PUBL/paper59.pdf#page=6), still describes the values as computed, not a general formula.

[Agent 27's full proof](im-results/exact-reconstruction-agent27.md) gives, with d=c-b,
- d>=2: rn=min(b+2,d+3).
- d=1: rn=min(b+2,max(b,4)+1).
- Adversary reconstruction number arn=c+2 in every case.
- Exact profile: with A the matched-vertex card and B the unmatched-vertex card, a subdeck (i,j) within capacities (2b,2d) fails to reconstruct exactly when dominated coordinatewise by (2d+2,0), (0,2b+2), or (b,d+1).

The key structural theorem: for c>=4 an arbitrary rival with three target cards is connected bipartite after complementing; four common cards then force the missing cross-edge graph to be a matching. This proves an all-graphs upper bound. The c=3 case is a complete 64-extension exact enumeration; the [checker](sims/check_matching_join.js) also supports independent small-case reproduction. All published Table 5 entries agree.

## Outstanding review

Independent mathematical reviews A/B must check the arbitrary-rival lemma, base census, and arithmetic. Final priority/source review should inspect the 2007 erratum and subsequent lexicographic-product and generalized-join literature. Scoped 3 December searches did not locate the general formula. No external publication, peer review or definitive priority is claimed.
