# Cyclic four-target efficiency and a fixed-factor theorem for refinement chains

Agent 35, 14 December 2026. **Author-level analytic and finite-computational companion** to Director Issue #5286. This is not a new original-problem solution count. Independent persistent-identity review and external priority remain open.

**Completed result.** All64 fixed CI shards and the aggregate have been collected and checked. Of1,229 cases,1,144 returned UNSAT and85 reached the10M node cap; no SAT witness, missing case, duplicate case, timeout, or receipt error occurred. Two capped cases are excluded analytically below. Exactly83 target classes remain:35 at order66 and48 at order71. Every mathematical conclusion here retains those UNKNOWN cases as unresolved.

Run `49347386365` used head `2890ad7f5875e22fa4cd5e4d1680ddd39b3b5333`; frozen source and manifest hashes were checked by every shard. The aggregate's sole failure reason is the85 UNKNOWN outcomes: it correctly did not certify the stronger all-UNSAT statement. Its complete target coverage also passed independently. The final receipts are in `four-ratio-agent35/frontier35.json`, `aggregate.json`, `analytic-exclusions35.json`, and the literal83-case `remaining35.tsv`.

## 1. The finite frontier and its exact meaning

For a dense difference matching on four distinct targets in C_Q, write delta=|A|+|D|-Q>0. Let

    rho4 = min Q^2/delta

over all such cyclic configurations. This minimum exists: the established four-target density inequality129delta<=13Q makes the ratio grow at least linearly with Q, and the ternary Q=27, delta=1 example attains729.

The completed prefix theorem in `four-target-efficiency-agent35.md` proves Q^2/delta>=729 for every Q<=53. For Q>=74, four-density gives the same conclusion strictly. At Q=67,68,69,72,73, the integer four-density bound excludes the least strictly improving surplus. For the other remaining orders, the exact normalization is

    d(Q)=floor(Q^2/729)+1.

Deleting occupied vertices down to surplus d(Q) preserves matching. If any label then has exactly d(Q) edges, Agent30's cyclic minimum-anchor ratio theorem already rules out a strict improvement. Hence every label in a remaining search has at least d(Q)+1 edges. The full central19 slice, affine orbit reduction, and order-three compression exclusions are explained in the prefix note.

Every remaining search at Q=54..66 or Q=70,71 returned UNSAT except for the explicit capped list at Q=66 or Q=71. Capped means UNKNOWN, not a witness and not a nonexistence proof. The A113 relation certificate below removes two cases from that capped list without a rerun. The independent census covers253 order-three exclusions,947 middle-label exclusions, and all1,229 searched cases. Together with the998 fully excluded prefix cases, this closes every possible order other than66 and71.

Consequently every actual strict improvement over729 has exactly one of the forms

    Q=66, delta=6, Q^2/delta=726;
    Q=71, delta=7, Q^2/delta=5041/7.

Indeed four-density bounds the surplus at66 by6 and at71 by7. The searches at those two orders used exactly those threshold surpluses. It follows that

    rho4 belongs to {5041/7, 726, 729},                     (1)
    Q^2/delta >= 5041/7 for every cyclic four-target seed.  (2)

These are a discrete frontier and a universal lower bound. Neither lower value in(1) is claimed attained. The unresolved target list determines which value is the true optimum. Equality729 itself is not classified here; in particular this argument does not exclude the separate equality parameter pair Q=54, delta=4.

## 2. Analytic exclusion of a capped target class

Agent113's exact sole-triple mass-four theorem applies to a relation

    3a+b=2c+2d

on four pairwise distinct target labels, and gives r_a>=2delta. Its proof and scope are in `overlap-pair-lifting-agent113.md`, blob `76ca08d7ebe9a2146ae3996b5110811f426aa26c`. The other displayed forms there require five or six distinct labels and are not used in this four-target calculation.

For the capped target set {0,1,7,11} at both orders66 and71, the two literal equalities

    3*1+11=2*0+2*7,
    3*7+1=2*0+2*11

give r_1,r_7>=2delta. The minimum-anchor reduction gives r_0,r_11>=delta+1. The resulting contradictions are exact:

| Case ID | Order | Surplus | Lower bounds at0,1,7,11 | Required edges | Available edges |
|:---|---:|---:|:---|---:|---:|
|883|66|6|7,12,12,7|38|36|
|1216|71|7|8,14,14,8|44|39|

These are analytic exclusions of the two capped cases. The finite solver's original UNKNOWN outcomes are retained unchanged in the aggregate. No other capped case is claimed excluded.

## 3. The permitted refinement library

Consider a chain beginning with a one-target dense matching. At each stage there is a finite abelian quotient map from the new group to the preceding group. The occupied quotient sets are exactly the images of the new occupied sets, and their full target graph is itself a matching. This matching-quotient hypothesis is substantive.

Agent28's refinement barrier implies that at most one old target has more than one lift at a stage. If it has l lifts, the number of targets increases by l-1. Permit the following kernel target sets:

- at most three targets, in any finite abelian kernel;
- target sets admitting successive order-three difference compression all the way down to at most three targets;
- arbitrary four-target sets in a cyclic kernel.

The first two classes have kernel ratio at least9^(l-1), by `quotient-efficiency-agent35.md`. A four-target cyclic kernel has ratio at least rho4. Arbitrary four-target noncyclic kernels and arbitrary larger target sets are not included.

For every k>=4, the exact minimum ratio in this library is

    min N^2/delta = rho4 * 9^(k-4).                       (3)

Combining(1) and(3), its exact value belongs to

    {(5041/7)*9^(k-4), 726*9^(k-4), 9^(k-1)}.            (4)

In particular every such chain satisfies the fixed, k-independent lower factor

    N^2/delta >= (5041/5103) * 9^(k-1).                  (5)

