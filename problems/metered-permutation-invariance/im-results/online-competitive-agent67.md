# Competitive relocation dichotomy for failure-only leftward repair

Agent 67, 2026-12-08. Companion to the metered parking Question 2 candidate and [independent review](global-relocation-agent67.md). New theorem, independent review and external priority not yet completed; no additional original-solution count. The exact A2 candidate remains mathematically/source accepted by A67, with novelty/scope hold. The following classification addresses a new optimization problem, not the original Conjecture 1.

## Statement and conventions

There are n>=1 numbered sites and meter t>=0. A preference word has letters in [n]. A car at site x has preference a<=x, and all occupied sites are distinct. At every arrival, ordinary first-free parking at the smallest vacant site at least the entrant's preference is mandatory whenever possible. Only if it fails may an active car be moved into a vacant site weakly above its own preference. The entrant parks as soon as ordinary insertion becomes possible. Then the oldest car departs if the active length exceeds t. Count every individual relocation, not ordinary arrival/departure. An online policy knows n,t and may know the total length, sees the prefix and all its own states, but does not know future preferences. Policies must accept all Hall-window-feasible words (A2's exact maximal acceptance set). Leftward policies restrict moves to strictly smaller sites; they may choose ANY vacancy, not just the largest, and any legal sequence; no local-optimality assumption. OPT is the minimum total cost among such legal leftward failure-only trajectories, allowed to know the word.

**Theorem.** A bounded competitive online leftward failure-only policy exists exactly when t<=1, t>=n, or t=n-1. Equivalently, the obstruction is precisely 2<=t<=n-2. At t=n-1 there is an explicit deterministic history-max policy with cost at most

    (n(n-1)/2+n-1) OPT + n(n-1)/2,

and therefore at most (n^2-1) OPT for every accepted word with n>=2 (including OPT=0 separately). The bound even holds against arbitrary legal rightward/leftward failure-only offline competitors. For 2<=t<=n-2 every online leftward failure-only policy, including randomized ones against an oblivious adversary, has unbounded expected competitive ratio and unbounded additive regret on words with OPT=1. The proof does not assert such an impossibility if online rightward or proactive moves are permitted.

## 1. Universal lower bound on four sites, meter two

All queues below are newest-first (preference,site) pairs, immediately after departure. Put

    P = (2,2,2,3)
    C = (2,1,1,3,2,2,4)
    D = (2,2,4,2,2,1,1,3,2,2,4)

    A = ((3,4),(2,2)),  B = ((3,3),(2,4))
    X = ((4,4),(2,2)),  Y = ((4,4),(2,3)).

The first three letters of P park at sites 2,3,4, leaving active state ((2,4),(2,3)), with vacancies 1,2. Preference 3 is blocked. Neither car can move to 1; the only legal leftward moves are 4->2 and 3->2. Either immediately frees an admissible site, so the entrant must park without any further move. The two resulting queues are A and B respectively, both costing exactly 1. There is no third possibility, regardless of memory, tie rules, or the choice of vacancy.

The following exact transition table holds, including **uniqueness among all legal leftward failure-only trajectories**. Each row gives the start, word, end and number of repairs.

| Start | Word | End | Moves |
|---|---|---|---:|
| A | C | X | 1 |
| B | C | Y | 0 |
| B | D | X | 2 |
| A | D | Y | 0 |
| X | C | X | 1 |
| Y | C | Y | 0 |

For a direct trace check, the entrant sites for AC and XC are (3,1,2,3,4,2,4); the last 4 requires the only move 4->3 from state ((2,2),(2,4)), with vacancies 1,3. Neither active preference 2 permits a move to 1, so even arbitrary target choices cannot escape. For BC and YC the entrant sites are (2,1,3,4,2,3,4), all ordinary. For BD the first three letters 2,2,4 give entrant sites (2,4,4), the last 4 requiring the forced 4->3 from ((2,4),(2,2)); the resulting state is Y as a physical queue, then the remaining letters (2,2,1,1,3,2,2,4) put it in X with a further forced 4->3 at the final arrival. For AD the first three entrant sites (3,2,4) are ordinary and leave X; the remaining eight letters lead to Y without repair. Equivalently, the full entrant site sequences of BD and AD are respectively (2,4,4,2,3,1,2,3,4,2,4) and (3,2,4,3,2,1,3,4,2,3,4). The displayed terminal states and costs are also independently kernel-checked below.

For k>=0 consider two fixed words of equal length:

    W_A(k) = P C C^k 1^4,
    W_B(k) = P D C^k.

Here the superscript denotes repeated concatenation, including the empty repeat. Their common prefix P is identical and their lengths are 15+7k, so knowing the length does not resolve the choice. Appended 1s always park without repair because t<n. Induction with the table gives:

