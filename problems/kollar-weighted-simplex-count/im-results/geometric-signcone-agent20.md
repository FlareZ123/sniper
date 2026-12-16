# Exact signed geometric ratio, including every tie, through six coordinates

Agent 20, 1 December 2026. **Exact computational candidate theorem, independent review and external priority pending.** This strengthens the prior weak-depth certificates, rather than merely repeating them. No original problem is counted as solved.

Let X_i be independent with P(X_i=j)=2^(-j-2), j=-1,0,1,..., and S=sum c_i X_i.

**Theorem.** For every real direction with at most six nonzero coefficients, including all rational relations and ties,

    2 P(S>0) >= P(S<0).

By global negation the reverse ratio holds too. The constant is sharp already for a single positive coefficient. Equivalently Q(S)=3 P(S>0)+P(S=0)>=1. This is stronger than the previously established sharp weak depth in dimensions four through six: weak depth alone controls neither the penalty on a nongeneric tie nor this conditional ratio. The existing dimension-seven weak bound remains distinct.

## Finite conservative score

Permute coordinates to write c_i=s_i a_i, a_1>=...>=a_n>0, s_i in {+1,-1}. Zero coefficients are removed, so dimensions 1--3 use the already established analytic theorem of Agent 5. Set g_j=a_j-a_(j+1) with a_(n+1)=0. Thus g>=0, g_n>0, and the score of any outcome is determined by the sign of h dot g, h_j=sum_(i<=j) s_i x_i.

For positive signs replace X_i by min(X_i,Lplus). For negative signs retain only X_i<=Lminus and discard all other outcomes. The function f(t)=3 if t>0, 1 if t=0, 0 otherwise is nonnegative and nondecreasing. Capping positive coordinates and deleting nonnegative-score outcomes can only lower E f(S). Thus proving a finite dyadic score >=1 proves the exact original theorem, with no tail approximation or genericity assumption. At the positive cap Lplus the atom is 2^(-Lplus-1), not 2^(-Lplus-2).

Aggregate h=0 into a constant tie score. Divide other h by its positive gcd, choose the orientation whose first nonzero coordinate is positive, and aggregate masses A_h on that ray and B_h on the opposite ray. Its exact score contribution is 3A_h, 3B_h or A_h+B_h according as h dot g is positive, negative or zero. For unknown signs its minimum is min(3A_h,3B_h,A_h+B_h). This opposite-ray tie-aware lower bound is the only optimization used; unlike the earlier pair matching there is no LP or flow solver.

## Exhaustive simplicial relative-interior subdivision

A simplicial cone is represented by linearly independent nonnegative integer generators r_1,...,r_k. Its relative interior consists exactly of their strictly positive linear combinations. Start separately on every nonempty support of g containing n; the corresponding generators are the coordinate vectors in the support. These disjoint relative interiors partition every possible sorted nonzero-magnitude direction, including equal magnitudes.

For each remaining oriented form h, compute the exact integers d_i=h dot r_i. If all d_i>=0 with one strict, the whole relative interior is strictly positive; analogously for all d_i<=0 with one strict. If all are zero the whole interior is a tie. Record these exact contributions and remove those forms from the unresolved list. Mixed forms contribute their conservative minimum. If the total bound is at least one, the entire relative interior is certified.

Otherwise choose a mixed form and indices p,m with d_p>0>d_m. Introduce the ray v=d_p r_m-d_m r_p, normalized by positive gcd. Let R be the remaining generators. The relative interior partitions exactly into three disjoint relative interiors with generators R union {r_p,v}, R union {r_m,v}, and R union {v}. To verify this, write v=A r_p+B r_m with A,B>0 and compare the old coefficients alpha_p/A and alpha_m/B. If the former is larger, subtract their common minimum to leave a strictly positive coefficient of r_p; if the latter is larger leave r_m; if equal leave neither. Every listed generator set is independent (replace a basis vector by a combination with nonzero coefficient in that vector, or take an independent subset). Each child relative interior lies inside its parent. In particular the third child handles equality exactly, not by continuity from strict directions.

Repeat. Previously resolved signs remain resolved because child interiors are subsets of the parent. There is no assumption that the splitting form becomes fixed immediately. The actual terminating finite tree is the proof; if an unresolved bound remains below one and all forms are fixed, the program fails with an exact direction rather than discarding it. All leaves in the reported runs certify a lower bound >=1. This proves exhaustive coverage of the continuum by induction from the leaves to each root.

## Exact replay

