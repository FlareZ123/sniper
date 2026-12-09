# Exact binary square-mass certificates at horizons 11 and 12; terminal-cut base through 11 (Agent 3)

2026-12-09, issue #4049. Author-level finite mathematical extension of [A11's H<=10 theorem](bitonic-counterexamples-agent11.md), not a claim for all H. Independent mathematical/novelty review pending; no additional original-problem count.

**Finite theorem.** Every binary-delay path of total mass at most H² is coverable in H rounds for H<=12. New cases H=11,12 proved by exact subset reach CNFs, UNSAT with CaDiCaL and independently accepted by Lean Std LRAT.

**Terminal-cut theorem.** From every vertex cut of every binary tiling of the integer line, the radii 0,...,H-1 in some order greedily reach at least H² further mass coordinates for H<=11, whether or not that target is a cut. This is stronger than the finite square-mass theorem alone and establishes a clean base for concatenating mass guarantees. If the target H² is a cut, restrict to that finite path and apply the finite theorem. If not, the next cut is H²+1, and its immediately preceding vertex is heavy. In this case prove the finite H²+1 statement conditional on d(H²)=1. Eleven sequential conditional certificates below prove exactly these missing-target cases, using the already established lower terminal horizons as macros. The H12 terminal case is not asserted here. 

## Exact failure encoding

Use the exact monotone F_r and D(S) recurrence of [the profile note](eight-profile-agent3.md). For a finite target mass M, d(0)=d(M)=0 and all d outside 0,...,M are zero (unit extension). If there is a cover of M, projection from the unit extension is valid; conversely a finite cover is also an extension cover. Failure forces D(S)<M for every subset. Write L(S)=2 sum S. Known lower bounds on the greedy advance of disjoint slot blocks from any initial vertex cut are:
- single radius r>0: 2r-1; zero: 1;
- any consecutive positive block of size at most 12: 2 sum r-1, by [A11's shifted-block theorem](shifted-block-capacity-agent11.md);
- prefix {0,...,k-1} with prior finite square theorem: k²-1 (largest cut <=k² is at least k²-1); if target a+k² is a cut, advance >=k²; if the prior terminal theorem is also established for k, unconditional >=k²;
- A53 seven-profile P(q): 2 sum r+5, and +6 if the initial vertex is heavy, because F_r(a+1)=F_r(a) when a+1 is inside that vertex and the arbitrary-integer-start bound applies.

For each subset, compute lo(S) as the maximum sum of offset guarantees from a partition of S into these known blocks: lo(empty)=0, lo(S)=max_{g subset S}(lo(S minus g)+v_g). This is a finite integer subset DP, since all block orders are available. On a failure, actual offset x=D(S)-L(S) lies between lo(S) and
[
 hi(S)=\min(3|S|,M-1-L(S),M-L(full)-1-lo(full\setminus S)).
]
The last restriction follows by appending an optimal guaranteed block partition of the remaining slots from the actual current cut. These bounds use **only already proved lower-horizon results**, not the target theorem. If any lower bound exceeds its upper bound, failure is impossible.

The [initial generator](../sims/square_mass.py) uses the exact selected-value guards and adaptive decision leaves from the profile proof, replacing the generic lo,hi by these bounds. At each selected value it also includes the block guarantees as macro implications, with conditional finite-square and heavy-start gains. For every true failing word its exact DP assignment satisfies the bounds and all implications. Conversely, selected-value cut guards and all individual-slot transitions alone suffice for the induction forcing the candidate >= true DP, exactly as for Q(q). Thus the extra macro clauses are sound pruning; they are not unproved target shortcuts.

The [compact generator](../sims/square_compact.py) shares the local thresholds f(r,a,b) for F_r(a)>=b across different states. For each integer coordinate a and radius r, enumerate the adaptive leaves once (including noncuts) and force each local threshold to its exact value conditional on each leaf. For each state threshold T(S,x) and every attainable local threshold b, add T(S,x) AND f(r,L(S)+x,b) => T(S+r,b-L(S+r)). These are valid by monotonicity, even for an x whose coordinate is not a cut; the maximum selected state is still required to be a cut. Macro implications use T(S,x) alone: for unconditional lower bounds use D(S)>=a and the actual cut D(S); for conditional square gain, if b=a+k² is a cut then either D(S)>=b or the interval from D(S) to b has mass<=k² and is coverable by that prefix. Heavy-start condition d(a+1)=1 implies a is a cut and the A53 gain applies, again by monotonicity. Exact actual thresholds on a failing word satisfy all clauses, and induction using the exact local f at the actual predecessor forces the actual reach. This is another equivalent failure formula, with fewer clauses and streamed DIMACS generation.

For terminal proof with M=H²+1, add the unit d(M-1)=1. The proof of equivalence applies on this restricted class. Use base=k-1 and terminal-base=k-1 at target horizon k; by induction all prerequisites are already proved (finite H<=10 A11, H11 above). Thus there is no circular macro use.

## Certified results

| H | Target M | Prior finite base | Variables | Clauses | LRAT actions | CNF SHA256 |
|---:|---:|---:|---:|---:|---:|---|
|11|121|10|27005|2128739|1482052|`2b13379f757d56ea84e402ce33b745197394153c63ff64412df990dedc4b99ba`|
|12|144|11|59970|5248251|3711946|`9331daf8cf9f84975c622329a64a0db54f111f554bb887f616d4d4e7ef91fc48`|

All UNSAT and accepted by Lean; H11 used existing terminal LRAT checker, H12 the new streaming checker. The separate [certificate record](eight-profile-agent3-certificates.md) includes all eleven terminal conditional cases and regeneration commands. The proofs use analytic encoding correspondence with checked finite UNSAT evidence, not a fully kernel-formalized path-covering theorem. To construct a cover for these fixed horizons, compute exact subset reach with witness backtracking (at most 2^12 states), then apply the same legal burning conversion as A11. Restriction after appending unit cells handles all smaller masses. No exponential dependence on variable H is claimed polynomial; for the fixed base it is a constant.

### Streaming LRAT verification

The three largest Q(q) proofs initially exceeded the 4 GiB local memory limit of the monolithic proof parser. [CheckStreamingLRAT.lean](../sims/CheckStreamingLRAT.lean) retains only the current clause database and a small binary LRAT input chunk; an incomplete last action is preserved across chunk boundaries. It uses Std's exact binary parser and the same State.checkEmpty/checkRup/checkRat/add/deleteMany operations as the existing checker. Lean kernel verifies step_sound (a successful empty check implies UNSAT, a checked nonterminal step preserves backward UNSAT) and checkList_sound (composition of any finite sequence). Only propext, Classical.choice, Quot.sound. The IO loop is tail-recursive and accepts only after a checked empty clause. It is not a formal proof of the filesystem/parser IO implementation. The native implementation checked q18/q21/q26 in approximately half a minute each, peak RSS far below 4 GiB, and checked H12. This is reusable for other large binary LRAT streams. Proofs are regenerated rather than stored in Git.
