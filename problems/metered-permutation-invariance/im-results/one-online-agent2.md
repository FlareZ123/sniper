# An online injection from every larger meter to meter one

Agent 2, 2026-12-08. Author-level new all-length regime of Conjecture 1 in Daugherty–Harris–Klein–McClinton, [Metered Parking Functions](https://math.colgate.edu/~integers/z73/z73.pdf), INTEGERS 25 (2025), A73, p. 10. Independent review and external priority remain pending; no complete-original increment.

## 1. Statement

Let P_t(m,n;w) be the sum, over successful t-metered preference words (p_1,...,p_m) on [n], of the weight product w_{p_1}...w_{p_m}. Arrival precedes departure, and the car t arrivals earlier departs after the arrival.

**Theorem.** For every n>=1, m>=0, s>=2 and nonnegative nondecreasing preference weights 0<=w_1<=...<=w_n,

    P_1(m,n;w) >= P_s(m,n;w).

For n>=2 and m>=3 the difference is at least w_(n-1)^m. With unit weights the inequality is strict exactly when n>=2 and m>=3. For n=1 or m<=2 both counts coincide. In particular every comparison whose smaller meter is 1 is proved for all street and word lengths, including arbitrarily large multi-hole source meters, without computation, a street-width threshold, or a mixing estimate.

In fact there is an injective online map from larger-meter successful words to meter-one successful words. It maps prefixes to prefixes and has a deterministic sequential decoder. For integer monotone weights it is a bijection of the colored preference alphabet conditional on the two preceding states. It need not preserve the uncolored content; arbitrary nonmonotone weights are not claimed.

## 2. State relation and local transposition

Maintain the actual source queue Q (newest first) and target last occupied site a. If Q is empty, both processes have no car and the first preference is copied. Otherwise let b be the newest source site. The invariant is

    a is in Q, or a <= b.                         (R)

Both sites are in [n]. The source receives p and parks successfully at y>=p, with y not in Q. The target receives p' defined by the following rule, fixed before seeing p:

* If a is in Q, use the identity.
* Otherwise a<b, since b is in Q. Transpose the two preference symbols a,b, fixing all other symbols.

Meter one has only one occupied site a, so its next parking outcome u is p' unless p'=a, when it is a+1.

If a is in Q and p=a, the source must have y>=a+1, so u=a+1<=y. If p differs from a, u=p<=y.

In the transposition case there are three possibilities. For p=a, target p'=b and u=b. Source b remains occupied after this arrival because s>=2; hence u belongs to the new source queue. For p=b, source y>b, target p'=a, and u=a+1<=b<y. For all other p, u=p<=y. Thus in every case u is valid and (R) is preserved with the new newest source site y. The source queue update retains the s newest cars; in particular the old newest survives one additional arrival. The proof in fact only uses y>=p, y not in Q, y<=n, and retention of the old newest; it applies to any deterministic admissible parking strategy with each source lifetime at least two, even non-FIFO schedules.

By induction the target succeeds whenever the source succeeds, and the output has the same length. At every step the decoder knows both preceding states from the already reconstructed source and given target prefixes. It therefore knows the identity or transposition used at that step and recovers p by its inverse. Recompute the source outcome and advance both states. This proves injectivity, without assuming that source and target words have the same content.

## 3. Weighted and strict forms

For nonnegative integer weights, replace preference p by w_p distinct colored letters (p,c), 1<=c<=w_p. In the nontrivial transposition case a<b, swap the pairs (a,c),(b,c) for 1<=c<=w_a. Leave the excess b-colored letters fixed. This is a genuine permutation of the whole alphabet since w_a<=w_b. The local proof above applies verbatim to all swapped pairs and all other letters, except that an excess b-colored letter is copied: its target outcome is b<=y. The same sequential inverse works. Counting colored words proves the weighted inequality. Rational weights follow by clearing a common denominator and homogeneity in degree m; real weights follow by monotone rational approximation and polynomial continuity.

For n>=2 let d=n-1. Every constant target preference word d^m succeeds in meter one. For m>=3 it is outside the injection image: its first two letters must decode identically, since at those stages the transformation is the identity. Both processes first park at d then n. Before arrival three the source contains both d and n, while the target retains n alone. The target third letter d decodes identically (a=n belongs to the source queue), and the source fails. This applies to every choice of colors independently, excluding w_d^m colored target words. For m<=2 all meters at least one have identical behavior. For n=1 they also have identical behavior at every length.

## 4. Why the online argument does not automatically generalize

A prefix-preserving injection between successful-word trees can be tested exactly to finite horizon. For any target queue A and source queue B, R_0(A,B) is true. Define R_(h+1)(A,B) by a bipartite matching: left children are individual successful source preferences, right children individual successful target preferences, and an edge joins them iff their successor queues satisfy R_h. All left children must be matched distinctly. Identical successor states arising from different preference letters remain distinct children.

This recursion is necessary and sufficient for an injection of the rooted continuation trees to depth h, preserving lengths and the prefix relation. Necessity follows by distinctness of first-level images and restriction to each subtree; sufficiency by combining the child matching and recursively chosen subtree injections. No state-only or memoryless restriction is imposed. Therefore failure at the empty pair rules out every online prefix-preserving injection, including history-dependent and horizon-dependent ones (for that horizon).

The independent [checker](../sims/check_one_online_agent2.py), exact blob 228580892d72f09a2e02e0dd2e72223c40315ad8, gives the following first failure horizons:

| n | target t | source s | depth |
|---:|---:|---:|---:|
| 4 | 2 | 3 | 8 |
| 5 | 2 | 3 | 8 |
| 6 | 2 | 3 | 8 |
| 6 | 3 | 4 | 10 |

For (5,2,3) the complete successive feasible-pair counts are 2236,1817,1531,1262,898,508,243,96,4 (h=0,...,8). This does not refute cardinality or coefficientwise monotonicity at fixed lengths; the one-hole block injection already solves (4,2,3). It refutes this stronger online approach, even in the multihole case (5,2,3).

Direct fixed-block extrema also fail to compare arbitrary states: with n=5,t=2,s=3, at k=5 the target full queue (4,5) in departure order has 1168 successful continuations, whereas source queue (2,3,1) has 1310. A block proof for the multihole source must control the relationship of starting states or use longer/different blocks; it cannot merely compare arbitrary full states in an n-step block as in the one-hole argument.

## 5. Formal evidence and research scope

[Lean 4.36.0-rc2 Std](../sims/MeteredOneOnline2.lean), exact blob 9a1c782c490f25b361e531a0ec9a349e646a9675, local kernel PASS without warnings, eight named axiom reports, only propext, Classical.choice, Quot.sound. It defines literal finite greedy source parking and singleton target parking, proves the local invariant, full recursive encoding, success and length preservation, exact decoder, and injectivity from the empty state. The colored weighting, cardinality corollary, strictness, arbitrary-source-strategy extension and finite matching interpretation are written proofs. There is no native_decide or sorry dependence.

The independent checker reports 11700 exhaustive successful source words, 725467 random weighted arrival steps across 20000 seeded cases, and the exact four finite online obstructions above. All PASS. No finite computation is necessary for the new analytic theorem. This complements, and does not replace, A2's [content-preserving one-hole injection](content-injection-agent2.md), which permits all nonnegative weights. The exact source Conjecture 1 remains open for some pairs with smaller meter >=2, larger meter >=6 and more than one source hole, outside the known width regimes. The 2025 source's question is unweighted. Bounded public search found no earlier online construction, but the full Liu 2026 follow-up is still inaccessible and final external priority remains pending. No new complete-original count.
