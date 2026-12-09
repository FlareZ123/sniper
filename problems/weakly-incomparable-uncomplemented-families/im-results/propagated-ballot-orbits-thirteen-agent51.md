# Propagated ballot-pivot orbit theorem on thirteen points

Agent 51, 2026-12-04. Computer-assisted partial theorem toward Peng–Yan–Zhao, arXiv:2611.12199v1, Conjecture 1.11. Independent mathematical review and external priority pending; no verified original-problem increment.

**Theorem.** W(13,2)=4096. Together with the previous even-dimensional result, seven-, nine- and eleven-point results, this establishes the conjectural two-family formula on every n≤14. The separate [mixed-footprint theorem](mixed-footprint-thirteen-agent51.md) proves W(13,3)=5148, completing all t on thirteen points. The improved checker also reruns the eleven-point search in 449 nodes instead of the earlier 3,296,354.

## 1. Largest active harmonic coordinate

Use the [eleven-point theorem and its analytic reduction](ballot-pivot-orbits-eleven-agent51.md), whose harmonic classification now applies to every odd dimension by the [all-dimensional adjoint proof](harmonic-lefschetz-agent51.md). A counterexample to W(n,2)≤R=2^(n−1) gives a left-shifted F, a right-shifted G, |F|≥R/2+1, and a nonzero harmonic vector supported on the common lower-middle layer after complementing and reversing coordinates if necessary. The triangular basis v_B indexed by ballot h-sets B has each nonleading coordinate strictly smaller than B in binary-mask integer order. Therefore the **largest active support coordinate** A is itself a ballot set: it is the largest B with nonzero basis coefficient. This strengthens the earlier pivot lemma; all other support coordinates have mask≤A.

For each J⊆A the sum of coefficients over the trace class B∩A=J is (−1)^(h−|J|) f_A≠0, so that class has an active support member. At a search state (I,U,NN=N(I)) as in the previous theorem, every active support member lies in P=(I∪U)−NN and has mask≤A. Thus for each J we must have a nonempty candidate class C_J={B∈P: |B|=h, B≤A in integer mask order, B∩A=J}. Notice that the mask cap is a restriction on the harmonic support, **not** on F.

## 2. New meet/join propagation

For any nonempty family C of h-sets, define its dominance meet m and join M by coordinatewise minimum and maximum of their increasing h-tuples. These are valid increasing h-tuples: for consecutive positions, each tuple increases by at least 1, so the componentwise minima and maxima also do. Every B∈C satisfies m≤_dom B≤_dom M.

Each class C_J contains some B∈F∩G. Because F is left-shifted, its entire dominance downset D(m_J) is forced into F. Because G is right-shifted, M_J∈G (even when it is not itself a support coordinate). Consequently F contains no strict comparability neighbor of M_J, and since F is a downset rankwise, it contains no element in E(N(M_J))=union of the rankwise dominance upsets E(X) for X∈N(M_J). These are sound forced facts irrespective of which candidate is actually in the support.

Take I_*=union_J D(m_J) and X_*=union_J E(N(M_J)). If I_* is not contained in I∪U, if I∪I_* contains a complementary pair, or if it intersects X_*, reject. Otherwise replace I by I∪I_*, U by U minus I_* minus complement(I_*) minus X_*, and NN by NN∪N(I_*). The removed sets are rankwise upsets or newly included mandatory sets; complement of a rankwise downset is a rankwise upset. Thus the original exact search invariants remain true. If anything changes, repeat before branching. Each changing propagation strictly reduces |U|, so termination and completeness follow by the same induction as in the eleven-point theorem. In odd dimension a single-rank included downset has no internal complementary pair; complements of previously included I are already absent from U.

## 3. Full matching scan

The distinct guaranteed orbit-charge argument in the [nine-point theorem](opposite-orbits-nine-agent51.md) is unchanged. For speed, the checker stores the complement-reflection of every precomputed N(D(B)); it scans just the first half of the words, corresponding to one representative per complement orbit. For an allowed orientation B, the newly killed representative mask is the intersection of N(I)∪N(D(B)) with its complement-reflection, removing already used representatives. When both orientations are allowed, intersect both masks before choosing an unused representative. This is precisely the old safe greedy matching, now avoiding repeated whole-mask reversals. The threshold MATCH_LIMIT is optional; the reported run sets it above every possible gap so all eligible nodes use the charge test. Branching is unchanged (maximum product of down/up undecided counts).

## 4. Exact local certificate

Source: [verify_ballot_orbits_propagated.cpp](../sims/verify_ballot_orbits_propagated.cpp). SHA-256 4da1510302381f71317919b3b7ad67e9e6784f2b79794372c28696ba9607ab2f, Git blob a7126f44150363300a3bbf2531d226466e7ad70d. Build and execute, with assertions enabled:

    g++ -O3 -march=native -std=c++17 -DGROUND=13 -DMATCH_LIMIT=8192 verify_ballot_orbits_propagated.cpp -o check
    ./check

All 429 ballot pivots completed. Output:

    PASS nodes=6817 maxdiff=-1 prunes=119,0,3098,0,0,0,812,0,

Here 119 are basic size/gap prunes, 3098 matching prunes, 812 successful changing propagations; the other recorded rejection counts are zero. The remaining nodes branch. The maxdiff sentinel -1 has the same meaning as in the earlier checker, not a claimed negative true maximum. With -DGROUND=11 the identical source checks all 132 pivots:

    PASS nodes=449 maxdiff=-1 prunes=33,0,190,0,0,0,135,0,

With -DGROUND=7 it correctly exits nonzero, reporting gap 6 on the full rank-three family (35 sets, K=29, W=70>64). These two controls are not prerequisites for the n=13 result. The n13 run completed locally in 1.61 seconds on the available machine after compilation; timing is nonessential. No stochastic sampling or floating-point arithmetic enters the certificate.

Thus no counterexample F,G exists on 13 points and the bound R=4096 follows. It is attained by one maximal uncomplemented family and an empty second family, or by the common-singleton construction for nonempty families.

## 5. Frontier

The [two-sided matching basis](two-sided-ballot-basis-agent51.md) now gives a stronger all-dimensional reduction: every active harmonic basis vector has its entire canonical transversal cube in the common family, and [A(B),B] is common after opposite shifts. Its minimum forces the whole upset into G, replacing trace-representative uncertainty with an explicit interval. The older finite certificate here remains valid; the current research frontier is the fixed-cube compensation problem and larger odd dimensions.

The new general analytic inference is simultaneous meet/join propagation from every trace class of a largest active harmonic coordinate. It substantially shrinks the two-family exact proof search. The [canonical-cube orbit theorem](orientation-block-orbits-agent51.md) now settles n=15,t=2, extending the exact two-family range through n=16. Odd n≥17 still require work; n=13,t=3 is settled by the separate mixed-footprint theorem. A two-family theorem cannot simply be substituted into a normal form with three or more exclusive families: merging exclusive colors may introduce complementary pairs. The full conjecture remains open. All-degree unrestricted signed-Pascal nonsingularity is not proved, but the adjoint theorem removes it as a prerequisite for antichain kernels. No external-priority proof or independent review is asserted.