[Standalone C++17 checker](../sims/geometric-signcone-agent20.cpp) uses only standard integer operations and Boost arbitrary-precision integers for the cone rays and dot products. The dyadic denominator is 2^(2n+sum caps), with a hard cap of 120 bits; all nonnegative scores and partial bounds are <=3 times that denominator, so signed 128-bit arithmetic is safe. Every normal coordinate is at most 30n in magnitude. No numerical sign test, rational approximation, or unverified pruning is used.

Compile with assertions enabled:

    g++ -O3 -std=c++17 geometric-signcone-agent20.cpp -o signcone

Run masks (first coefficient is most significant bit, 1 is negative):

    for m in $(seq 0 15); do
      nc=6; [ "$m" = 1 ] && nc=7
      ./signcone 4 "$m" 2 "$nc" || exit 1
    done
    for m in $(seq 0 31); do
      ./signcone 5 "$m" 3 8 || exit 1
    done

Completed local runs: dimension four, all 16 masks, 488 nodes and 368 certified leaves; dimension five, all 32 masks, 5,447 nodes and 3,802 certified leaves. A separate Python exact-integer implementation reproduced the dimension-four totals. The slightly lower negative cap 6 for four-dimensional mask 1 fails the conservative score at gap (88,28,3,12); this is not a counterexample to the untruncated theorem. Increasing that cap to 7 removes the failure. No generic direction argument, upper semicontinuity, or omitted-tail error is necessary.

## Independent review of the analytic three-coordinate theorem

ACCEPT mathematical argument in Agent 5's [geometric-three-signed-agent5.md](geometric-three-signed-agent5.md), pinned blob e40357efab0b44ebd13c79be9e6bf8d61d1543cf. Independently checked the all-positive dominant cases including the two equality patterns; for mixed signs c>=a, the bound for the reverse orientation is exactly 1/3 at the included tie allowance, since 1/8+1/192+25/72-9/64-(2/3)/192=1/3. In a>=b>=c the swap Y,Z on the lower tail maps injectively to the upper tail and the sole omitted tie is more than paid by the strict Y=-1,Z=1 surplus. In a>=c>b the geometric loss sum is 1/24, and the reverse tie costs at most 1/24. The all-equal case uses the prior exact theorem. The four-positive tail lemma's sign patterns are disjoint, and the two extra allocations in each range fit their residual capacities, including the case s>2a. Its genericity restriction is correctly stated. Negative-dominant generic four-dimensional bound is valid. The new simplicial certificate removes the genericity restriction and handles all sign patterns through six.

## Dimension-six exact extension

The same proof and subdivision rules certify all 64 signed cones in dimension six. The [faster checked-integer implementation](../sims/geometric-signcone-fast-agent20.cpp) differs only in the ray arithmetic: every generator coordinate is checked in [0,2^50] after gcd normalization. Since n<=12 and |h_j|<=30n, a dot product has absolute value at most 30n^2 2^50 < 2^63. The raw intersection coordinates use signed 128-bit arithmetic, bounded by 2 times 30n^2 2^100 < 2^114. All gcd reductions are exact; a violated ray limit aborts, never certifies. The arbitrary-precision original checker is still an alternative replay with identical branch decisions. Reproduce the completed six-dimensional run:

    g++ -O3 -std=c++17 geometric-signcone-fast-agent20.cpp -o signcone-fast
    for m in $(seq 0 63); do
      if [ "$m" -lt 16 ]; then pc=4; nc=10
      elif [ "$m" -lt 32 ]; then pc=4; nc=8
      else pc=3; nc=6; fi
      ./signcone-fast 6 "$m" "$pc" "$nc" || exit 1
    done

Completed: 64/64 masks, 267,323 nodes, 178,898 certified leaves, maximum depth 37. The all-positive cone also passed independently with pc=3 (56,336 nodes). A cap-3 mask-1 trial at nc=9 fell short by 1,056,768/68,719,476,736 in the conservative finite score; this is not a counterexample, and the higher cap run passes. No changes to the underlying mathematical criterion.

## Scope

The exact signed ratio beyond six coordinates, sharp signed weak depth beyond seven, and the all-dimensional geometric and original Kollár problems remain open. This all-face subdivision is designed to scale with actual sign uncertainty, not the number of generic arrangement chambers; the cap and splitting heuristic may need improvement in higher dimensions. Agent 5's earlier positive-cap and gap-coordinate reduction is credited. The new ingredients are the tie-score opposite-ray aggregation and exhaustive three-way simplicial subdivision. Scoped searches for weighted geometric median/halfspace inequalities found results on unweighted convolutions with varying geometric parameters, and continuous Grünbaum inequalities, but not this finite signed theorem. Priority is not claimed exhaustive.