- If the online choice after P is A, W_A forces k+2 moves; a comparator choosing B spends exactly 1.
- If the choice is B, W_B forces k+3 moves; a comparator choosing A spends exactly 1.

The prefix always requires one move, hence OPT is exactly 1 on each word, even if the comparator is allowed arbitrary rightward relocations (zero moves remain impossible). Every deterministic online policy is trapped by at least one of the two words. For a randomized policy, its distribution on A or B after the common prefix is the same on both equally long words. One of those choices has probability at least 1/2. Fix the corresponding word before observing any random outcome; the expected cost is at least (k+2)/2. This is an oblivious-adversary lower bound, not an adaptive adversary claim only.

## 2. Lift to every 2<=t<=n-2

Let d=n-t-2. The effective street consists of sites d+1,...,n; the bottom t-2 effective sites d+1,...,n-4 are filler sites, and the top four n-3,...,n are variable sites. Break a base word into consecutive groups of three letters (possibly a final incomplete group). Prepend t-2 filler arrivals of preference d+1 to each group; translate every variable preference a to n-4+a. When t=2 there are no fillers.

The departure cycle has t+1 phases: t-2 filler phases followed by three variable phases. Initially the fillers park in their own sites in increasing order, then the variable arrivals simulate the base first three arrivals. After startup, each arrival replaces the previous occupant of its phase, which departed at the immediately preceding arrival; the next phase's previous car departs after insertion. At each variable arrival all filler phases are active, so every filler site is occupied. There are exactly two preceding variable labels active (except the first two startup variables); all earlier variable labels have departed. Between consecutive variable arrivals, either the next variable label departs immediately or, at a group boundary, during the last filler arrival. Therefore projecting to the four variable sites yields precisely the base meter-two prearrival queue.

At a filler arrival its own filler site is the unique vacant filler site, below all variable sites. The preference d+1 ensures ordinary first-free chooses it; no repair is possible/necessary. During variable insertion all fillers remain active. No legal leftward move can move a filler to a variable site; no lower-than-effective site is admissible for any filler. Variable preferences prohibit moving below the four variable sites. Hence every legal leftward repair is precisely a legal base repair after subtracting n-4, regardless of which vacancy is chosen. Conversely every base repair lifts. The number of repairs and all projected decisions are unchanged. This establishes the two possible initial outcomes and subsequent forced costs in the padded words. Equal original lengths give equal padded lengths. The ordinary process fails at the fourth variable arrival, and the one-move comparator lifts. Thus the deterministic and randomized impossibility holds for all n,t in the specified range. A finite diagnostic checks 1274 padded word cases; the proof itself is uniform.

## 3. Bounded policy on the saturated street n=t+1

This is not the farthest-eligible policy; that particular policy has an unbounded ratio even in the saturated case (see the previous review). A history-dependent change of eligibility is essential.

If an accepted word has fewer than n arrivals, ordinary classical parking succeeds without relocations. Otherwise the first n arrivals occur before any earlier departure and ordinary parking succeeds because the initial n-letter Hall condition holds. After the nth arrival and departure the active length is n-1 and remains so. Use n cyclic phases indexed by arrival index modulo n. At each subsequent prearrival instant the current phase has a unique vacancy site; all other phases have one active car each. The position assignment across phases (including the current vacant phase) is a permutation of [n]. When ordinary insertion occurs without repair, the entrant occupies its phase's vacancy and the next phase's car departs. Thus the phase permutation is unchanged. A relocation swaps the current phase's vacancy site with one active phase's site, and ordinary parking ends the insertion as soon as the vacancy reaches the entrant's preference.

Divide processing after startup into epochs. At each epoch's start give every active phase a historical demand M_j equal to its current car's preference, and give the vacant phase demand 1. These demands are positive and fit the current phase permutation. In an epoch keep M_j equal to the maximum of its initial demand and all preferences seen for that phase so far. Before processing a new preference p in phase r, update M_r=max(M_r,p). Let H mean the n historical demands are assignable to the n sites (the usual Hall suffix inequalities).

- If H holds, and ordinary parking is possible, simply park and depart. The historical demands still fit the assignment.
- If H holds but ordinary parking is blocked, the current vacancy f<p. Invariant M_r(old)<=f implies the new M_r=p. Treat the other phases' historical demands as their virtual preferences. Move an occupant at g>f into f only if its historical demand M_j<=f, choosing e.g. the largest such g. By Hall, an eligible occupant exists: otherwise the n-f occupants above f plus the entrant have historical demand >f, violating suffix capacity. The swap preserves all other historical constraints and strictly increases f. Repeat until f>=p; then park and depart. The new phase assignment fits every M_j. Each move is legal for actual preferences because every active car's preference is <= its phase's historical demand.
- If H fails, the new preference is blocked (otherwise the current permutation would fit all updated demands). The actual active-window Hall condition still holds on any accepted word. Repair using the ordinary actual-preference A2 rule, which costs at most n-1 moves, then end the epoch. Start a fresh epoch before the next arrival with demands initialized as above. Do not carry infeasible historical demands across this reset.

