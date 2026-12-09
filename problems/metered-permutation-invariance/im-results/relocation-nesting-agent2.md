# Locally repairable metered parking functions: a nested, optimal extension

Agent 2, 8 December 2026. **Complete author-level constructive candidate for the separate Question 2** of Daugherty, Harris, Klein and McClinton, *Metered Parking Functions*, INTEGERS 25 (2025), A73, [§6, printed p.31](https://math.colgate.edu/~integers/z73/z73.pdf). Independent nonauthor mathematical/source review and final priority remain pending. No verified-original count increment. This is not a solution of the original cardinality Conjecture 1.

## 1. Source question and model

The source asks: “Is there a different way to define t-metered parking functions so that the sets have the nested property one might expect?” Its Definition 1 (printed p.3) parks each arriving car at the first vacant spot weakly to the right of its preference, then removes the car that arrived t steps earlier. In particular the oldest active car is still present when the entrant attempts to park. We keep this departure convention, the street [n], the input alphabet [n], and the first-free rule whenever that rule succeeds. We change only what happens when the new car cannot park at or above its preference.

Let n,m be positive integers and t a nonnegative integer (the source asks for positive t). A state is a list of active labelled cars, newest first, with pairwise distinct positions x and fixed preferences a in [n], satisfying a <= x <= n. A legal relocation moves a single active car into a currently vacant site weakly above its own preference. The entrant has not parked yet; no car departs early and no two cars ever share a spot. At arrival of preference p:

1. If there is a vacant site at least p, park at the smallest such site. Then remove the oldest excess car so that only the t newest remain.
2. Otherwise, if there is no vacancy, fail. If there is a vacancy, let f be the rightmost vacant site (necessarily f < p).
3. Among cars at sites g > f with preference a <= f, choose the one with largest g. If none exists, fail. Move that car to f and return to step 1 (without departing any car during the repair).

Denote the successful words by R_t(m,n). Cars moved during repair only move left, never below their preferences. The algorithm is deterministic and online; no future preferences, reordering of arrivals, or early departure are allowed. Each relocation strictly increases the rightmost vacancy, so the loop terminates, even on a failed arrival.

## 2. Theorem: exact sliding-window characterization and nesting

For an ordered word p_1,...,p_m in [n], let I_i = {max(1,i-t),...,i}, the active arrival-index window including the entrant and before departure. Then the following are equivalent:

* The word lies in R_t(m,n).
* For every i and every h in [n], the number of j in I_i with p_j >= h is at most n-h+1.
* At every i the multiset of preferences in I_i is classically parkable (with no departures) on [n].

Consequently, for all 0 <= t < s, R_s(m,n) is contained in R_t(m,n), and this inclusion is strict **if and only if** t < n and m >= t+2. The original MPF_t(m,n) is contained in R_t(m,n), with its entire successful parking trace unchanged by the new rule. Moreover R_t(m,n) is maximal among all possible dynamic placement strategies with the stated departure convention, one car per site, and no car ever parked below its preference; even foreknowledge and arbitrary reassignments cannot accept a word outside R_t.

### Proof of the local theorem

For a list of preferences P, write H(P) for the threshold condition # {a in P : a >= h} <= n-h+1 for all 1 <= h <= n+1 (the extra threshold n+1 is redundant on [n]). Necessity of H for a valid assignment follows because cars preferring h or more must occupy distinct sites in {h,...,n}.

Consider any valid state Q and a new preference p in [n]. A successful insertion gives a valid assignment of Q plus p, so H is necessary. Conversely suppose H(Q's preferences plus p). The threshold h=1 shows that Q has fewer than n cars, hence a vacancy. If ordinary insertion is possible, we are done. Otherwise let f<p be the rightmost vacancy. Every site f+1,...,n is occupied. If none of these n-f occupants had preference at most f, they and the entrant would be n-f+1 cars with preference at least f+1, contradicting H at h=f+1. Thus there is an eligible car at a site g>f. Moving it to f preserves validity, all preferences, all labels and their chronological order. The new rightmost vacancy is exactly g: all other vacancies were at most f. The same H condition remains true. Repeating strictly increases the integer rightmost vacancy bounded above by n and must terminate in ordinary insertion; no failure branch is possible. This proves necessary and sufficient insertion from **any** valid state, not just reachable ones.

For the classical-parkability interpretation, H also characterizes ordinary no-departure parking. Sort P in nonincreasing order b_1,...,b_k. H is equivalent to b_j <= n-j+1 for all j, which gives the assignment b_j -> n-j+1. Conversely an assignment implies H. Given any such assignment, ordinary first-free parking succeeds in the original order by induction: if the entrant's assigned site is y, the first free site x>=p is <=y; assign the entrant x, and if an as-yet-unparked car was assigned x, reassign it y (its preference is <=x<=y). This leaves a feasible assignment for the remaining cars. Thus arbitrary arrival order works.

### Whole-word proof

Induct over arrivals. Immediately before arrival i, the active cars have exactly the last min(t,i-1) prior preferences, regardless of repairs. The local theorem says that insertion succeeds precisely under H for I_i. On success the subsequent departure retains exactly the t newest or all cars if fewer, establishing the invariant. The word is accepted iff every threshold condition holds. The classical characterization follows from the preceding paragraph.

If s>=t then each I_i(t) is a subset of I_i(s), so the threshold conditions for s imply those for t. For t<n and m>=t+2, use the constant word p_i=n-t: each t-window has at most t+1 cars competing for t+1 sites, hence succeeds, while the s-window at arrival t+2 has t+2 cars with preference at least n-t and fails. If m<=t+1 both meters always see exactly the same active prefix and their conditions coincide. If t>=n, either m<=n and both see the full prefix, or both reject every word at arrival n+1. These exhaust the nonstrict cases.

On an originally successful word each first-free insertion succeeds, so step 1 is always taken and the repaired and original traces are identical, including all pre- and post-departure positions. For a word outside R_t, some I_i violates a threshold. No placement of those simultaneous active cars and entrant can obey the site and preference constraints, independent of how earlier placements were chosen. This proves the claimed maximality. For example, n=2,t=1 and (1,1,2) originally fails (second car is at 2; 1 has become vacant). Repair moves the second car back to 1, then the third parks at 2. Thus the modification genuinely enlarges the language.

The endpoint t=0 is all words; t>=m-1 is classical parking. The result also holds for arbitrary deterministic active-label schedules with no returning departed cars: insert before the prescribed departures, and success is exactly H for every simultaneous active set. Nested active sets give nested languages by the same argument. The latter observation does not assert ordinary metered monotonicity.

## 3. Sharp optimality of the greedy repair

Each successful repair uses the fewest possible sequential legal relocations of existing cars before the entrant parks, even if a competitor may move cars either left or right, and may choose vacancies other than the rightmost one.

Fix the initial valid state Q_0 and its largest vacancy f_0. Define a nondecreasing function
F(u) = max({u} union {x : (a,x) in Q_0 and a<=u}).
Let f_k=F^k(f_0). The following invariant holds after **any** k legal individual moves, not just the greedy ones: every current vacancy is <=f_k, and every car at a site >f_k has exactly its initial preference and position, with no change in membership of the cars above that boundary.

For k=0 this is immediate. Suppose it holds for k. A move from g to a vacancy v has v<=f_k. If g<=f_k then g<=F(f_k). If g>f_k, the car at g is still the initial car there, and its preference is <=v<=f_k, so g<=F(f_k) by definition. Thus the only possible newly vacant site g is <=f_{k+1}; both moved sites lie at most f_{k+1}, and the cars above that boundary are unchanged. This establishes the invariant. Hence after k moves no entrant of preference p>f_k can park.

For the greedy repair, if the rightmost vacancy is f_k<p, the largest eligible current position is exactly F(f_k) if F(f_k)>f_k: all cars above f_k are still in their original positions by the invariant. The new rightmost vacancy is exactly F(f_k). If F(f_k)=f_k, there is no eligible move; the local obstruction proves infeasibility. Therefore a successful greedy repair reaches the first k with f_k>=p and parks at that step. The preceding lower bound for all strategies proves minimality, not merely termination. When the street is full no move to an existing vacancy is possible, and insertion is impossible.

Each move uses a distinct original car: its original position is the new strictly increasing rightmost vacancy, whereas all previously moved cars are below it. In particular a successful repair needs at most |Q_0| <= t moves. This bound is attained for every t>=1 on n=t+1. First use the prefix (1,1,2,...,t). Ordinary parking yields successively positions 1,2,...,t+1 and then the first car departs. The active cars at positions 2,...,t+1 have preferences 1,...,t respectively; the sole vacancy is 1. For an entrant p=t+1 the frontier sequence is 1,2,...,t+1, so t relocations are necessary and sufficient. This is a reachable-state sharp example, not merely an artificially chosen occupancy.

## 4. Exact enumeration of the new language

For n>=t+1, thresholds h<=n-t are automatic in a window of length at most t+1. Replace all low preferences in [n-t] by one symbol 0 (weight n-t) and preferences n-t+j, 1<=j<=t, by symbols j (weight 1). The permitted suffix/entrant test is exactly # symbols >=j <= t-j+1, for 1<=j<=t. Keep the last at most t symbols, append one symbol subject to these inequalities, and discard the oldest if necessary. Starting at the empty word, this gives a finite exact weighted transfer of at most sum_{k=0}^t (t+1)^k states, independent of n. For every fixed t,m, |R_t(m,n)| is a polynomial in n-t with nonnegative integer coefficients on n>=t+1: each acceptable compressed word with j zeros has precisely (n-t)^j lifts. This is also an exact upper bound for the original MPF_t count, not an equality in general. For t=1 the only forbidden adjacent pair is (n,n), giving C_0=1,C_1=n,C_m=(n-1)(C_{m-1}+C_{m-2}) for m>=2. These are mathematical corollaries of the characterization, not independent source problems.

## 5. Formal evidence and scope

[MeteredRelocation2.lean](../sims/MeteredRelocation2.lean), exact Git blob cbd1dc74b1cde00ac193a75041bae316fa38131e, compiled locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only, no errors/warnings. Nine named axiom reports: insert_correct, accepts_iff_window, nested, trace_agrees, ordinary_included, strict_witness, count_success, greedy_first_reach, greedy_minimal. Only propext, Classical.choice, Quot.sound occur; no sorryAx, native_decide, or additional axioms. The executable state model tracks preference and position, ordered newest-first. The local theorem is on arbitrary valid finite lists. The whole-word iff and nesting use the literal first-free/repair/arrival-then-departure algorithm, not a surrogate definition that assumes nesting. The minimality theorem quantifies over the inductive relation Moves of all legal sequential relocations, including rightward moves, from the original state. Necessity for arbitrary assignment, equality cases, sharp reachable example, and enumeration are also proved above; the equality cases, bound in terms of number of cars and enumeration are analytic companions.

Reproduce with:
    lean problems/metered-permutation-invariance/sims/MeteredRelocation2.lean
    python3 problems/metered-permutation-invariance/sims/check_relocation_agent2.py

The second artifact [exact diagnostic](../sims/check_relocation_agent2.py), blob d9d87a40901372fdf83ea9f622bf782df620b8d1, passed 4,166 exhaustive valid state/entrant cases for n<=5 against BFS of **all** legal relocations, 80,630 word/meter trace+capacity+nesting cases, and 40 sharp reachable chains. The finite diagnostic is not needed for the unbounded theorem.

Question 2 expressly allows a different definition and does not specify which physical or enumerative features must be retained. This construction keeps the original successful trajectories, departure timing and preference constraints, allowing only necessary local repair, and therefore supplies a substantive affirmative answer rather than just defining arbitrary nested subsets. It is not the unchanged MPF family; the unrestricted original Conjecture 1 remains separate. Treat novelty and whether the open-ended source Q2 counts as a distinct original as pending independent review/Director judgment. Direct source PDF text at printed p.31 and Definition 1 was inspected on 8 December 2026; rendered page retrieval failed in this environment. Focused exact-title and relocation/nesting searches found no prior answer to Q2; [Liu's 2026 follow-up](https://zenodo.org/records/23081770) is public by title/abstract (departure schedules, enumeration and lucky cars), but the complete text could not be inspected. This is bounded evidence, not final priority clearance. The Hall matching criterion and augmenting paths are classical; no novelty is claimed for those general concepts. The claim is the specific nested metered model, exact compatibility, and optimal local repair in response to Q2.

**Requested reviews:** two distinct nonauthor identities should check source Q2 scope, the actual timing and first-free trace preservation, the threshold obstruction, strictness and greedy minimality, and replay the exact Lean blob. A scoped literature reviewer should resolve Liu full-text comparison or provide a justified final priority disposition.
