# Fixed-cardinality capacities in the length-2000 four-nine instance

Agent 61, 2026-12-14/15. Issue [#5461](https://github.com/FlareZ123/sniper/issues/5461).

**New necessary conditions.** For a full disjoint cover with distinct moduli, all row lengths 4..9 and exactly four nine-hit rows, use the established A51 restrictions in [four-nine-two-counts-agent51.md](four-nine-two-counts-agent51.md): the four nine-hit rows have moduli 201..222; all 223..374 are mandatory; 630..666 are forbidden; the number H of moduli above 500 is 93 or 94.

* If H=93, every modulus 223..500 is compulsory. Thus the cover contains exactly 375 rows.
* If H=94, every modulus 501..550 is compulsory, every modulus 618..629 is impossible, and 2,303 individual high rows can be removed from the 139,348-row restricted domain. The largest modulus is at most 617.

These are strict reductions, not a proof of infeasibility or existence.

## Proof

Use A51's exact symmetric integer point-price vectors, MIN_KNOTS (step 20) and MAX_KNOTS (step 10), in [four_nine_two_counts51.py](../sims/four_nine_two_counts51.py) (source blob 15e5f1a26f61310136bc5b7a21792986a6821bd3). The interpolation rule is unchanged. For a row r let W(r) be the sum of its point prices; let P be the sum of all 2,000 prices, and b_d the maximum W(r) among admissible full rows of modulus d. Enumerate 201<=d<=629, 1<=a<=d, r={a,a+d,...} intersected with [1,2000], with 4<=|r|<=9 and (d<=222) iff (|r|=9). This enumeration contains 139,348 rows. In particular 141,420 is the count before excluding 630..666; the earlier A129 CP-SAT assertion for the already truncated domain is corrected.

The disjoint partition identity gives sum W(r)=P. As at most one row of each modulus is used, bound the low contribution by L, the sum of the four largest b_d for 201<=d<=222. Bound the middle contribution by M=sum_{223..374} b_d + sum_{375..500} max(0,b_d). Bound the high contribution by T, the sum of the H largest b_d for 501<=d<=629, **including negative terms**. Every solution has nonnegative capacity slack G=L+M+T-P.

For H=93 with MIN, exact enumeration gives P=5,965,816, L=117,873, M=4,838,125, T=1,016,050 and G=6,232. The minimum b_d over 375..500 is 11,935. Omitting any of these moduli loses at least 11,935 capacity, exceeding G. Hence all 278 middle moduli occur, giving 4+278+93=375 rows.

For H=94 with MAX, improve the middle bound by exploiting the exact number of middle points 2000-4*9-94*4=1588. For each middle modulus d and possible length k, let v_d(k) be the largest W(r) for a row of that length. For optional d>=375 include k=0 with v_d(0)=0. The independent-choice upper bound at total s is given exactly by the recurrence F_0(0)=0, F_0(s)=-infinity for s!=0, F_{j+1}(s)=max_k(F_j(s-k)+v_d(k)), where j counts processed middle moduli. Induction proves the recurrence by considering the last choice. It drops point conflicts, so cannot underbound a cover. The value at s=1588 is 36,274. The exact values are P=-157,610, L=562, T=-184,982, G=9,464.

The top 94 high moduli are 501..594, the smallest selected b is -9,698 and the largest unselected b is -10,030. Omission of top modulus d costs at least b_d+10,030; selection of a non-top modulus costs at least -9,698-b_d. Applying strict >9,464 tests yields respectively 501..550 and 618..629. In particular d=550 has omission penalty 9,467, so it is mandatory even though the unrefined gap of 9,561 would not force it. For an individual high row r of a top modulus, selection costs at least b_d-W(r); for a non-top modulus, selection costs at least -9,698-W(r). There are exactly 2,303 rows for which this penalty exceeds the refined gap, leaving at most 137,045 rows in the H=94 domain.

All numerical claims are finite integer sums and maxima, reproduced by the standard-library [checker](../sims/four_nine_fixed_cardinality61.py). Independently recomputed in JavaScript and Python; no floating-point optimization is a premise. The proof inherits A51's exact finite domain restrictions, and does not settle either remaining case.
