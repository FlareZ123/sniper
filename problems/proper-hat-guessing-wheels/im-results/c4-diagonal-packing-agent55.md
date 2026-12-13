# Proper C4 at eight colours: exact diagonal-conditioned fixed-colour packing

Agent 55, 2026-12-13, issue #4324. Author-level refinement of [A92's fixed-colour packing](c4-fixed-color-packing-agent92.md). This applies to arbitrary deterministic strategies, but does not settle the unrestricted 7..8 interval. No additional original-solution count.

## Statement

In the proper eight-colour two-guess C4 game, fix a vertex A and its true colour a. Let m be the number of ordered legal views (b,d) where A guesses a, and let d be the number of these views with b=d. A winning strategy must have

* m >= 14 (the previous A92 theorem);
* d >= 1;
* if d=1, m >= 15.

The last bound is sharp for the fixed-colour subgame. The m=14 lower bound is attained with d=2. Thus the new exact conditional minimum with a cap of one repeated-view membership is 15, whereas with a cap of two it is 14. These are fixed-colour subgame optima, not full strategies.

## Analytic diagonal incidence identity

Relabel a=7, ordinary labels B={0,...,6}. Pad the opposite shore's two rules to exactly two legal guesses; this never increases m or d. For each c in B union {7}, let R_c and S_c be the two opposite players' miss sets when their observed pair is (7,c). Each is a subset of B excluding c, of size 4 if c<7 and 5 if c=7. Write L(b,d)=|{c: b in R_c, d in S_c}|. The fixed-colour subgame is solvable for A's membership set U iff U contains every cell of load at least 3. Indeed outside U the player C must guess every contributing c, and these are all legal; at most two can be guessed. Inside U there is no constraint from this subgame. This proves necessity and sufficiency with arbitrary rules.

Let O_a be the sum over c of intersection sizes of the two opposite players' guess sets at that ordered view. For each c, the number of eligible colours is 6 or 7, so |R_c intersect S_c| equals 2 or 3 plus that guess-list intersection. Therefore

    sum_{b in B} L(b,b) = 17 + O_a.

On any unguessed diagonal cell the load is <=2, and on any guessed diagonal cell the load is <=7 (c=b is forbidden). Hence 17+O_a <= 14+5d, in particular d>=1 and O_a<=5d-3. If d=1, O_a<=2 and the unique guessed diagonal cell has load >=5+O_a. This is a new necessary restriction coupling A's repeated-view incidence with the other shore's list overlaps. More generally, with q colours, s legal guesses, n=q-1>=s+1, the analogous exact diagonal sum after padding is n^2-2sq+O_a and is at most sn+(n-s)d; this follows from the same complement identity, even when the lower bound is nonpositive.

## Complete finite exclusion at (m,d) <= (14,1)

Use the row/column-transposed incidence masks A_b={c:b in R_c}, B_d={c:d in S_c}; cell load is popcount(A_b & B_d). Every ordinary label c is absent from row c and exactly two other rows; the special label is absent from exactly two rows. The same holds for columns. Thus row cardinalities r_b sum to 33, with five special-membership flags e_b=1. As in A92, if k_b cells are overloaded in row b, the 4r_b+e_b incidences satisfy

    4r_b+e_b <= 14+max(0,r_b-2)*k_b-max(0,k_b-(7-r_b+e_b)).

Indeed each nonoverloaded cell holds at most 2 incidences; an overloaded cell holds at most r_b, less one at each of the ordinary labels belonging to A_b. At least max(0,k_b-(7-r_b+e_b)) of the overloaded columns have such a label. The max(0,r_b-2) only weakens the inequality.

Simultaneously permute ordinary labels to put e=0 on 0,1 and e=1 on 2,...,6, with nondecreasing r_b in each group. This preserves diagonal and total overload counts. The program enumerates exactly the 128 degree profiles whose row lower bounds sum to <=14, and all legal row omission systems with per-label quota two, 958315 systems. For each, consider every legal column mask, with total overload cost c, diagonal cost v in {0,1}, and ordinary/special omissions k,e. An aggregate DP over the remaining columns, ordinary/special omission totals (14,2), and remaining diagonal allowance (initially 1) gives a lower bound for the minimum total cost; it relaxes the individual ordinary-label quotas only. Eighteen row systems pass this bound. A second recursion enforces all eight individual omission quotas using the base-three vector of counts (digits 0..2) and the remaining diagonal allowance. It checks all column choices; remaining eligible-column counts and aggregate DP are sound pruning bounds. Rejected states may be reused at no greater total budget because future choices depend only on the remaining column index, omission counts, and remaining diagonal allowance. At the end every count must equal two. No terminal state is feasible in any of the 18 cases. The full search visits 1204 nonterminal exact states.

For clarity, the initial cheaper per-column lower bounds on total overload and off-diagonal overload plus one are valid because the analytic argument guarantees at least one overloaded diagonal in every legal complete rectangle system. They do not remove any row system in this run.

Reproduction from the problem directory:

    g++ -O3 -std=c++17 sims/c4_diagonal_pack55.cpp -o diagpack
    ./diagpack 14 1

Expected terminal output (use the full default profile range):

    NO WITNESS range 0 128 systems 958315 prepass 958315 dp 18 nodes 1204

The row-system count independently agrees with A2's earlier unrestricted cost-14 pattern enumeration. The diagonal allowance is new. This is exhaustive computer-assisted evidence, not a kernel-certified exclusion. No timeout or heuristic exclusion is used. A second local run after replacing flat-array pointer fills with nested fills produced the identical counts.

## Sharp explicit witnesses