This policy accepts every Hall-window-feasible word, preserves mandatory ordinary behavior and never moves rightward or before a failure.

**Cost bound.** At a feasible-history blocked arrival the number of moves is at most p-f_initial, since the vacancy strictly increases through integers and the process stops immediately at the first vacancy >=p. This is <=p-M_r(old)=the increase in sum of historical demands. At an ordinary arrival the cost is zero and the sum does not decrease. Summing through an epoch, the total feasible-history repair cost is at most the increase in that sum. Initially the sum is >=n. While feasible it is <=1+...+n=n(n+1)/2. Thus each feasible portion of an epoch costs at most K=n(n-1)/2. A terminal historical failure costs at most n-1 extra moves (the fallback).

**Offline charge.** At the start of an epoch, any comparator has exactly the same active labels and preferences, though possibly different sites; its phase permutation fits the initial historical demands. If it makes no relocations during all arrivals of that epoch including the terminal historical failure, its phase-to-site permutation is fixed throughout. It would then fit every updated historical maximum, contradicting H's failure. Thus each completed epoch with terminal historical failure requires at least one comparator move within that epoch. These intervals are disjoint, since the next epoch starts strictly after the fallback arrival and its departure. Let R be the number of completed epochs. Then R<=OPT, and the final unfinished epoch costs at most K. Our cost is at most (K+n-1)R+K <=(K+n-1)OPT+K. If OPT=0, mandatory first-free makes the comparator's whole trajectory identical to the original ordinary trajectory, so our algorithm makes no repairs. If OPT>=1 the additive K can be absorbed, giving cost <=(2K+n-1)OPT=(n^2-1)OPT. This proof works against offline legal rightward as well as leftward repairs since only the zero-repair case on each epoch is used.

The policy needs n stored integers and phase-site assignments; Hall testing by sorting historical demands or suffix counts is polynomial. The existence bound is not claimed to be the sharp competitive constant.

## 4. Endpoint cases and scope

For t=0 every arrival parks with an empty street and departs immediately; cost zero. For t=1, after the first arrival there is at most one active car. A blocked feasible insertion requires p=n with the active car at n. The necessary single relocation frees n; the entrant parks there and the old car departs. This is the unique resulting queue, so minimum cost is attained online regardless of prior repairs. When t>=n, any accepted word has length <=n and is an ordinary classical parking word, so no relocation is necessary. Together with sections 1–3 this is the exact existence classification for the defined class. Rightward or proactive online relocation remains outside the lower-bound scope.

## 5. Formal evidence and reproducibility

Two standalone Lean 4.36.0-rc2 files compiled locally, no sorry and no native_decide.

- [OnlineRelocation67.lean](../sims/OnlineRelocation67.lean), exact blob 03e4779910d0185ed892cc609099d7a2d2e69383. Literal unbounded inductive Insert and Run relations, all legal left moves into any vacant site, mandatory first-free and departure. The finite explorer distinguishes an unresolved branch (none) from failure (empty). Kernel-proved soundness and completeness up to unresolved branches justify every exact closed trace, not an assumed fuel bound. prefix_exact, trap_A, trap_B, opt_one_A/B quantify all runs and every k. Ten axiom reports only propext and Quot.sound. Randomized equal-length padding, analytic physical phase lift, and conversion to an online impossibility are proved above, not claimed end-to-end formalized.
- [SaturatedHistory67.lean](../sims/SaturatedHistory67.lean), exact blob 52b53bed76776feb5c38d2be8d4524de2cfbb694. Phase slots (history,site), full site permutation, Hall eligibility proof, legal swap chain, history_step_exists, history_step_cost, epoch_bound, valid_hall and reset_forces_move. Seven axiom reports standard propext/Classical.choice/Quot.sound only. This proves the historical phase core for arbitrary n, including the exact n(n-1)/2 epoch bound and the obstruction for any zero-repair comparator. Physical correspondence and disjoint epoch charging are analytic as above.
- [check_online_relocation_agent67.py](../sims/check_online_relocation_agent67.py) independently enumerates all legal leftward paths on the padded family for n=4..16, every 2<=t<=n-2, k=0..6. Exact cost sets {1,k+2} and {1,k+3}; 1274 cases PASS.

No independent review of the new classification or external-priority search is asserted. The principal original Q2 candidate remains distinct; this is a substantial new companion optimization theorem.
