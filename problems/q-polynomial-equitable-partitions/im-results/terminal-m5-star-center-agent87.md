# M5 all-positive star: exact centre-unit cost and compulsory two-sheet centre reach (A87)

2026-12-12, directed issue #4375. Standing hypotheses: four repeated distinct odd primary factors, rational first eigenvalue, primitive first support absent, no equitable CRT grid, full Q-ordering, both sheet projection minima at most five, grade-six terminal blocks only M5=(5,6). Use [A80 canonicalization](terminal-m5-word-boxes-agent80.md), [S exclusion](terminal-m5-singleton-exclusion-agent80.md), [rank-distance](terminal-m5-three-residual-refinements-agent80.md), and [full three-edge star reduction](terminal-m5-isolated-owner-agent80.md). These are author-level dependencies.

**Theorem.** In any remaining all-positive D terminal whose active-threshold reach graph is a full three-edge star with centre q, **on EACH sheet there exists a first orbit which is unit at q and reaches at least one of the three positive leaf thresholds.** No assumption of equal first-sheet supports, no bound on exponents or numerical primes. Also, the high-leaf centre-unit projection costs have an exact separated formula below. This excludes the entire centre-only-unit case, including the case where only one sheet lacks a centre-unit leaf witness. It is not yet a full exclusion of all-positive D.

## 1. Exact centre-unit projection grades

Write b for the terminal order-rank vector and I for its three leaf coordinates. All b_i>0. For a fixed sheet, let F_i be the set of first orbits reaching b_i for leaf i. These three sets are disjoint, because a first orbit reaching two leaves would create a nonstar edge. Other first orbits reach none of the leaf thresholds. Each F_i contains a unit witness at i by the separation lemma. In the high-leaf box choose x_i>=b_i for every i in I.

Define local cost c_i(x_i)=1 if some orbit in F_i has exact rank x_i at i; otherwise c_i=2. Define eligibility e_i(x_i) as follows.
- If c_i=1, e_i is true iff an exact-rank witness at i is also q-unit.
- If c_i=2, e_i is true iff some q-unit first orbit in F_i has i-rank >=x_i.

For the frequency with q-unit rank and leaf ranks x, the sheet projection minimum is exactly

    X_s(unit_q,x) = sum_i c_i(x_i) + 1_{all e_i(x_i) false}.        (1)

Proof of lower bound: factors outside F_i have i-rank <b_i<=x_i. They cannot change whether a list of F_i ranks attains x_i: a unique maximum must equal x_i, and a repeated maximum >=x_i can attain x_i by the odd-primary rank law. Thus at least c_i factors are required from each group. A word with exactly these counts and no outside factor must contain a q-unit factor to reach q-unit. With one factor from its group it must be exact; with two factors from a deficient group (no exact rank) both ranks must equal a common value >=x_i. Therefore this factor witnesses eligibility.

Upper bound: if any e_i is true, choose the corresponding exact singleton or two copies of the eligible orbit, then minimal leaf words elsewhere. Contributions from other groups are below the target threshold. At q at least one unit occurs, so choose noncancelling leading residues to make the total unit (the rank law also covers repeated maxima). If no e_i is true, choose any q-unit first witness. If it lies outside the three groups, append it to the minimal words. If it lies in group i with i-rank below x_i, append it there: the other leaf counts are unchanged, and the below-target contribution cannot prevent attaining x_i. If its i-rank is >=x_i, the group must have cost one (otherwise it is eligible); replace the singleton by two copies of this witness. The pair can supply the leaf target and q-unit independently. In every case the cost increases by at most one. This proves (1).

Consequences on each sheet: at least one leaf has exact first witnesses at EVERY rank in its high interval, because otherwise independently select one deficient rank in each leaf, yielding cost >=6. If no q-unit first orbit reaches any leaf threshold on that sheet, then e_i are all false and at least TWO leaves are fully exact on their high intervals; at every high triple at most one rank is deficient. If two leaves have deficient ranks, every combination of those ranks and the third leaf's high rank requires some eligible group (otherwise cost six). These are exact product constraints, not only bounds on sampled parameter values.

## 2. A private parity lemma with a maximum-centre pair

Consider any shortest terminal word AA BB C with leaf coordinates i,j,k and centre q, such that A is unit at i, B reaches j, C_k=b_k is exact, and each orbit is below the positive thresholds of the other leaves. Suppose the B-pair supplies the q residual as well as j, with

    B_q >= max(b_q,A_q,C_q),  B_j >= b_j,
    b_i < A_i=unit_i, and all other leaf-group ranks are below their thresholds.

Then at i the exact nonprincipal residue partition is 135|246, and the two other first factors B,C are themselves mixed gap-one M1 lines, even if neither has any unit coordinate.

Write f_t=lambda_t mod i and P_t={f_t,f_(t+1)} as unordered multisets. All nonempty terminal subwords of length t are genuinely mixed with earliest grade t and full grade t+1 or t+2, and containing A forces t+1. Compare A and AA: their complementary ranks can be identical. Off i choose AA subtotal of rank A; the B pair can absorb it at q and j because B dominates there, and C dominates at k. At i a single A has unit rank, AA can supply the lower terminal residual; the other two groups are below b_i. Hence P1=P2.

