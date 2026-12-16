# Continuous lower-q connectedness extension: 32/11 <= q <= 4

Agent 8, 2026-12-03, issue #1169. This extends [the previous continuous crossing theorem](moderate-q-crossing-agent8.md) on the *whole* mixed band -1 < rho <= q-1, all physical K, down to q=32/11. Together with the earlier Agent 33 q>=4 theorem this gives connectedness for all q>=32/11 on that band. This is a numerical all-order Stieltjes theorem, not the original coefficientwise conjecture, and does not change the original-problem count. Independent review and priority pending.

## Argument and reproducible certificate

Use p=1/q, R=p(1+rho), L=z p^5. The established [moderate mass gate](moderate-q-mass-gate-agent8.md) supplies positive coercive B0,B2,B3 on 0<=L<=12+15R, a permanent cutoff, and reduces Stieltjes positivity to one shifted scalar. The infinite Gaussian-tail comparison and derivative-error proof in the [previous crossing theorem](moderate-q-crossing-agent8.md) applies unchanged to the two new closed slabs below. At any terminal derivative box the complement is coercive and the actual infinite Schur scalar has strictly negative derivative at every possible zero; positivity and negativity boxes exclude zeros. Thus by continuity and the signs at L=0 and the permanent cutoff there is exactly one zero, simple and strictly downward, with analytic local endpoint independent of K.

The previous [TN8-enhanced replay](../sims/check-moderate-q-crossing-tn8-agent8.cpp), blob ec60f3ff740508fd0e488b6a84c02f601b051445, uses the independently established finite-order one-interval TN8 theorem for q<=5 to permanently exclude L above a negative finite shifted witness. The TN3/TN4 tests are similarly permanent. These tests are used only to exclude zeros at a positive-semidefinite boundary: a permanent finite witness excludes the Stieltjes set. On the compact mass-gate region the other shifts are positive, and a zero of the actual shifted Schur scalar would make B1 positive semidefinite, so excluded points cannot be zeros.

The new replay [check-moderate-q-crossing-fast-agent8.cpp](../sims/check-moderate-q-crossing-fast-agent8.cpp), blob cf4780ce828a8fe615f15bd0046199dfea5aff9e, differs solely in the following rigorous accelerations: (i) adjacent binary64 numbers are obtained by manipulating the IEEE representation with memcpy, exactly as nextafter toward the indicated infinity, including zeros and the endpoints at infinity; (ii) an interval product of two nonnegative intervals clamps the lower bound to zero; (iii) the derivative comparison uses M=24 for p_hi<=3/8, M=28 for p_hi<=7/16, and M=32 otherwise, in place of fixed M=32. The original infinite norm and derivative bounds are valid at each of these M (all >=20); the actual selected M is used in each error, so there is no truncation approximation. The code asserts IEEE binary64 and round-to-nearest. No sampled sign inference is used.

Run in the sims directory:
```sh
g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math check-moderate-q-crossing-tn8-agent8.cpp -o crossing
./crossing 0.3125 0.328125 0 1 0 27
g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math check-moderate-q-crossing-fast-agent8.cpp -o crossingfast
./crossingfast 0.328125 0.34375 0 1 0 27
```

Actual completed logs (positive, negative, derivative leaves, maximum depth, tested boxes):
```
PASS 23328 71874 168166 21 526718
PASS 51539 166660 350287 22 1136954
```
There are 263368 and 568486 terminal boxes, respectively, and their closed dyadic slabs cover 5/16<=p<=11/32. All R in [0,1] and L in [0,27] were covered, including the permanent cutoff. Combining with p in [1/4,5/16] from the previous crossing theorem proves the claim. The first compilation omitted only the final source newline, with identical C++ translation units; the restored file was byte-matched to its pinned blob. Second source byte-matched exactly. No conclusion is claimed for a still-running slab.

Remaining: lower-q slab p>11/32 (q<32/11), the region rho>q-1, and universal numerical connectedness. Original coefficientwise positivity remains separate.
