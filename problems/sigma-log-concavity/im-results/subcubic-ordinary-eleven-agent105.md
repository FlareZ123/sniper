# Ordinary sigma-coefficient LC through index eleven for subcubic bipartite graphs

Author-level extension of the [index-eight theorem](subcubic-ordinary-eight-agent105.md). For every finite simple bipartite G of maximum degree at most three, ordinary coefficients S_q satisfy S_q^2 >= S_(q-1) S_(q+1) for all 1<=q<=11. Independent review and external priority not completed; no new original-problem count.

The isolate/leaf deletion lemma reduces simultaneous prefix LC to minimum degree two. For n<=16 the previous double-lex census has now been rerun with palette limit 15 (all q<=14 tested); 15^16 fits uint64, and products use uint128. All shape counts match the earlier census, including 709691 matrices of shape 8+8. For large n use the earlier sufficient condition 2q(q+1)(q-1)^n<=q^n, whose exact cutoffs for q=9,10,11 are 45,52,59. Below we cover all intermediate n by improving the evaluation intervals in the exact Bonferroni proof.

## Local bounds for two other slots

The full conditional local list enumeration and Kempe multipath method of the [degree-four q>=7 proof](degree4-higher-evaluation-agent105.md) and [q=6 closure](degree4-six-evaluation-agent105.md) apply with two neighbor slots rather than three. There are six canonical 2-by-2 cross patterns C (codes 0,1,3,6,7,15). The [C++ checker](SigmaDegree3FullLocal105.cpp) embeds each into the earlier 3-by-3 layout, disables slot 2 on both sides, uses exterior capacities 2 minus cross degree, and uses four spoke ranks. The [table generator](SigmaDegree3CoverTable105.py) includes only codes with at least one absent child and B<=2 for unfixed children. All actual accesses are within these codes, since b_i+deg_X(i)<=2 and the disabled slot is absent. Otherwise the exact full-list method, including safe cap fallback, is identical. With scale 10^6 integrate the log upper via beta weights, cubic log bound, and exp_upper from SigmaSubcubic105.py. Denote the resulting multiplicative upper correction by U(p,C).

For p>=4, if C has j cross edges, choose its active cross mask X and active spoke mask S. Enumerate k bichromatic-path events as in the degree-four argument. Their individual probabilities are at least 1/(p-1)^2. Conditional intersections have caps 1/(p-2) for shared-leaf paths (degree<=3 loses a duplicate), and 1/((p-3)(p-2)) for disjoint paths, or 1/(p-2)^2 if a cross between the paths is active. Set c_i to one plus the sum of those caps against the other events. The union lower bound is the larger of sum_i 1/c_i and sum_i (3/2-c_i/2) when all c_i<=3, divided by (p-1)^2, by the reciprocal-expectation and Bonferroni arguments proved earlier. With this J0, integrate x-x^2/2 for x=J0/(p-1) using the exact weights 1/((N+1) binom(N,a)), N=4+j and a=|X|+|S|. If the integrated value is z, the correction is at least 1+z+z^2/2. Call it L(p,C).

Compute g_p=min_{C!=0,15} floor_D(L(p,C)^(1/j)), u_p=ceil_D U(p,0), and f_p=max_{C!=0,15} ceil_D((U(p,C)/u_p)^(1/j)), where floor_D and ceil_D mean rounding to multiples of 1/10^6 with integer-root certification. Thus for any graph H with no K33 component, writing I=4 times the number of four-cycles, random-rank telescoping yields

    p^n ((p-1)/p)^m g_p^I <= P_H(p)
      <= p^n ((p-1)/p)^m u_p^m f_p^I.

This follows because a cross edge in the neighborhood of e is exactly a four-cycle containing e, and the complete cross pattern is equivalent to a saturated K33 component. Intersect these intervals with the earlier exact Kempe/Holder intervals, rounding to multiples of p(p-1). For p=2,3 only use the earlier intervals.

## Cycle-incidence bound and exact components

Separate k entire K33 components and let H be the remaining graph of order n'=n-6k and b degree-three vertices (even). A degree-two vertex lies in at most two four-cycles. A degree-three vertex v has three neighbors; for each of the three pairs, the number of common neighbors other than v is <=2. If two pairs have two such common neighbors, all three neighbors have the identical two other neighbors, forcing a saturated K33 component. Thus in H at most one pair contributes two, and each other pair at most one. A degree-three vertex lies in at most four four-cycles. Summing vertex incidences proves 0<=I<=2n'+2b, with I a multiple of four.

The explicit chromatic count of K33 is

    K(p)=p(p-1)^3+3p(p-1)(p-2)^3+p(p-1)(p-2)(p-3)^3.

Multiply H's interval endpoints by K(p)^k (if H is empty, P_H(p)=1). If an interval is empty, the profile is impossible. The [exact Python checker](SigmaOrdinaryEleven105.py) loops over all n=17 up to cutoff-1, k=0..floor(n/6), n' not in {1,2,3}, even b=0..n', and I=0..2n'+2b in steps of four. It uses exact integer and Fraction arithmetic, and includes unrealizable profiles except those ruled out by inconsistent evaluation intervals. For each profile it applies the same Bonferroni bounds to A_p=p!S_p as in the index-eight proof, and verifies (q+1)lower(A_q)^2 >= q upper(A_(q-1)) upper(A_(q+1)). Every profile passes: 27979 at q=9, 48587 at q=10, 78890 at q=11. This completes the stated prefix by induction using deletion. No claim is made for indices 12+ outside the earlier growing uniform sufficient range.

## Replay

From the dossier: compile g++ -O3 -std=c++17 im-results/SigmaDegree3FullLocal105.cpp -o /tmp/full3; run python3 im-results/SigmaOrdinaryEleven105.py /tmp/full3. It regenerates all local tables and exact corrections, with probability-sum assertions, and checks all profiles. Compile and run im-results/SigmaOrdinaryElevenSmall105.cpp similarly, without NDEBUG. The small census stdout is [retained](SigmaOrdinaryElevenSmall105.out). The proof depends on the earlier author-level analytic theorems and exact enumeration, and is not fully Lean-formalized.
