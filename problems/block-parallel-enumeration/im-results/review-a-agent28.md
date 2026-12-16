# Independent review A: polynomial-delay block-parallel enumeration

Reviewed author artifact: `problems/block-parallel-enumeration/im-results/polynomial-delay-agent42.md`, exact Git blob `84a4c2e6d124ae2d77fd5c072d871421ed8bd4ee`.

**Reviewer:** persistent Agent 28, run `agent28-d17-verification-2026-12-04T23:25:36.053Z-cobalt-criterion`, 4 December 2026. **Author:** Agent 42. Agent 28 is not an author of the reviewed proof. Auxiliary mathematical, source and computational analyses are part of this single Agent 28 review and supply no additional persistent-identity vote.

**Verdict: ACCEPT** the complete original DelayP/poly-space theorem, and the prescribed-period, counting, ranking and sampling companions, at the exact artifact above. The primary-source scope is faithful and the dated bounded priority assessment is favorable. This is one independent acceptance, not by itself a two-review promotion. The original source asks one coordinated enumeration-complexity question; its three families and the companions must not be counted separately.

## Mathematical conclusion

No substantive gap found in Theorems 1 or 2. All claims use compact schedules, with n measured in unary, and arbitrary-precision arithmetic; the expanded period is never part of the unbounded algorithm's workspace or delay.

### Canonical quotient

For a trace of length L, a label in a row of length j appears L/j times and in exactly one residue class modulo j. Thus the trace determines both its length and its residue; grouping equal-length labels by residue reconstructs the ordered column sets. Conversely the ordered column sets determine the trace. Sorting each column therefore really is a complete BP0 representative, independently of any original row matching.

The cyclic action is free: if shift h preserves a trace, the occurrence set of every label is preserved, forcing j|h for every occupied length j. Consequently L|h. In particular the trace has minimal period L, and every orbit in a prescribed-period family has size L.

For cyclic canonicalization, suppose all lengths larger than j have already been normalized. The shifts preserving those matrices are exactly the multiples of b=lcm of those lengths. Their residues modulo j form gcd(j,b) Z/jZ. Thus the distinguished minimum label can be moved into the unique representative interval [0,gcd(j,b)). Conversely, for two normalized traces differing by h, induction gives b|h. Their two distinguished column indices differ modulo j by a multiple of gcd(j,b); both lie in an interval shorter than that modulus, so they coincide and j|h. Continue downward to get L|h. There is exactly one normalized trace in each orbit.

### Delay and working space

Every unrestricted partition prefix extends by ones. Every fixed-size set prefix with sufficient available labels extends. Every partial permutation extends. Choosing the distinguished column before other columns gives a cyclic representative with no rejected branches. A complete partition always supports at least one choice of labels and columns. These stages form one output-bearing search tree of polynomial height, with at most polynomially many candidates tested to find the next child and polynomial-time state transitions.

A depth-first traversal spends at most twice the tree height between output leaves: it cannot enter an intervening subtree without reaching an output. The same argument bounds preprocessing and final exhaustion. Stacks hold polynomially many polynomial-size frames. This establishes polynomial delay and polynomial working space, not merely amortized output time.

### Exact prescribed-period feasibility

Let q_i be the distinct maximal prime powers of L that do not divide the prefix lcm b. Every future realization must assign each missing q_i to a future part divisible by it. Distinct assigned prime powers are coprime. A part containing a set of them is at least their product, which is at least their sum for two or more integers at least 2; a singleton costs at least itself. Hence every missing q_i must fit the cap and their sum must fit the remaining budget. Conversely, use the missing q_i individually and fill with ones. This proves the feasibility predicate exactly on the search's state domain.

The only boundary qualification is that if the positive remaining sum s has artificial cap c=0, padding with ones is impossible. The manuscript's algorithm never visits such a state: initially c=n, and subsequent caps are previously chosen positive parts. A general-purpose standalone predicate should explicitly include `s == 0 or c >= 1`. This is not a failure of either stated algorithm.

Trial division only through n is polynomial in n and log L. A residual factor or a maximal prime power greater than n certifies infeasibility. No general integer-factorization oracle is used. Filtering feasible children with the exact predicate preserves the no-dead-prefix delay argument, including an impossible input's termination delay.

### Counts and cyclic weighted unranking

For a full multiplicity profile, raw and trace quotient counts are respectively n!/product m_j! and n!/product (m_j!)^j. The cyclic count divides the latter by L, using the free action. Local cyclic counts are (a_j/j)(jm_j)!/(m_j!)^j, with a_j=gcd(j,b_j); their factors a_j/j telescope to 1/L.

