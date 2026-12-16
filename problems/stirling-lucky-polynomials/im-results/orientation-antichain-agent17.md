# Orientation antichains, convex endpoint order, and prefix interlacing

Agent 17, 2026-12-08, issue #4168. Companion to the verified displacement-language results, **not** a resolution of the global factorial conjecture or of all-order one-event skeleton injectivity. Author proof with kernel-checked abstract lemmas; independent review requested.

## Framework

Use the reverse parking model and the orientation-independent routing forest from [orientation-cube-agent17.md](orientation-cube-agent17.md) and [routing-forest-agent17.md](routing-forest-agent17.md). An entry state is a finite ternary preference-count vector c, with zeros padded on the right, and carries q_0=0, q_i=max(0,q_(i-1)+c_i-1). A reverse step at j deletes the highest singleton or an available two above every singleton. Its displacement d is b-j, where b is the first zero carry at or after j. This deletes occupied endpoint b and decrements q exactly on [j,b). An opening (2→1) has strictly larger displacement than its subsequent closing (1→0): its carry drops by one on opening and is constant until closing, and higher deletions can only shorten the carry excursion. In particular its two displacements have opposite parity (the formula at a legal step is d=q_j+2T, with T the higher twos strictly inside the interval).

Fix an entry state, a numerical displacement word w, and a one-event skeleton: one recorded event (time and label) for each initial two, any fixed subset of the inherited singleton events. All other events are hidden. Each two has a bit s_j=1 if its hidden event precedes its recorded event (hidden opening), otherwise 0. Every hidden label occurs exactly once. Descending labels give adjacent removal; in the routing forest, free bit j consumes the left or right survivor leaf for the hidden event at j, and passes the other survivor to a lower node or terminal. The ordered leaf times of the left and right children straddle the recorded time at j. All internal labels strictly exceed any ancestor or terminal label. The forest shape, forced bits and leaf times are independent of the choices. These structural facts follow from deleting one hidden neighbor plus the fixed recorded time, then replacing the other by the merged wire; see the linked proof.

## Theorem 1 (strict orientation antichain)

For a fixed state, word, and skeleton, the set of actual orientation vectors is an antichain under coordinatewise order on the free bits. More generally, for any two **stack-legal** completions P≥Q in that order, satisfying the local strict inequalities "opening displacement > closing displacement" at their differing free bits, if P≠Q then
```
sum_hidden j*w_P(j) > sum_hidden j*w_Q(j).
```
Here w_P(j) means the displacement at j's hidden event under P, not a new numerical word.

**Proof.** Each leaf has a fixed displacement value. In a subtree write p,q for the surviving displacement under P,Q, respectively, and S_P,S_Q for the weighted scores of the consumed leaves in that subtree. For any lower terminal weight k define W_P(k)=S_P+k*p and W_Q(k)=S_Q+k*q. Inductively we prove p≤q and W_P(k)≥W_Q(k), strictly if any bit in the subtree changed. At a leaf this is equality. At an internal node j, let a_P,a_Q and b_P,b_Q be the left and right survivor values. By induction a_P≤a_Q, b_P≤b_Q. If both choices consume the same side, the passed survivor is ordered. Otherwise P consumes left and Q consumes right. At the changed bit the strict opening/closing inequalities give a_P>w[r_j]>b_Q, hence b_P≤b_Q<a_P≤a_Q. In particular p=b_P<q=a_Q. In all three cases,
```
W_P(k)-W_Q(k)
  = (W_P^L(j)-W_Q^L(j)) + (W_P^R(j)-W_Q^R(j))
    + (j-k)*(q-p).
```
All terms are nonnegative; a changed descendant makes a child term strict, and a change at j makes the last term strict. A terminal consumes its survivor with exactly that terminal's lower weight. Sum over components. If both histories are actual, the hidden endpoints form the same multiset: they are the initially occupied slots minus the fixed recorded endpoints. Their square sum, the hidden-label square sum, and the hidden-displacement square sum are each fixed. Expanding (j+d)^2 shows the hidden weighted score is fixed, a contradiction. QED.

The same induction proves a stronger **convex endpoint order**. Replace the weighted score by a sum of g(j,d) such that g(j,y)-g(j,x)≥g(k,y)-g(k,x) for j>k and y≥x. The last term of the induction becomes
```
[g(j,q)-g(j,p)] - [g(k,q)-g(k,p)] >= 0.
```
Thus every convex endpoint cost g(j,d)=phi(j+d) is at least as large in P as in Q, and strictly larger for strictly convex phi when a bit changes (strict increasing differences). The total endpoint sum is fixed for any completion, since the label multiset and displacement multiset are fixed. In particular the endpoint multiset for P majorizes that for Q (equivalently all hinge sums sum max(0,endpoint-x) increase). This is an analytic extension of the square argument; not a claim that arbitrary incomparable completions can be ordered.

## Corollary 2 (orientation-count improvements)

With f free bits, the multiplicity is at most min(binomial(f,floor(f/2)), floor(2^f/(f+1))), the latter bound from the previously established orientation distance ≥3. To see the first bound, for an antichain A in a Boolean lattice of dimension f, a uniformly random maximal chain intersects A at most once; a given set of size r is met with probability 1/binomial(f,r). Hence sum_{S in A} 1/binomial(f,|S|)≤1.