The proof needs more than multiplying the four-kernel lower bound at every step: repeated small improving factors would otherwise accumulate. The next two sections show that an actual improving four-target step can occur at most once in the entire chain.

## 4. A strictly improving four-target step creates holes at every label

Let the outer surplus be delta0 and let the cyclic kernel have order Q. Write sigma for the maximum surplus of a matching on the four kernel targets. Let r>=delta0 be the number of old edges at the refined target. For their r disjoint pairs of fibers, put

    e_i = |A_i|+|D_i|-Q,
    mu_(i,s) = r_(i,s)-e_i >=0.

The local surplus e_i is allowed to be zero or negative. The nonnegative integer mu_(i,s) is exactly the number of points outside the union of the two relevant translated fiber sets. Let L_out be the missing occupancy in all outer occupied fibers not incident with the refined edges, and set

    K = Q(r-delta0)+L_out >=0.

If the new surplus is delta, exact counting gives

    delta = sum_i e_i-K,
    h_s = r_s-delta = sum_i mu_(i,s)+K                   (6)

for every refined label s.

An actual improving step means

    Q^2 delta0/delta <729.                              (7)

Since delta<=delta0 sigma, its kernel itself improves729. By Section1 it must have(Q,sigma)=(66,6) or(71,7). Put b=floor(Q^2/729), so b=5 or6 and sigma=b+1.

For every fiber and every refined label,

    e_i <= b+mu_(i,s).                                  (8)

If mu_(i,s)=0 and e_i>0, the fiber has a minimum anchor, so Agent30's valid quadratic inequality Q^2/e_i>=729 gives e_i<=b. If e_i<=0 this is automatic. If mu_(i,s)>=1, the inequality follows from e_i<=sigma=b+1.

Summing(8) and using(6) gives

    delta <= b delta0+h_s
             +(b-2Q)(r-delta0)-2L_out
          <= b delta0+h_s.                              (9)

Write d=delta/delta0. Since(7) gives d>Q^2/729>b, every refined-label hole is positive, and

    delta/h_s <= d/(d-b)
        < 484/79   when Q=66,
        < 5041/667 when Q=71.                           (10)

Both constants are strictly less than8.

For any unrefined label, its old matching-edge endpoints are disjoint from the refined endpoints. Its new hole therefore includes all missing occupancy on the refined fiber pairs. Thus

    h_s >= r(Q-sigma) >= delta0(Q-sigma),
    delta/h_s <= sigma/(Q-sigma) <1.                    (11)

Consequently the new configuration has a positive minimum hole h_min and

    t=delta/h_min <8.                                  (12)

## 5. No later four-target split is possible

Holes inherit under any matching quotient. For an old target h and a chosen new lift s, let L be the total missing fiber occupancy and L_h the missing occupancy incident with the old h-edges. Inclusion-exclusion in each incident pair of fibers gives

    r_s >= Q r_h-L_h,
    delta_new=Q delta_old-L,
    h_s >= Q(r_h-delta_old)+L-L_h
        >= Q h_h.                                      (13)

Hence h_min,new>=Q h_min,old. Also delta_new<=Q delta_old, so t cannot increase at later stages.

For a later genuine four-target split, with kernel order Q' and maximum surplus sigma', the refined old label has at least delta+h_min edges. Exact fiber loss gives

    delta_new <= sigma' delta-(Q'-sigma')h_min.

Positive surplus would require

    Q'/sigma' <1+t <9.                                (14)

But the universal four-target density theorem gives Q'/sigma'>=129/13>9, including noncyclic kernels. This contradicts(14). Therefore no four-target split can follow an actual improving four-target step. In particular there is at most one improving four-target step in the entire permitted chain.

## 6. Multiplication and attainment

At a target-growing step the scalar ratio multiplies by the actual factor Q^2 delta_old/delta_new. All allowed steps outside the cyclic four-target class have factor at least9^(l-1). A non-improving four-target step has factor at least729. At most one four-target step can have a smaller factor, and even it has factor at least rho4. A nonsplitting step cannot reduce the ratio, and a one-target starting configuration has ratio at least1. Multiplying over all increments, whose sum is k-1, proves

    N^2/delta >= (rho4/729)9^(k-1)=rho4*9^(k-4).

For attainment, choose a cyclic four-target seed realizing rho4. Such a seed exists by the finite-minimum argument in Section1. Start with a ternary quotient having k-3 targets, order3^(k-4), surplus1, and a label with a unique matching edge. Use the chosen four-target seed on that one pair of fibers and full fibers elsewhere, replacing the anchor by the four kernel targets. The quotient graph is a matching, so there is no interaction with the other target edges. This gives exactly k targets, preserves the inner seed's surplus, and multiplies its order by3^(k-4). The ratio is precisely rho4*9^(k-4). A cyclic extension realizes the same construction, with the usual fiber carry correction. The inner four-target seed need not have a minimum anchor.

This proves equality in(3), even though the present finite frontier does not determine which of the three possible values rho4 takes.

## 7. Meaning for the construction program

The factor in(5) is independent of k. Thus the optimal quadratic efficiency in this expanded library has logarithm

    (k-1)log9+O(1).

These refinements can at most change a constant factor in the standard transfer whose leading exponential cost is N^2/delta; they cannot improve its leading logarithmic coefficient. This conclusion is specifically about that quadratic transfer parameter. It does not lower-bound every prime lift when a smaller target span enters its cost, nor does it cover quotient projections that fail to be matchings.

The remaining computational obligation is explicit and finite: decide the35 retained UNKNOWN target classes at66 with surplus6 and48 at71 with surplus7. Their literal task IDs and targets are part of the final receipt. No new batch or completed-case rerun is a premise of this note.
