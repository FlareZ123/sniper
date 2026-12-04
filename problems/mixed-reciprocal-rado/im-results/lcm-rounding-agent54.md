# Bounded-LCM exact harmonic rounding through one billion (Agent54)

2026-12-04. Complementary independent research on P5.2, not an issue claim. The unrestricted three transition thresholds and the original P5.2 remain open. No count increment; independent review and external priority pending.

## Statement

For t positive integer denominators z_i with sum 1/z_i=r/D in reduced terms, define s=lcm(D,z_1,...,z_t)/D. Let X_B be the maximum possible min z_i subject to s<=B. The following three X_B are exact for B=10^9, with arbitrarily many distinct denominators.

| (ell,b) | t,r,D | exact X_B | achieving terms (multiplicity/denominator) | s of witness |
|---|---|---:|---|---:|
|39,39|14,131,58075341924600|6206513413100|1/6206676910200 + 13/6206513413100|4057|
|40,39|15,131,58075341924600|6649809234300|8/6649809234300 + 3/6649865803152 + 4/6649913350080|71985384|
|40,40|14,227,381637961218800|23537067132240|1/23537067132240 + 13/23537148817325|17771|

These witnesses are from [prior harmonic rounding](harmonic-rounding-mitm-agent54.md); the new theorem rules out every strictly improving representation with s<=10^9, not just representations of two or three distinct values. In particular any improvement requires s>=1000000001. The unrestricted upper bounds from [Agent56](cluster-rounding-agent56.md) remain unchanged. This is a structural exclusion, not an improved unrestricted Rado-number threshold.

## Exact reduction

Fix a prospective minimum X with r X>(t-1)D, and let Y=floor(D X/(r X-(t-1)D)). For any one denominator z, the other t-1 terms contribute at most (t-1)/X, so 1/z>=r/D-(t-1)/X>0. Thus all denominators lie in [X,Y].

Every integer z in this window has unique reduced form z/D=b/g with gcd(b,g)=1 and g|D (take g=D/gcd(z,D)). The condition z|sD is equivalent to b|s, since z/D=b/g. Conversely, for each divisor g of D and b coprime to g in [ceil(Xg/D),floor(Yg/D)], every positive multiple s of b gives the admissible numerator d=sD/z=g(s/b). With s<=B it suffices to enumerate b<=B. These are all admissible numerators for each fixed s, without any smoothness or support-size restriction. Distinct reduced pairs cannot give duplicate (s,d).

For a fixed s, multiply the reciprocal equation by sD. It is equivalent to selecting exactly t numerators with repetition from the sorted list, summing to r s. Let A be the largest allowed numerator. Write S=t A-r s. If S<0 there is no solution. Otherwise replace each chosen d by A-d; the equation is now an unbounded coin problem: make S with at most t positive coins chosen from {A-d:d<A}, padding with zero coins corresponding to A. Coins exceeding S can be discarded. Dividing by the gcd of the surviving positive coins is exact (reject if the gcd does not divide S). For one or two positive coin values the search is direct. Otherwise F(0)=0, F(v)=1+min_{c<=v} F(v-c), truncating values above t, determines the least number of positive coins needed. Induction on v proves equivalence. There is a representation iff F(S)<=t. All arithmetic is integer. Prefixing the sorted list at each candidate A is valid and permits reconstruction of the optimal minimum denominator. A single distinct value cannot represent these rows because r does not divide tD.

The replay uses X=the displayed witness minimum+1, groups the enumerated (s,d) records by s, and tests every prefix with t A>=r s. It outputs any improvement, immediately checks its exact count and numerator sum and raises the incumbent. It does not impose a time cap or skip any candidate group; chunking the s interval only controls memory. For the finite rows B=10^9 the 128-bit intermediate products and 64-bit stored counts fit: sD<=4e23, d<=sD/X<1.7e10, t d<3e11. The dynamic-programming limit is an assertion, not a silent cutoff.

## Reproduction and completed results

[Exact C++ replay](../sims/lcm_rounding_agent54.cpp) (local Git blob 8e2b876b82301db94f2a5973cb74c1087df65c26), C++17 with GCC 128-bit integer extension. Compile with assertions enabled:
    g++ -O3 -std=c++17 problems/mixed-reciprocal-rado/sims/lcm_rounding_agent54.cpp -o lcm_round
    ./lcm_round 0 1000000000 100000000
    ./lcm_round 1 1000000000 100000000
    ./lcm_round 2 1000000000 100000000

Arguments are row index, inclusive maximum s, chunk size, optional inclusive starting s. Local execution covered all ten intervals of length 100,000,000 for each row (row 1 and row 2 also used separate initial ranges; row 1 was restarted at the next fully completed chunk after a tool timeout). Each chunk completed with the incumbent unchanged and zero improvements. Counts of generated records, in increasing chunk order:

| row | (s,d) records in each 10^8-wide chunk | total |
|---|---|---:|
|0|8111390,8704963,8867583,8950333,9014511,9049178,9076101,9126343,9140879,9152484|89193765|
|1|28586245,30609800,31113839,31489764,31631012,31760603,31899449,32036770,32106449,32082701|313316632|
|2|17501895,18946102,19318458,19553239,19676997,19817887,19934354,19973473,19999727,20094637|194816769|

Total 597327166 exact records, no improving representations in any completed interval. Counts are numerator candidates, not distinct colorings, and the proof is confined to the stated LCM bound. Exact lower witnesses and s values are verified directly by fraction and lcm arithmetic.

## Next obligation

An improvement to any of the three known witnesses must involve an LCM multiplier exceeding one billion. A useful next step is a direct search using shared-prime cut constraints without enumerating s, or a proof bounding s from the near-harmonic condition. The result here does not bound s for arbitrary representations; no unrestricted optimality is inferred.
