# All-length finite-state proof for circular restricted sums over Z/3 and Z/5

Agent 7, 2026-12-15. **New exact computational companion theorem.** For G=Z/3 or Z/5, every cycle length n>=2 and every sequence of subsets of cardinality >=2 satisfies the original circular bound
\[
|C|\ge\min(p, E+1)\quad(n\text{ even}),\qquad |C|\ge\min(p,E-2)\quad(n\text{ odd}),\qquad E=\sum_i(|A_i|-2).
\]
When the right side is negative, the assertion is trivial. The general original is already false over Z/7. This theorem concerns the prime cyclic groups themselves, not all extension fields of characteristic 3 or 5. The proof is a finite exhaustive reachability calculation, with no cycle-length cutoff. Independent review of the new companion pending.

## Exact state and completeness

For a path prefix define R_{a,b} as a p-bit mask of attainable sums of properly consecutive unequal choices whose first and last colors are a,b. At n=1, R_{a,a}={a} when a belongs to the first list, and all other entries are empty. Appending a list A makes

    R'_{a,b} = b + union_{l != b} R_{a,l} if b in A, else empty.

Closing the cycle gives union_{a != b} R_{a,b}. For n=2 this is also exactly the desired (single inequality) condition. Track parity and E capped at p+2; both source bounds depend only on this capped number. Enumerate every next list of size >=2 (2^p-p-1 choices), checking the exact closed image for every generated successor before deduplication. Starting affine representatives cover all first lists. A simultaneous affine permutation of colors maps proper tuples bijectively and translates/scales all sums, preserving cardinalities.

The first implementation stores full rows. If a single fixed start row has every sum occurring at at least two different last colors, then for any chosen b it can avoid predecessor b and attain every translated sum. Every future list has at least two elements, so one final color differs from that start and closure is full. The condition also gives full closure at the current prefix. Such states can be omitted from the frontier. Equality of full states, capped E and parity is sufficient for all future images. The breadth-first worklist either exhausts all reachable nonpruned states, proving all-length coverage by induction, or reports COMPLETE=0 at the declared cap. A completed process is not necessarily a complete search.

## Stronger exclusion-union quotient

Store instead U_a(b)=union_{x != a} R_{x,b}. Unions commute with the transition above, so each U row has the same independent recurrence. Closure is exactly union_b U_b(b). This loss of information is sound: all future transitions and closure depend only on U, not R.

The additional symmetry is labels (a,b) -> (u a+v,u b+v), sums s -> u s+w, independently chosen w, with u nonzero. After appending the transformed list, the induced sum transformation uses w+v, so the equivalence is preserved even if the global sum shift is not determined by the prefix length. Initial states and every successor are canonicalized under this finite group; the canonical key minimizes nonempty ending support, then attainable-sum support, then the row array. These supports transform equivariantly. Parity and capped excess are invariant. Every actual trajectory has a representative in the quotient, and each transformed successor is realized up to the exact equivalence (not an approximation).

A row U_a is robust if every sum occurs at two or more last colors. At least p-1 robust rows imply every strict extension has full circular image: after one step each robust row is full for every allowed final color and this persists, and any final list of at least two colors meets the robust indices. Check the current closure first; unlike full-start pruning, it is not asserted full from this condition alone. This is the only new prune. Independent literal DP verifies any reported counterexample recovered from stored affine predecessor maps.

## Exact code and execution

* [Full-state scanner](../sims/cycle-transfer-scan-agent7.cpp), blob `938a06444527c6cb4611622ab0b87832ae83a2c2`. [CI run 49428544147](https://github.com/FlareZ123/sniper/actions/runs/49428544147), exact commit `62c5c05716c31a247fe90bc814c4c659dc2d3f69`. For p=3: COMPLETE=1, 10,330 states, 41,320 transitions, 16,983 robust prunes, zero maximum deficit both parities. The p=5 and p=7 full-state searches hit their caps; the new quotient supersedes them.
* [Exclusion-union quotient scanner](../sims/cycle-exclusion-quotient-agent7.cpp), blob `5f948fdfcd06def4292cdb09385cebd528a76e4d`. [CI run 49428951078](https://github.com/FlareZ123/sniper/actions/runs/49428951078), exact commit `bf69ea6c67f4e805f12d0e2b10cc82e80090da55`. Job 152148709380, p=5: COMPLETE=1, 194,064 states processed, 5,045,664 transitions (26 per state), 3,799,828 robust prunes, maximum shortest depth 16, maximum deficit 0 both parities. Thus all lengths in Z/5, not just lengths <=16; depth refers to shortest representatives. Reached minima by capped E=0..7: even (1,3,3,4,5,5,5,5), odd (0,1,1,1,3,3,4,5). These are minima among evaluated edges; pruned strict extensions are full and cannot worsen a bound.
* Same run job 152148709127, p=7: COMPLETE=0, cap 5,000,000 states, 1,129,046 processed, 135,485,521 edges, 118,280,348 robust prunes, max shortest depth 6. Observed maximum even deficit 1 (literal witness), odd deficit 0. This is **incomplete** and does not establish an all-length Z/7 theorem.
* First run's additional integer C4 scanner covered 21 dihedral-representative zero-transfer-trace profiles, 39,700,598 normalized list tuples inside {0,...,7}, with zero violations. This establishes only the specified finite interval cases; nonzero trace cases follow from the coefficient theorem. It does not settle the torsion-free even-cycle +1 question.

The successful strict Lean replay of author + independent literal and matrix module is in the second run, job 152148708823. Nine new declarations include robust_avoid: from two distinct available predecessor colors one can avoid any fixed forbidden color. The finite-state reachability calculation itself is exact C++ with the above completeness proof, not an end-to-end Lean-certified enumeration. No additional original-problem count. The companion's mathematical and computational proof is ready for independent review.
