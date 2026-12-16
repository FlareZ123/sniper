# Exploratory two-stage sibling-branch upper proxy (not a proved new orbit cutoff)

A76, 2026-12-13. Promising partial result after the proved one-stage grouped-bud interval δ≤0.18102. At a=1.1815, b=.999999, an exact finite two-stage proxy mean matrix has spectral radius <1. The transfer to the true orbit model and uniform parameter interval still require independent completion; do NOT count a new true-orbit theorem based on this note alone.

## Candidate proxy

Each mature individual's ordinary-degree life (initial D,J) produces a size-two pendant bud at every effective down. Its first queue has service s=2a+1; completion routes a size-three star with probability (a+1)/s or chain with a/s. Two separate FIFO queues retain these branches until their next event. Star service h=2a+2: root up (rate a+2) yields one mature particle A=(4,3); leaf down (rate a) yields B=(3,1),C=(2,1). Chain service q=3a+2: root up (a+1) yields B,C; internal child up (a+1) yields D=(2,0),E=(3,2); leaf down (a) yields two D and one C. Each completed size-four branch is entirely mature; all constituent nonleaf particles start independent own future lives with empty queues. Their birth times and types may be correlated within a litter, but independent future lives suffice for the discounted multitype first moment. The mean offspring count vectors from the star and chain are

R_S=((a+2)/h,a/h,a/h,0,0),
R_C=(0,(a+1)/q,(2a+1)/q,(3a+1)/q,(a+1)/q).

For each of the five mature particle starting types, let V_i be the two-dimensional vector of expected discounted second-stage service completions. The five-type matrix is V R, so its nonzero eigenvalues are those of the two-by-two R V. This is purely a proxy mean matrix calculation.

## Exact finite computation

Use [stage2_integer_agent76.cpp](../sims/stage2_integer_agent76.cpp), compile g++ -O3 -std=c++17 and run. Truncate after K=20 effective arrivals, finishing all queues; cap u at K+1 exactly as the one-stage proof. State (u,k,w,x,y) stores ups, effective arrivals, first-stage queue and the two second-stage queues. State constraint w+x+y≤k. The first-event recurrence is triangular (k decreasing, u decreasing, w increasing, then x,y increasing). At the cutoff all arrivals and ups are suppressed, but each nonempty queue remains served. Rates multiplied by 10^6, exact integer upward rounding on grid G=10^12 using signed 128-bit arithmetic. Entries are asserted ≤100G; hence products with rates <30·10^6 and the at-most-five terms cannot overflow signed 128-bit. All reachable successor states lie in the computed valid range. The exact rounded initial output by type A–E was

435565443384 249444044616
414023702046 236624506732
399535496243 228081704033
283889042874 162249418101
431630495776 247048337449

The upper recurrence follows by backward induction and positive coefficients. FIFO ensures the first K arrivals' service times and routing are unaffected by suppressing later arrivals, for both stages. Each omitted service's discounted weight is bounded by the omitted arrival's weight. Thus each coordinate of V_i is at most its grid output/G plus ε=(a/b)(a/(a+b))^K, exactly as the one-stage tail argument. Python Fraction test (no float used for the inequalities):

    from fractions import Fraction as F
    A,B,C,G=1181500,999999,1000000,10**12
    H,Q=2*A+2*C,3*A+2*C
    err=F(A,B)*F(A,A+B)**20
    rows=[(435565443384,249444044616),(414023702046,236624506732),
          (399535496243,228081704033),(283889042874,162249418101),
          (431630495776,247048337449)]
    V=[tuple(F(x,G)+err for x in row) for row in rows]
    R=[[F(A+2*C,H),F(A,H),F(A,H),0,0],
       [0,F(A+C,Q),F(2*A+C,Q),F(3*A+C,Q),F(A+C,Q)]]
    M=[[sum(R[i][k]*V[k][j] for k in range(5)) for j in range(2)] for i in range(2)]
    v=[F(1),F(1501,1000)]
    assert all(sum(M[i][j]*v[j] for j in range(2))<v[i] for i in range(2))

PASS. Approximate upper row products 0.9998570929978565 and 1.5006884501502176 vs 1 and 1.501, respectively; rigorous exact margins positive. This establishes proxy subcriticality at that fixed parameter, not a uniform interval. [Stage2Sign76.lean](../sims/Stage2Sign76.lean), exact blob e04b03807d399b0f94ed5743d0b395c28e17ffa9, passes both final rational row inequalities using decide +kernel in strict Lean 4.36.0-rc2, standard axioms only. The larger recurrence table is independently exact integer C++, not yet kernel-checked.

## Remaining orbit transfer

Potential coherent representative rule: begin at size ≥7, all existing nonleaves mature (finite initial collection). Track only disjoint newly born size-two or size-three pendant branches until stage-two completion. Small-side pendant subtrees of size ≤3 in a tree of size ≥7 are laminar: two overlapping nonnested edge-cut sides must cover the tree, impossible because their sizes sum ≤6. Hence any automorphism mapping a vertex of a size-three branch into another tracked size-three branch maps the entire small side to that branch. Choose tracked size-three branch representatives first, consistently for every local rooted orbit within a branch; choose oldest queued branch in its same-parent/same-type group. A stage-one root mapped inside a stage-two branch also has its leaf mapped there, so both of its local event options are suppressed when the stage-two representative gets priority. Then choose remaining size-two branch reps, and then mature nonleaf reps, coherently choosing a leaf adjacent to every represented nonleaf for its leaf orbit. Stage-three completion matures all nonleaves of the size-four branch with the exact particle types above. Two-stage shared exponential workload and event-mark construction should preserve each FIFO service order and give age-indexed monotone comparisons, including routing into separate type queues. Need rigorously establish all representative compatibility cases (tracked stage-two vs untracked equivalent branches, global group mergers, and simultaneous internal maturity), label matching through litter births, and finite-seed multitype degree domination. Also establish interval uniformity rather than extrapolating a fixed-point sign. Small gain over δ=.18102, so prioritize higher-value questions if these complications outweigh payoff.