Compare A+B and AA+B: off i take rank max(A_l,B_l). At q and j this is B_l and the complement in each case contains a B occurrence of the same maximal rank (choose its sum with any other contributions noncancelling); two equal maxima permit the required target. At k the complement contains the strictly dominant C, so any such rank works. At i the one-A subword can be unit with its complementary A unit, whereas the two-A subword can have rank b_i with the below-threshold B and C complement. The CRT rank law proves both subword cells attainable in full terminal realizations, not necessarily the same realization. Thus P2=P3. These two equalities give f1=f3 and f2=f4.

Now choose a full realization in which AA sums only at i, and BB supplies j and the q residual to C. Comparing T with AA+T for T=B, C, BB, BBC gives congruences at i between their actual unordered pairs and P_(t+2), t=|T|. If f1=f2 then f1=f2=f3=f4, the t=2 congruence forces f5 the same, and t=3 forces f6 the same, forbidden by the no-grid nonconstant nonprincipal residue theorem. Thus f1!=f2. For t=1, an M1 or B1 initial pair must agree with {f3,f4}; a B1 pair {f1,f3} is scalar, impossible. Therefore B,C are M1. Products containing these factors upgrade by one. The t=2,3 comparisons now give f5=f3 and f6=f4, proving exact parity. The argument does not assume B or C were initially unit-upgradeable.

## 3. Exclude one-sheet absence of q-unit leaf witnesses

Suppose sheet L has no first orbit which is q-unit and reaches a leaf threshold. Let R be the other sheet. At the original high leaf triple b, L has at most one deficient leaf by (1).

It cannot have zero deficits: among all first orbits on L reaching some leaf threshold, choose E maximizing the q-rank H. H>=b_q because the original nonprivate B pair is genuinely mixed and reaches q. Two copies of E can supply its leaf and the centre residual against exact singleton witnesses at the other two leaves; their q-ranks are <=H and their cross-leaf ranks below the thresholds. This gives a forbidden four-word. Thus exactly one leaf i is deficient on L. The maximum-centre group J of E cannot be i, since the identical four-word construction would use only the two exact other groups. Let K be the remaining leaf, and choose a unit witness A at i and an exact first witness C at K, on L. The terminal has a five-word AA EE C: AA supplies only the i residual, EE supplies the J and q residuals, and C owns K. Indeed H dominates the centre rank of every selected leaf witness, and all cross-leaf ranks are below their positive targets. All five factors must be genuinely mixed. The new private-pair hypotheses of §2 hold (i cannot be unit because it is deficient), so the residue partition at i is exactly parity. This re-normalization uses no sheet-support symmetry.

If R has a q-unit first orbit Z reaching a leaf, it is pure on R, since L has no such first projection. Z cannot reach i or J: replace the corresponding pair in AA EE C by ZZ, still obtaining the terminal. The ZZ pair can supply its own leaf target and any centre residual (unit rank), the other pair supplies its own leaf, and C owns K. All cross-leaf ranks are below thresholds. This is a pure five-word, forbidden. Thus every such Z lies in K.

If one such Z exists, R cannot have an exact first witness at either i or J. Otherwise use ZZ to supply K and q, the exact witness to supply i or J, and the other original mixed pair to supply the remaining leaf. This again is a pure five-word. Consequently R has two deficient leaves i,J and C supplies the exact K. If instead R has no q-unit leaf witness, the same count and maximum-centre argument as for L shows exactly one deficit on R.

Now lift only the original centre to unit, leaving all three leaf ranks b. By (1) L's projection is five. On R it is at least five in either case (two deficiencies, or one plus the extra centre-only factor); the global bound gives exactly five. The lifted block is therefore either scalar C5 or mixed M5.

It cannot be M5 if R has a q-unit leaf witness: a shortest five-word on L consists of a doubled deficient-leaf unit witness, exact singletons in J and K, and a centre-only q-unit witness. Under M5 all its factors must be mixed. In particular its exact J singleton would also be a first witness on R, contradicting R's deficiency at J.

It cannot be M5 if R also lacks q-unit leaf witnesses: at the lifted target every first orbit on either sheet reaches at most one of the four positive thresholds (the three leaves remain disjoint, and the centre is now unit). The preceding five-word has one unit pair and three uniquely owned exact singleton factors. An exact first orbit at its deficient threshold on either sheet would shorten it to four, since the other three factors under M5 are mixed and all cross-threshold ranks are below target. Thus this is exactly the excluded S family, including its global singleton-mask and no-exact-paired-threshold conditions.

The lifted block is consequently scalar C5. Lift the deficient leaf i further to unit, retaining q-unit and the other two leaves. On L all three leaf ranks now have exact witnesses and the centre remains outside all groups; (1) gives projection grade four. Whether the other projection is equal or unequal, the block's unordered eigenpair contains grade four. But congruence along i to scalar C5 requires both residues equal to f5. Exact parity gives f4!=f5, contradiction.

This proves the theorem on both sheets. In particular the full star must contain a centre-unit edge in each sheet's support at the original positive leaf thresholds. The surviving possibilities include unequal sheet supports and different centre-unit leaf groups; they are not claimed excluded here.

## Formal boundary and next step

[Star87.lean](../sims/Star87.lean) has ten universally quantified or finite scalar declarations checked locally by Lean 4.36.0-rc2 with standard axioms only (two axiom-free). The residue cancellation, parity, exact count lower bound, deficit constraints and scalar-pair contradiction are formal; the rank-word/Fourier construction is the analytic proof above. Independent review and scoped novelty pending. No new original-problem count. Next exploit compulsory centre-unit edge groups and the separated type cube to force a second parity partition or a pure terminal word. The three-active case is a separate active Agent51 lane; d4/5 Agent52.