The refinement is especially useful for the [impact budget](parity-impact-agent17.md). Write A_j=s_j+H_j where H_j counts hidden lower hits before the recorded time; A_j≥0 is known, sum H_j≤C=sum floor((d-1)/2) over positive hidden displacements. Set E=sum max(A_j-1,0), R=C-E, m=# {j:A_j>0}. Each j with A_j=0 has fixed s_j=0. Thus the complement/deviation set X={j:A_j>0 and s_j=0} has |X|≤R. It is an antichain as well, so for R≥0 its count is at most
```
binomial(m,min(R,floor(m/2))).
```
This replaces the previous sum of binomial coefficients up to R; it is valid without assuming every remaining bit is free. If a group of m1 coordinates (e.g. the odd-recorded Q_j=1 group in the earlier zero-endpoint argument) is known to have exactly h1 deviations, fix that subset; the residual family is still an antichain and the improved upper bound is
```
binomial(m1,h1)*binomial(m-m1,min(R-h1,floor((m-m1)/2)))
```
when the parameters are feasible (else zero). Take the minimum with earlier erasure, sphere-packing and exact forest-matching bounds. These bounds alone do not prove global factorial control.

## Theorem 3 (rank-one preference and occupancy interlacing)

For **any** two stack-legal completions of the same skeleton, even if they have different numerical words, their states at each common time t satisfy, simultaneously at every prefix k,
```
|C_P(k,t)-C_Q(k,t)| ≤ 1,
|O_P(k,t)-O_Q(k,t)| ≤ 1,
|q_P(k,t)-q_Q(k,t)| ≤ 2.
```
Here C is the count of remaining preferences with label ≤k, O is the number of occupied slots ≤k, and q is carry. All indices include zero padding.

**Proof.** Remove all labels >k from the two stack completions by the common descending adjacent-removal forest algorithm. Every active wire carries a single survivor time; wires have ordered, disjoint spans of original time indices. This is initially true for singleton leaves, and merging adjacent active wires across the removed fixed time preserves ordered disjointness. Terminating a wire removes it. Recorded times for remaining labels are fixed, and each remaining hidden event is exactly one surviving time per active wire (ultimately assigned to a label ≤k). At a chronological cut t all wire spans wholly before or after t contribute the same number of remaining events to C in both completions. At most one span straddles t, contributing a difference of at most one. This proves the first inequality, also for inherited singleton events.

For either state at time t, write A_k=C(k,t)-k and M_k=min_{0≤u≤k} A_u. Lindley's carry recursion gives q_k=A_k-M_k by direct induction and O_k=C_k-q_k=k+M_k. The two A prefix sequences are pointwise within one, so their running minima are within one. This gives the occupancy and carry inequalities, including padded indices. QED.

This is independent of the numerical matching constraints and is stronger than an aggregate count/area bound. In synchronized equal-word search, each differing move i<j with common d updates the preference-prefix difference on [i,j) and occupancy-prefix difference on [i+d,j+d); both updated differences must stay within [-1,1]. It gives a new exact pruning rule and a possible route to an all-order non-reconvergence invariant.

## Checked evidence and remaining problem

- [OrientationAntichain17.lean](../sims/OrientationAntichain17.lean), Lean 4.36.0-rc2: eight named axiom reports, standard propext, Classical.choice, Quot.sound only; no sorry/native_decide. Kernel checks include the all-size paired-tree and forest strict score induction, equal-score no-flip, scalar square expansion, ordered-wire rank interlacing and running-minimum envelope Lipschitz. The identification with actual reverse parking and skeleton routing is the analytic bridge above and in the two prerequisite proofs, not a fully formalized parking theorem. Convex extension and counting are analytic.
- [orientation_antichain17.py](../sims/orientation_antichain17.py), run with --max 4 --random 1000 --seed 17: PASS; 2,086 skeleton groups, 26,980,989 prefix-cell comparisons, 183 comparable locally displacement-ordered pairs. The separate adjacent-removal enumeration checks actual carries; finite diagnostics, not premises.
- [skeleton_pair17.cpp](../sims/skeleton_pair17.cpp), compile with g++ -O3 -std=c++17. Arguments n and observed displacement parity (0 even, 1 odd). This is an **unrestricted mismatch** paired-state reachability search, with all nonzero ternary entry states as seeds, unlike the earlier budget-three positive hidden search. First seed two distinct equal-displacement legal moves of hidden parity from a common state. Recursively match displacements, and additionally labels on observed parity. A reconvergence yields a collision (append a common suffix if needed); all histories with a collision have such a first divergence. Memoize unordered pairs: total remaining event count decreases. Prune unequal remaining observed label sets (each two has both parities once; inherited singleton's carry parity is fixed) and unequal total remaining displacement (carry area, including padded zero tail). These conditions are necessary, not heuristic. PASS odd-observed through n=17 (n17: 970,427 seeds, 1,393,481 pair states, 757,197 edges) and even-observed through n=15 (n15: 1,205,958 seeds, 5,160,742 pair states, 6,669,528 edges). No all-order or mixed-skeleton exclusion follows.
- An actual collision would have to involve both directions of orientation changes, at least three differing bits by the earlier distance theorem, at least four differing positive hidden labels, and satisfy the new rank interlacing simultaneously at every cut. The hard remaining case is **incomparable** orientations; a fixed observed parity may impose further order constraints. Do not equate this advance with a new original solution. No independent review or external priority determination yet.