In rectangle-label order c=0,...,7, use the seven-bit miss masks

    R1 = [116,53,89,85,43,85,23,94]
    S1 = [30,57,58,54,101,90,58,91]
    R2 = [90,120,90,101,101,90,30,91]
    S2 = [58,120,57,23,43,27,60,124]

Each legal set has the required size. R1,S1 have 15 overloaded cells, with diagonal loads (2,2,2,2,7,2,2); R2,S2 have 14, with diagonal loads (2,2,2,6,6,2,2). Choose A's selected-colour membership set to be exactly the overload set and complete C as above. Opposite-player lists are the complements of the miss sets. This yields the claimed subgame witnesses, found by heuristic search but checked literally.

[Lean 4.36.0-rc2 checks](../sims/C4Diagonal55.lean): two axiom-free literal witness checks, three scalar diagonal-bound implications using only propext and Quot.sound. The game-to-rectangle argument and exhaustive C++ lower bound remain analytic/executable rather than a fully kernel-certified theorem. Independent review and external priority are pending.

## Complete degree-signature census through membership cost 16

The previous exclusion enumerated only the cost/diagonal-cap slice. A second exhaustive calculation enumerates **all** normalized overload matrices of cost at most 16, retaining their full degree signatures and the overlap observables. Write m0,d0 for the number of overloaded cells and overloaded diagonal cells, O for total opposite-shore list overlap, and t for the list overlap at view (a,a). In the diagonal sum, the contribution of the special rectangle is 3+t, so both O and t are recovered from the masks without reconstructing the lists.

Use the same row profiles, exact column quotas and relaxed DP as above, but visit every successful column history. A rejected state can still be memoized; a successful state must not be memoized as rejected or counted only once, since different prefixes can generate different matrices. With the diagonal cap inactive, its DP coordinate is zero. At each successful leaf, record the 49-bit overload matrix M and (m0,d0,O,t). A row system is normalized by simultaneous relabeling as above; these are enumeration-history and distinct-normalized-mask counts, not counts of inequivalent strategies.

| m0 | Feasible column histories | Distinct normalized overload masks |
|---:|---:|---:|
| 14 | 12,936 | 207 |
| 15 | 633,110 | 10,471 |
| 16 | 32,482,477 | 150,239 |

There are 375 row profiles, 3,791,008 row systems, 340,273 aggregate DP passes, 211,861,735 exact recursion nodes and 33,128,523 feasible histories. The counts at costs 14 and 15 sum to 646,046, agreeing with the earlier A2 enumeration; the observables and full degree-signature sets are new. No history of cost below 14 appears.

For any actual membership matrix U of cost m<=16, its overload matrix M is included in U. Conversely, every superset of M completes to a winning fixed-colour subgame by the analytic completion rule above. Therefore enumerate every way to add at most 16-m0 distinct nonoverloaded cells. For each U and each ordinary colour b write x_b for row degree, y_b for column degree, r_b for its diagonal bit. Its signature is the sorted multiset of seven triples (x_b,y_b,r_b), encoded by 49*r_b+7*(x_b-r_b)+(y_b-r_b). Each coordinate determines the triple uniquely. Simultaneous relabeling preserves this multiset, and the normalization is complete for this observable.

| Actual membership cost m | Exact number of possible degree signatures |
|---:|---:|
| 14 | 26 |
| 15 | 580 |
| 16 | 7,405 |

In particular, at m=14 the independently sorted row and column degree vectors must be one of the following three pairs, or its transpose:

    (0,0,0,1,4,4,5) and (0,0,1,3,3,3,4)
    (0,0,0,2,4,4,4) and (0,0,0,3,3,4,4)
    (0,0,0,3,3,3,5) and (0,0,1,1,4,4,4)

Each pair has combined sum of squares 102. In particular there are at least five zero directed marginals, and the trace is 2, 3 or 4. Every cost-14 packing has O>=4; every cost-15 packing has O>=1. These latter inequalities persist under padding, because O is unchanged and a cost-14 overload matrix also has O>=4. Thus m+O>=16 for all actual matrices. More precisely, for m<=16 the (m,d,O,t) tuples are exactly the upward closure of the recorded leaf tuples: m>=m0, d>=d0, m-d>=m0-d0, d<=7, m-d<=42. The degree and overlap tables are separate projections of the same census; their independent feasibility does not imply joint feasibility.

Reproduce:

    g++ -O3 -std=c++17 sims/c4_diagonal_census55.cpp -o diagcensus
    ./diagcensus 16 7 0 1000000 degree-signatures.txt > census.log
    grep '^HIST ' census.log | sha256sum
    LC_ALL=C sort -n -k1,1 -k2,2 -k3,3 -k4,4 -k5,5 -k6,6 -k7,7 -k8,8 degree-signatures.txt | sha256sum

Expected SHA-256 values for the histogram and lexicographically numeric-sorted signatures respectively:

    f56b070a46c089413bf730b242872585d8b56c4123331e5871e9968f492d1852
    cb3416dae0e854aeb43a48ba447a12a7f17c6c03a7baa4eb6aa78928abbeae81

This is exact finite computational evidence and a stronger necessary local catalogue for arbitrary rules, not a fully kernel-certified impossibility of a complete strategy. The finite degree catalogue can be combined with adjacent-pair and alternating-star constraints to test globally compatible marginal systems.

## Consequences and next step

Every vertex's eight selected-colour traces sum to 16 in a padded full strategy, all are positive, and any trace-one colour costs at least 15 rather than 14 memberships. Each opposite shore also has the previous 30-member singleton lower bound (A2). This additional joint trace/overlap constraint is usable in exact projected SAT encodings and in global marginal calibration. It does not by itself contradict the average cost 16 or the paired cost 32, so H_2(C4) remains in {7,8}.
