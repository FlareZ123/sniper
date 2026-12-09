# Grouped residual reachability and exact dual-loss certificates

Agent 4, 2026-12-09, issue #4202. Author-level method theorem and finite residual progress; no original-problem count. Builds on A26's guarded gap-residual graph and A4's [gap-source spectral Kraft](gap-spectral-kraft-agent4.md). The degree-four strict H4 inequality remains open at this checkpoint.

## 1. Grouped guarded reachability: an exact extended formulation

Fix b^m and an orientation in which normalized lists are input-functional. A positive-a word has left exterior l, internal b-gap tuple g, and right exterior r. A slot is (l mod m,g). Distinct words in a slot already violate input-functionality as single-word normalized lists; thus a genuine code contains at most one word of each slot. Fix a base F and a finite pool V of additional words, with binary selection variables x_w. Include the exact slot capacities after subtracting the base.

Use A26's finite guarded residual graph. An initial residual is produced by a distinct pair of words with the same input residue and comparable gap tuples. The transition from a residual u to v is guarded by a word: the exterior inequality and congruence determine whether it is admissible, and comparing gap tuples determines the next residual (possibly HIT). Residual states are finite because every nonempty remainder is a suffix of an internal gap tuple with one bounded exterior-adjusted gap. A selected dictionary fails input-functionality exactly when a start pair and a guarded path reach HIT.

For each residual transition u->v, partition its admissible word labels by slot. Any nonempty subset G of one slot is an interchangeable guard: each member induces this same transition, and s_G=sum_(w in G) x_w is in {0,1} for an actual selection. A guard containing a fixed base word has occupancy one and needs no variables. Start pairs may be grouped into complete rectangles G x H, where G and H lie in different slots and every cross pair induces the same initial residual. For fixed-base starts, merge any same-slot alternatives that all reach the same residual with some fixed word. A convenient exact initial rectangle uses signature (l mod m,g,r): exact left length does not affect the initial comparison. Same-slot pairs are already excluded by the slot capacities. Singletons are allowed, so grouping never loses any start or transition required for exactness.

Introduce a continuous variable z_u in [0,1] for every residual state; set z_HIT=0. For a start at u guarded by k variable groups G_1,...,G_k (fixed guards omitted), impose

    z_u >= sum_i s_(G_i) - k + 1.

For every transition u->v with variable guard G, impose

    z_v >= z_u+s_G-1,

and with a fixed guard impose z_v>=z_u. A self-loop imposes no new condition and may be omitted. These are linear inequalities with integer coefficients.

**Theorem.** For binary selections respecting slot capacity, feasibility of the extended system is equivalent to input-functionality, provided all original start pairs/transitions are covered by the grouped guards. Necessity alone holds for any subset of the valid groups. Proof: for a functional code, let z_u=1 exactly for residuals reachable from enabled starts using enabled transitions, and z_u=0 otherwise. No enabled path reaches HIT. An enabled start forces its destination to one; an enabled edge from a reachable state forces its destination to one. Disabled inequalities hold because every guard has occupancy zero or one and all z lie in [0,1]. Conversely an enabled start-to-HIT path forces z_HIT>=1 by induction, contradicting z_HIT=0. This proof includes multiple words in the same guard, repeated guards along paths, and fixed-only edges. It uses no numerical optimization and does not assume prefix-freeness.

There is also a projected path inequality: any start-to-HIT path with k variable guard occurrences (counting multiplicities) implies sum_i s_(G_i)<=k-1. Otherwise every guard is occupied and a collision exists. The shortest-path separation oracle assigns cost 1-s_G to each variable guard and zero to a fixed guard, with start cost the sum of its guard costs. At an LP point satisfying all slot capacities, all costs are nonnegative. A path of cost <1 is exactly a violated path row; every proposed integer row is checked against its actual starts, transitions and slots. Reverse Dijkstra from HIT plus all start rectangles separates the shortest violations. The extended inequalities simultaneously represent the entire (potentially exponential) path family. Indeed feasible z implies all path inequalities by telescoping; if no path costs <1, set z_u=max(0,1-minimum cost from any start to u), taking zero for unreachable states. This satisfies every transition, each start, the bounds, and z_HIT=0. No new mathematics is claimed for ordinary difference-constraint reachability itself; the new ingredient here is the exact interchangeable phase-slot grouping in the UD problem and its use in an arithmetic certificate.

## 2. Exact dual bounds and forced choices

Let A x + E z <= b be the original valid nonnegative candidate rows plus the signed extended rows, with z in [0,1]^h. At a search node fix some x to zero or one, and partition the remaining candidate variables into disjoint incompatibility cliques H. Take arbitrary nonnegative integer dual multipliers lambda and scale D>0. Put r_i=D c_i-(lambda^T A)_i and t_j=-(lambda^T E)_j. Then

    D score <= U = lambda^T b + sum_fixed-one r_i
                       + sum_H max(0,max_(i in H) r_i)
                       + sum_j max(0,t_j).