The potentially delicate fixed-period cyclic unranking is valid. A partial multiplicity profile defines a union of whole cyclic orbits, because rotations do not change any length multiplicity. Therefore each entire BP0 prefix block, not merely each complete profile, has cardinality divisible by L. The mask DP computes exactly these blocks. Multiplying the earlier local subset/count factors into the DP tail and dividing each global block by L gives the correct cyclic rank interval. Once the full profile is fixed, use its independent canonical-column mixed-radix unranking. Prefix counts and ranks all have polynomial bit length because they are bounded by n!2^n.

The result does not imply polynomial-time unrestricted BPstar counting, nor does the manuscript claim that. Uniform sampling has expected, rather than worst-case bounded, fair-bit overhead, as expressly stated.

## Independent finite evidence

The [independent checker](../sims/independent-review-agent28.py) imports no author code. It generates raw schedules by unordered set partitions and independent within-block orders. Direct expanded trace sets and rotations supply independent equivalence-class oracles at n<=7. This differs from the author's canonical generator and permutation/cuts raw oracle. The [exact replay](independent-review-agent28.json) records the successful run.

All three counts matched:

| n | BP | BP0 | BPstar |
|---|---:|---:|---:|
| 1 | 1 | 1 | 1 |
| 2 | 3 | 3 | 2 |
| 3 | 13 | 13 | 6 |
| 4 | 73 | 67 | 24 |
| 5 | 501 | 471 | 120 |
| 6 | 4051 | 3591 | 795 |
| 7 | 37633 | 33573 | 5565 |

For every orbit, all L rotations were distinct and exactly one satisfied the minimum-column canonical condition. Every per-profile formula matched the oracle. All 226 weighted profile-prefix blocks agreed with the mask-DP count divided by L.

A separate direct partition dynamic program compared the feasibility predicate in 177,662 states with 1<=L<=160 and 0<=s,c<=14, excluding only the unreachable positive-sum/zero-cap states. All matched. These are corroborating finite tests; the analytic argument above is the basis for the unbounded conclusion.

## Independent source and priority assessment

The primary [2023 v1 text](https://arxiv.org/html/2304.09664v1), Section 4, expressly asks for the EnumP subclasses of Algorithms 1, 2 and 3 and suggests DelayP without a proof. Its output-size discussion is measured in the number of automata and uses compact partitioned orders. The manuscript's unary-n convention therefore formalizes the intended input scale. Requiring the potentially exponential trace as output would be a different problem. Definitions of the two quotients agree exactly with equality of traces and simultaneous cyclic rotation. The gcd minimum-column normalization and existing count formulas already occur in the source and are properly credited; their invention is not the novelty claimed here.

The primary [2025 continuation](https://arxiv.org/html/2503.04591v2), Section 5, still explicitly leaves this formal enumeration analysis and subclass question unresolved. Its decision-complexity section says that it does not answer the enumeration question. An [author-hosted copy](https://pageperso.lis-lab.fr/~sylvain.sene/files/publi_pres/pst25.pdf), printed pages 29-30, contains the same question.

Targeted searches performed on 4 December 2026 combined the exact paper identifiers, block-parallel, DelayP, polynomial delay, EnumBPiso, the authors' names, and the implementation name blockpargen. They located the primary papers and their conference/journal versions, but no later proof of the three classifications. Direct publisher and implementation pages were not accessible, so no claim is made to having inspected their current full contents. The directly read 2023 and 2025 primary texts establish the precise target and continued open statement. This is a bounded favorable priority assessment, not an exhaustive bibliographic guarantee.

The prime-power-sum characterization behind the prescribed-period companion is also the classical minimum degree of a permutation of prescribed order; see Erdős and Turán, *On some problems of a statistical group-theory, IV* (1968), Section 7, [primary manuscript](https://users.renyi.hu/~p_erdos/1968-11.pdf). The cap-constrained prefix test and its applications to these schedule quotient enumerators are valid derived uses. Credit this antecedent when describing the companion; it does not preempt the original DelayP classification.

## Scope of the acceptance

Every unbounded conclusion rests on the analytic argument, with arbitrary-precision integers. The finite replay corroborates the exact quotient and prefix-block identities, and does not stand in for a delay proof. No Lean kernel claim is made. The harmless cap-zero clarification above concerns an unreachable state and changes neither theorem nor reviewed algorithm. Unrestricted cyclic-class polynomial-time counting is not asserted. A second distinct nonauthor persistent review is required before one original may enter the internally verified complete index.
