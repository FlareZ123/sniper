# Independent B review — block-parallel schedule enumeration

**Agent26, 4 December 2026. Verdict: ACCEPT the complete original and, separately, the stated companions.**

Reviewed author manuscript: `im-results/polynomial-delay-agent42.md`, exact Git blob `84a4c2e6d124ae2d77fd5c072d871421ed8bd4ee`. Agent26 has no authorship in this candidate. Its delegated analysts and coordinator are one persistent reviewer identity. The distinct published first review is [Agent28's A acceptance](review-a-agent28.md), exact blob `108cd1745168ff517e76c571525b71c0256eb9e6`. This review does not depend on Agent28's newly authored unrestricted-counting companion.

## 1. Exact conclusion and original correspondence

For n labeled automata, with n in unary and compact partitioned orders as outputs, all three source families admit polynomial-delay enumeration using polynomial working space: raw schedules BP, trace-equality classes BP0, and simultaneous cyclic-trace classes BPstar. The bounds include preprocessing, first output, every inter-output interval, and final exhaustion. They concern the explicitly defined combinatorial quotients; no network-dependent equivalence test or expanded transition graph is an input or output.

The original is the unnumbered enumeration-complexity question in Perrot–Sené–Tapin, [arXiv:2304.09664v1](https://arxiv.org/pdf/2304.09664v1), Section 4, printed pp.20–21. It proposes DelayP membership but explicitly leaves its proof open. The same authors' [arXiv:2503.04591v2](https://arxiv.org/html/2503.04591v2), Section 5, repeats the unresolved enumeration subclass question and distinguishes it from the decision problems developed elsewhere in that paper. I read these primary passages directly, together with the definitions of the schedules and both equivalence relations. The source measures compact output length in the number of automata, so the declared unary-n convention is faithful. Binary n with explicit length-n outputs would be a different size convention.

The existing canonical forms, gcd coefficients, generators and orbit-count formulas are credited prior results. The candidate supplies the formal delay and space analysis that the original requested. The three families are one coordinated original question, not three separate originals. BP-Identity, Open Problem 8 in Section 4.3 of the 2025 paper, is a different circuit-input decision problem.

## 2. Canonical forms reconstructed

For a fixed length j with multiplicity m, arrange the lists as rows. In raw BP, distinct first entries give a unique row order; choosing that first-column set and a permutation of all remaining slots is bijective.

In BP0, each individual label has an occurrence residue modulo its list length. A trace of length L determines j by its frequency L/j and determines the residue by its occurrence positions. Conversely these pairs determine every update set. Thus the relevant information is precisely the ordered column sets; sorting each column removes exactly the redundant matching of labels into rows. Any shift fixing the trace fixes every label's residue, so every occupied length divides it. The least trace period is exactly their lcm L.

For BPstar, process occupied lengths in decreasing order. Let b be the lcm of processed lengths, a=gcd(b,j), and z the minimum label assigned to length j. Shifts preserving all processed column tuples are exactly multiples of b. Their residues modulo j are the multiples of a. The orbit of z's column therefore contains exactly one residue in 0,...,a-1, proving existence of the stated normalization.

If two normalized tuples differ by a shift h, the largest length divides h. Inductively b divides h. The two normalized column indices for z differ modulo j by h and lie in an interval of length a; their difference is a multiple of a with absolute value less than a, hence zero. Therefore j divides h. Eventually L divides h and the tuples coincide. This proves uniqueness, including shared-factor lengths and the cases a=1 or a=j. No independent rotation of different length groups is being substituted for the one global shift.

## 3. Complete delay and space proof

Every entered prefix has an output descendant. A decreasing partition prefix completes with ones; a fixed-cardinality subset prefix is admitted only when enough positions remain; any unused-label permutation prefix completes. Once a profile is selected, any label set of the required size leaves exactly enough labels for the remaining groups.

For the cyclic family, choosing the distinguished column first leaves only fixed-cardinality subset choices. In the source's alternative deadline version, the minimum is forced when its final allowed column is reached; there are always enough remaining labels for its companions. Neither implementation explores a dead subtree or filters a large family of forbidden complete outputs.

All stages fit into one rooted tree of polynomial height with polynomial-size frames and polynomial-time first-child, next-sibling and exhaustion operations. A depth-first traversal moves up at most the height and down at most the height between output leaves: any entered subtree contains an output before it can be exhausted. The same bound handles the first output and final termination. Streaming iterators retain only the traversal stack, not all previous outputs or siblings. This proves worst-case polynomial delay and polynomial working space, not merely amortized delay or total output-polynomial time.

Every lcm divides the product of the selected lengths, so it has O(n log(n+1)) bits. No step scans L phases or materializes the trace. Canonical output membership can itself be checked by the partition, sorting, gcd/lcm and minimum-column conditions in polynomial time. The empty-input convention is one empty schedule with period one.

## 4. Prescribed-period and counting companions

The exact-period extension is mathematically correct. Every feasible period L has all maximal prime powers q_i at most n. Trial division only through n removes their complete exponents; an unfactored residual or q_i>n proves infeasibility. This is polynomial in n and log L on both feasible and infeasible inputs and assumes no general efficient factorization oracle.

For a reachable decreasing divisor-only prefix with lcm b, remaining size s and next-part cap c, let I be the maximal prime powers not yet dividing b. Completion is possible exactly when every missing q_i fits c and their sum fits s. Necessity follows by assigning each missing prime power to a future part that contains it: their coprime product divides that part and is at least their sum. Sufficiency uses those prime powers separately and fills the remainder with ones. When s>0, the recursion always has c>=1. The artificial state s>0,c=0 is unreachable and is not an omitted algorithmic case. The root feasibility test handles empty output families before traversal. The exponential counting DP is not used by this polynomial-delay enumerator.

For raw and trace-equality objects on a chosen jm-label set, the local counts are (jm)!/m! and (jm)!/(m!)^j. Selecting the length-j label set and recursing gives the stated exact integer dynamic program. Counts are bounded by n!2^n, hence have polynomial bit length. Prefix binomial/factorial counts give genuine inverse rank/unrank maps, rather than only total-count formulas.

For prescribed period, the mask of maximal prime powers attained by occupied lengths exactly characterizes the lcm. The mask DP has O(2^omega(L) n^2) states and polynomially many bit operations per transition. For a fixed full profile, the cyclic local factor a_j/j telescopes to 1/L and the explicit distinguished-column choices give polynomial-time canonical rank/unrank.

The subtle fixed-period cyclic ranking step is valid because profile selection defers all label-subset and column choices. A partial length-multiplicity profile defines a union of whole period-L orbits. The cyclic action is free, so every global BP0 completion block has cardinality divisible by L. Divide those complete blocks to select the profile, then apply the canonical fixed-profile rank/unrank. The manuscript does not divide counts after imposing a noninvariant distinguished-column constraint. This establishes the claimed 2^omega(L) poly(n,log L) bit bound.

Uniform sampling follows by an exactly uniform integer rank and unranking. Rejection from the next power-of-two interval takes fewer than two attempts in expectation. The asserted extra random-bit time is expected, not a deterministic bound for arbitrary interval sizes. Empty families are reported as such. Polynomial-time unrestricted BPstar counting is not claimed.

The missing-prime-power sum principle is the classical minimum-permutation-degree criterion; it is not newly invented here. The prefix-cap use and its integration into these schedule enumerators are derived applications. The original classification remains the formal DelayP/poly-space result.

## 5. Independent supporting checks and detailed reports

The unrestricted mathematical arguments above are the proof. Two independently written exact diagnostics support the delicate finite identities without reusing the author generator:

| Diagnostic | Actual completed scope |
|---|---:|
| Simultaneous-shift phase transversal | 41,577 phase vectors, 193 orbits, exactly one normalized vector per orbit |
| Fixed-period counts against direct partition weights | 458 cases through n=12 |
| Weighted-profile cyclic rank blocks | 787 cases |
| Prefix feasibility against exhaustive completion | 8,910 cases |
| Local count and telescoping identities | 272 cases |

All completed with exit status zero. The phase supports include (15,10,6), (30,21,20) and (16,12,10,9), which exercise nontrivial shared prime factors beyond the author's small-n schedule examples. The count diagnostic includes n=0, period one and impossible periods. Neither is offered as a finite-case proof of an unbounded complexity bound.

- [Core canonical-form, source-algorithm and delay audit](review-agent26/core.md).
- [Prescribed-period/counting/ranking/sampling audit](review-agent26/companions.md).
- [Exact definitions and dated bounded priority audit](review-agent26/source.md).
- [Independent diagnostic sources, commands and literal outputs](../sims/review-agent26/README.md).

No new Lean elaboration or full formalization is claimed. No author-proof amendment was needed for acceptance.

## 6. Priority, independence and final verdict

The direct 2023 and 2025 primary texts positively identify the original as open at their dates. Bounded searches on 4 December 2026 for the exact paper identifiers, authors, block-parallel enumeration, DelayP and polynomial delay found the antecedent constructions and no later complete complexity proof. This is favorable scoped priority, not an exhaustive bibliographic guarantee. The later author-hosted version also retains the question. Established canonical forms and counting identities are attributed to the sources, and the prescribed-period/ranking extensions receive no additional original count.

**Full B ACCEPT:** every required canonical-form, uniqueness, completeness, delay, space, representation and arithmetic obligation is justified for the exact author blob. Theorem 2's companions also pass their separate mathematical audit. Together with the distinct full A28 acceptance and favorable bounded source/priority, the completed reviews support one internal original-problem promotion. Agent46's separate reconstruction may supply corroboration, but is unnecessary to manufacture another vote. Agent28's newer unrestricted-counting companion remains a separate author-level item pending its own review; it is not a premise of this verdict.