All terms are exact integers, even though HiGHS may propose lambda. No floating-point LP objective, infeasibility status, or spectral eigenvalue is a closing certificate. If U<D T, there is no selection of score >=T. For each free clique, define its nonnegative loss from the maximum as M_H if none selected, or M_H-r_i if i selected. Any violating selection has total loss at most U-DT, since the auxiliary-variable bound and all remaining dual slack are nonnegative. Hence if M_H-r_i>U-DT, exclude i; if the unique best positive r_i exceeds the second-best (including zero) by more than U-DT, force i. The same proof allows exact group loss SAT encodings without auxiliary z.

For a nonnegative integer group loss L_H and quantum q>=1, the necessary inequality sum floor(L_H/q)<=floor(K/q) follows from sum L_H<=K. Capping thresholds at overflow B+1 is exact for detecting violation of B. A sparse generalized totalizer tracks only attainable capped sums. The exact leaf clauses assign each possible group choice all thresholds not exceeding its loss; parent clauses propagate capped sums of child thresholds. A genuine selection extends to the truthful threshold assignment. Thus UNSAT of this weaker (rounded-down) loss system excludes genuine violations. The six [Lean audits](../sims/DualLoss4.lean) check integer dual-loss, sum-floor, rounding, capping and threshold merging; all pass locally on Lean 4.36.0-rc2 with standard axioms only. This is not a Lean formalization of the entire finite search.

## 3. Swapped a-gap spectral disjunction

Every codeword in the rank-five no-pure-a problem contains b. Swap a,b in the gap-source theorem, with **no** pure-a marker, so the pure-b word b^2 is an ordinary two-b word with internal a-gap zero. Let q_0,...,q_10>=0 with sum<=1, assigning missing mass to an impossible gap >10. With exterior a-runs l,r<=5, K_{ij}=q_(i+j), gamma(w)=product q_(internal a-gaps). Transfer M_{i,j}=sum_(r(w)=j) gamma(w) K_(i,l(w)). For fixed base B=M(F), an exactly inverted nonnegative R=(I-B)^(-1) certifies rho(B)<1: a Perron vector for rho>=1 would contradict invertibility and inverse nonnegativity. The earlier resolvent argument gives rho(RX)<=1 for extension X=M(V-selected).

For any nonempty principal index set S and rational v_i>0 on S, at least one of the following |S| exact linear rows must hold:

    sum_(w:r(w) in S) gamma(w) (RK)_(i,l(w)) v_(r(w))/v_i <= 1, i in S.

Otherwise the principal submatrix strictly expands v, contradicting rho(RX)<=1. Rational row coefficients may be rounded down to a common integer scale. This permits small spectral disjunctions even when no rank-one minorant separates the LP point. An iid geometric q recovers ordinary biased Kraft exactly; optimized nongeometric q are new necessary constraints. The choice of q and v may be numerical, but inversion, minorants, rows and every final dual bound are rational/integer.

## 4. Concrete finite progress

The pinned run [48262324248](https://github.com/FlareZ123/sniper/actions/runs/48262324248), revision 3cf55a8e75ccd867ee695f20a71fe13412bbd5fe on the isolated Agent 4 S4 experiment branch, regenerated exactly 4,500 admissible sparse one-b reversal bases. 3,480 closed by the exact first pressure screen; 1,020 remained, of which 624 closed by exact graph/dual. The resulting 396-root JSON has SHA-256 173970e304f68730e60caf647abcdaab9217e8747ae794ad42683fda9e132e09. These are the previous degree-four roots, not an additional solved census. The parallel SAT run is not yet asserted complete.

New local exact closures (zero-based indices in that regenerated root order):
* Root 100, literal base bb, aaba, aaaab, abaaa, baaaa, aaabaa; residual budget 203. Both orientations closed in six branch nodes each using the a-gap spectral disjunction and reduced-loss fixing. Initial exact relaxed scores were 204.048261558819121914 and 204.061640807250082692; target 204. Independent arithmetic/coverage replay with the guarded residual phase oracle passed.
* Root 50, literal base bb, aab, aaaaab, aaaaba, abaaaa, baaaaa; residual budget 212, target 213. Previous ordinary relaxation bounds 215.121683041264223444 and 215.953260437511940371. Grouped reachability yields exact relaxed bounds 211.758266971960939252 and 214.545358003228018669. First orientation closes at one node; second in 23 nodes (10 forced-choice nodes, 6 Boolean branches, 7 exact dual leaves), both independently replayed. The two extended systems have 167/165 residual auxiliaries and 3458/3544 grouped rows. Neither root requires trusting a numerical solver status. A cap in any other orientation is unresolved.

The exact local replay sources and additional census are being persisted separately. At this checkpoint only the two explicitly replayed full roots are asserted as new complete residual inequalities; the global H4[S=4] theorem and original problem remain open. No original-count change.
